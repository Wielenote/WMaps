using Android.App;
using Android.OS;
using Android.Views;
using Android.Widget;
using Google.Android.Material.BottomNavigation;
using System;
using System.Collections.Generic;
using System.IO;
using System.Text;
using Xamarin.Essentials;
using System.IO.Compression;
using Android;
using Android.Content.PM;

namespace WMaps
{
    [Activity(Label = "Second_activity")]
    public class Second_activity : Activity, BottomNavigationView.IOnNavigationItemSelectedListener
    {
        [Obsolete]
        List<string> listOfFiles = new List<string>();
        private string PickedFileName { get; set; }
        protected override void OnCreate(Bundle savedInstanceState)
        {
            base.OnCreate(savedInstanceState);
            this.RequestedOrientation = Android.Content.PM.ScreenOrientation.Portrait;
            SetContentView(Resource.Layout.layout1);
            BottomNavigationView navigation = FindViewById<BottomNavigationView>(Resource.Id.navigation);
            navigation.SetOnNavigationItemSelectedListener(this);
            CheckAppPermissions();
            var temp = Android.App.Application.Context.GetExternalFilesDir("").AbsolutePath;
            var path = Path.Combine(temp, "WMaps");
            if (File.Exists(Path.Combine(path, "Files")))
            {
                listOfFiles = ReadFile(Path.Combine(path, "Files"));
            }
            
            Button plusButton = FindViewById<Button>(Resource.Id.plus_button);
            plusButton.Click += PlusButton_Click;
            

            var myListView = FindViewById<ListView>(Resource.Id.map_listView);
            myListView.ItemClick += MyListView_ItemClick;
            SetListViewItems(myListView);
            // Create your application here
            
        }
        public static long DirSize(DirectoryInfo d)
        {
            long Size = 0;
            // Add file sizes.
            FileInfo[] fis = d.GetFiles();
            foreach (FileInfo fi in fis)
            {
                Size += fi.Length;
            }
            // Add subdirectory sizes.
            DirectoryInfo[] dis = d.GetDirectories();
            foreach (DirectoryInfo di in dis)
            {
                Size += DirSize(di);
            }
            return (Size);
        }
        private void ReWriteCurrentFile(string fileName, long size)
        {
            var temp = Android.App.Application.Context.GetExternalFilesDir("").AbsolutePath;
            var path = Path.Combine(temp, "WMaps");
            using (var sw = new StreamWriter(Path.Combine(path, "CurrentFile")))
            {
                sw.WriteLine(fileName);
                sw.WriteLine(size);
            }
        }
        private void MyListView_ItemClick(object sender, AdapterView.ItemClickEventArgs e)
        {
            Dialog dialog = new Dialog(this);
            dialog.SetContentView(Resource.Layout.ListViewDialog);

            Button showOnMapButton = dialog.FindViewById<Button>(Resource.Id.show_button);
            showOnMapButton.Click += (s,q) =>
            {
                var temp = Android.App.Application.Context.GetExternalFilesDir("").AbsolutePath;
                var path = Path.Combine(temp, "WMaps");
                var currentFile = ReadFile(Path.Combine(path, "CurrentFile"));
                var directoryInfo = new DirectoryInfo(Path.Combine(path, listOfFiles[e.Position]));
                
                if (DirSize(directoryInfo) > 15*1024*1024)
                {
                    WriteSplitGroundOverlay(Path.Combine(path, listOfFiles[e.Position]), Path.Combine(path, listOfFiles[e.Position], "GroundOverlayOption"));
                    ReWriteCurrentFile(listOfFiles[e.Position], DirSize(directoryInfo));
                }
                else
                {
                    WriteKMZInfo(Path.Combine(path, listOfFiles[e.Position]), Path.Combine(path, listOfFiles[e.Position], "GroundOverlayOption"));
                    ReWriteCurrentFile(listOfFiles[e.Position], DirSize(directoryInfo));
                }
                dialog.Dismiss();
                this.Finish();
                StartActivity(typeof(MainActivity));
            };
            var deleteButton = dialog.FindViewById<Button>(Resource.Id.delete_button);
            
            deleteButton.Click += (s, q) =>
            {
                var temp = Android.App.Application.Context.GetExternalFilesDir("").AbsolutePath;
                var path = Path.Combine(temp, "WMaps");
                Directory.Delete(Path.Combine(path, listOfFiles[e.Position]),true);
                listOfFiles.RemoveAt(e.Position);
                var tempFile = ReadFile(Path.Combine(path,"Files"));
                tempFile.RemoveAt(e.Position);
                
                using (var sw = new StreamWriter(Path.Combine(path, "Files"),false))
                {
                    foreach (var item in tempFile)
                    {
                        sw.WriteLine(item);
                    }
                }
                SetListViewItems(FindViewById<ListView>(Resource.Id.map_listView));
                dialog.Dismiss();

            };

            dialog.SetCancelable(false);
            dialog.Show();
            
        }
        private void SetListViewItems(ListView listView)
        {
            MyListViewAdapter adapter = new MyListViewAdapter(this, listOfFiles,Assets);
            listView.Adapter = adapter;
        }
        private void CheckAppPermissions()
        {
            if ((int)Build.VERSION.SdkInt < 23)
            {
                return;
            }
            else
            {
                if (PackageManager.CheckPermission(Manifest.Permission.ReadExternalStorage, PackageName) != Permission.Granted
                    && PackageManager.CheckPermission(Manifest.Permission.WriteExternalStorage, PackageName) != Permission.Granted)
                {
                    var permissions = new string[] { Manifest.Permission.ReadExternalStorage, Manifest.Permission.WriteExternalStorage };
                    RequestPermissions(permissions, 1);
                }
            }
        }
        bool KmlType = true;
        private async void PlusButton_Click(object sender, EventArgs e)
        {
            var temp = Android.App.Application.Context.GetExternalFilesDir("").AbsolutePath;
            var path = Path.Combine(temp, "WMaps"); // Start folder
            var pathGroundOVerlayOption = Path.Combine(path, "GroundOverlayOption");
            if (Directory.Exists($@"{path}") == false)
            {
                Directory.CreateDirectory(path);
            }
            var result = await FilePicker.PickAsync();
            if (result != null)
            {
                if (CheckFileName(result.FileName))
                {
                    listOfFiles.Add(result.FileName.Substring(0,result.FileName.Length-4));
                    FindViewById<ListView>(Resource.Id.map_listView).Adapter = new MyListViewAdapter(this, listOfFiles,Assets);
                    var secondPath = Path.Combine(path, result.FileName.Substring(0, result.FileName.Length - 3) + "zip");
                    
                    File.Move(result.FullPath, secondPath);
                    var file = new FileInfo(secondPath);
                    PickedFileName = result.FileName.Substring(0, result.FileName.Length - 4);
                    var unZipDirectoryPath = Path.Combine(path, PickedFileName);
                    
                    ZipFile.ExtractToDirectory(secondPath, unZipDirectoryPath);
                    using (var sw = new StreamWriter(Path.Combine(path, "CurrentFile")))
                    {
                        sw.WriteLine(PickedFileName);
                        sw.WriteLine(file.Length);
                    }
                    if (file.Length > 15*1024*1024)
                    {
                        WriteSplitGroundOverlay(unZipDirectoryPath, pathGroundOVerlayOption);
                    }
                    else
                    {
                        WriteKMZInfo(unZipDirectoryPath, pathGroundOVerlayOption);
                    }

                    
                    // 
                     
                    using (var sw = new StreamWriter(Path.Combine(path,"Files"),true))
                    {
                        sw.WriteLine(result.FileName.Substring(0, result.FileName.Length - 4));
                    }
                    File.Delete(secondPath);
                    this.Finish();
                   // ((ActivityManager)Application.Context.GetSystemService(ActivityService)).ClearApplicationUserData();
                    StartActivity(typeof(MainActivity));
                } 
            }
        }
        bool CheckKmlType(List<string> kml)
        {
            for (int i = 0; i < kml.Count; i++)
            {
                if (kml[i].Contains("north"))
                {
                    return false;
                }

            }
            return true;
        }
        void WriteSplitGroundOverlay(string folderPath, string pathGroundOVerlayOption)
        {
            var kmlPath = Path.Combine(folderPath, "doc.kml");
            var kml = ReadFile(kmlPath);
            KmlType = CheckKmlType(kml);
            var tempClass = new InitializeCoordinates(kmlPath, 4);
            //var coordinates = tempClass.Coordinates;
            var listOfImages = new List<AerialPhotograph>();
            for (int i = 0; i < tempClass.SplitCoordinatesValues.Count - 1; i++)
            {
                for (int j = 0; j < tempClass.SplitCoordinatesValues[0].Count - 1; j++)
                {
                    listOfImages.Add(new AerialPhotograph(tempClass.SplitCoordinatesValues[i][j],
                                                          tempClass.SplitCoordinatesValues[i][j + 1],
                                                          tempClass.SplitCoordinatesValues[i + 1][j],
                                                          tempClass.SplitCoordinatesValues[i + 1][j + 1],4));
                }
            }
            var temp = Android.App.Application.Context.GetExternalFilesDir("").AbsolutePath;
            var path = Path.Combine(temp, "WMaps");
            if (PickedFileName ==null)
            {
                var tempFile = ReadFile(pathGroundOVerlayOption);
                PickedFileName = tempFile[0];
            }
            SaveSplitBitmaps(listOfImages,kmlPath,Path.Combine(path,PickedFileName));
            WriteImageInfo(pathGroundOVerlayOption, listOfImages, folderPath, kmlPath);
            
        }

        private void SaveSplitBitmaps(List<AerialPhotograph> listOfImages,string kmlPath,string folderPath)
        {
            var pathOfMainImage =Path.Combine(folderPath, GetImageNameFromKml(kmlPath));
            var sourceBitmap = Android.Graphics.BitmapFactory.DecodeFile(pathOfMainImage);
            var listOfBitmap = new List<Android.Graphics.Bitmap>();

            var countOfBitmap = listOfImages.Count;
            for (int i = 0; i < countOfBitmap / Math.Sqrt(countOfBitmap); i++)
            {
                for (int j = 0; j < countOfBitmap / Math.Sqrt(countOfBitmap); j++)
                {
                    listOfBitmap.Add(Android.Graphics.Bitmap.CreateBitmap(sourceBitmap,
                        j * (sourceBitmap.Width / (int)Math.Sqrt(countOfBitmap)),
                        i * (sourceBitmap.Height / (int)Math.Sqrt(countOfBitmap)),
                        sourceBitmap.Width / (int)Math.Sqrt(countOfBitmap),
                        sourceBitmap.Height / (int)Math.Sqrt(countOfBitmap)));
                }
            }
            for (int i = 0; i < countOfBitmap; i++)
            {
                using (var newBmp = File.Create(Path.Combine(folderPath,"files", $"{i}.jpeg")))
                {
                    listOfBitmap[i].Compress(Android.Graphics.Bitmap.CompressFormat.Jpeg, 100, newBmp);
                }
            }
        }

        private void WriteImageInfo(string pathGroundOverlayOption, List<AerialPhotograph> listOfImages, string folderPath, string kmlPath)
        {
            using (var sw = new StreamWriter(pathGroundOverlayOption))
            {
                sw.WriteLine(PickedFileName);
                sw.WriteLine(Path.Combine(folderPath, GetImageNameFromKml(kmlPath)));
                
                for (int i = 0; i < listOfImages.Count; i++)
                {
                    sw.WriteLine(i);
                    sw.WriteLine(listOfImages[i].Center.Latitude);
                    sw.WriteLine(listOfImages[i].Center.Longitude);
                    sw.WriteLine(listOfImages[i].Width);
                    sw.WriteLine(listOfImages[i].Height);
                    sw.WriteLine(listOfImages[i].Bearing);
                }

            }
            var temp = Android.App.Application.Context.GetExternalFilesDir("").AbsolutePath;
            var path = Path.Combine(temp, "WMaps");
            File.Move(pathGroundOverlayOption, Path.Combine(path, PickedFileName, "GroundOverlayOption"));
            //using (var sw = new StreamWriter(Path.Combine(path,"CurrentFile")))
            //{
            //    sw.WriteLine(PickedFileName);
            //}
        }

        private void WriteKMZInfo(string folderPath, string pathGroundOVerlayOption)
        {
            var kmlPath = Path.Combine(folderPath, "doc.kml");
            var kml = ReadFile(kmlPath);
            KmlType = CheckKmlType(kml);
            var tempClass = new InitializeCoordinates(kmlPath);
            var coordinates = tempClass.Coordinates;
            var centerOfImage = FindCenter(coordinates[InitializeCoordinates.Corners.btmLeft], coordinates[InitializeCoordinates.Corners.upRight]);
            var centerOfUpRow = FindCenter(coordinates[InitializeCoordinates.Corners.upLeft], coordinates[InitializeCoordinates.Corners.upRight]);
            using (var sw = new StreamWriter(pathGroundOVerlayOption))
            {
                sw.WriteLine(centerOfImage.Latitude.ToString());
                sw.WriteLine(centerOfImage.Longitude.ToString());
                sw.WriteLine(coordinates[InitializeCoordinates.Corners.btmLeft].GetDistanceTo(coordinates[InitializeCoordinates.Corners.btmRight]));// X
                sw.WriteLine(coordinates[InitializeCoordinates.Corners.btmLeft].GetDistanceTo(coordinates[InitializeCoordinates.Corners.upLeft]));// Y
                
                if (KmlType == true)
                {
                    sw.WriteLine(Geodesia.FindAsimut(centerOfImage, centerOfUpRow).ToString());
                }
                else
                {
                    sw.WriteLine(FindBearing(kml));
                }
                sw.WriteLine(Path.Combine(folderPath, GetImageNameFromKml(kmlPath)));

            }
            File.Move(pathGroundOVerlayOption, Path.Combine(folderPath, "GroundOverlayOption"));
        }

        private string FindBearing(List<string> kml)
        {
            for (int i = 0; i < kml.Count; i++)
            {
                if (kml[i].Contains("rotation"))
                {
                    return InitializeCoordinates.GetSingleCoordinate(kml, i);
                }
            }
            return null;
        }

        private string GetImageNameFromKml(string path)
        {
            var file = new List<string>();
            using (var sr = new StreamReader(path,Encoding.Default))
            {
                string line;
                while ((line = sr.ReadLine()) != null)
                {
                    file.Add(line);
                }
            }
            for (int i = 0; i < file.Count; i++)
            {
                if (file[i].Contains("<Icon>"))
                {
                    var startIndex = file[i + 1].IndexOf('>') + 1;
                    var endIndex = file[i + 1].LastIndexOf('<');
                    var IconName = file[i + 1].Substring(file[i + 1].IndexOf('>') + 1, endIndex - startIndex);
                    return IconName;
                }
            }
            return "";
        }
        private GeoCoordinatePortable.GeoCoordinate FindCenter(GeoCoordinatePortable.GeoCoordinate btmLeft, GeoCoordinatePortable.GeoCoordinate upRight)
        {
            var asimut = Geodesia.FindAsimut(btmLeft, upRight);
            var latitude = Geodesia.FindLatitude(btmLeft.Latitude, btmLeft.GetDistanceTo(upRight) / 6371 / 1000 / 2, asimut);
            var longitude = btmLeft.Longitude+ Geodesia.FindLongitude(btmLeft.GetDistanceTo(upRight) / 6371 / 1000 / 2, asimut, btmLeft.Latitude);
            return new GeoCoordinatePortable.GeoCoordinate(latitude, longitude);
        }
        public static List<string> ReadFile(string path)
        {
            var file = new List<string>();
            using (StreamReader sr = new StreamReader(path, System.Text.Encoding.Default))
            {
                string line;
                while ((line = sr.ReadLine()) != null)
                {
                    file.Add(line);
                }
            }
            return file;
        }
        private bool CheckFileName(string fileName)
        {
            return fileName.Contains(".kmz");
        }
        public bool OnNavigationItemSelected(IMenuItem item)
        {
            switch (item.ItemId)
            {
                case Resource.Id.navigation_home:
                    this.Finish();
                    StartActivity(typeof(MainActivity));
                    return true;
                case Resource.Id.navigation_dashboard:
                   // StartActivity(typeof(Second_activity));
                    return true;
            }
            return false;
        }
    }
}