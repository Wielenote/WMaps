using Android;
using Android.App;
using Android.Gms.Maps;
using Android.Gms.Maps.Model;
using Android.OS;
using Android.Runtime;
using Android.Views;
using Android.Widget;
using AndroidX.AppCompat.App;
using AndroidX.Core.App;
using Google.Android.Material.BottomNavigation;
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;
using System.Threading.Tasks;
using Xamarin.Essentials;

namespace WMaps
{
    [Activity(Label = "@string/app_name", Theme = "@style/AppTheme", MainLauncher = true)]
    public class MainActivity : AppCompatActivity, BottomNavigationView.IOnNavigationItemSelectedListener,IOnMapReadyCallback,GoogleMap.IOnGroundOverlayClickListener
    {
        
        protected async override void OnCreate(Bundle savedInstanceState)
        {
            base.OnCreate(savedInstanceState);
            Xamarin.Essentials.Platform.Init(this, savedInstanceState);
            this.RequestedOrientation = Android.Content.PM.ScreenOrientation.Portrait;
            SetContentView(Resource.Layout.activity_main);
            await CheckAndRequestLocationPermission();
            SetUpMap();
            BottomNavigationView navigation = FindViewById<BottomNavigationView>(Resource.Id.navigation);
            navigation.SetOnNavigationItemSelectedListener(this);
            var setLoc = FindViewById<ImageButton>(Resource.Id.find_button);
            setLoc.Click += SetLoc_Click;
        }
        private bool IsStringNumber(string line)
        {
            for (int i = 0; i < line.Length; i++)
            {
                if (!char.IsDigit(line[i]))
                {
                    if (line[i] != '.' && line[i] != ',')
                    {
                        return false;
                    }
                    
                }
            }
            return true;
        }
        private void SetLoc_Click(object sender, System.EventArgs e)
        {
            var temp = Android.App.Application.Context.GetExternalFilesDir("").AbsolutePath;
            var path = Path.Combine(temp, "WMaps");
            var pathGroundOVerlayOption = Path.Combine(path, "GroundOverlayOption");
            var file = Second_activity.ReadFile(pathGroundOVerlayOption);
            Dialog dialog = new Dialog(this);
            dialog.SetContentView(Resource.Layout.setPinDialog);

            var lat = dialog.FindViewById<TextView>(Resource.Id.text_lat);
            //lat.Text = file[0].Substring(0, file[0].Length - 10);

            var lng = dialog.FindViewById<TextView>(Resource.Id.text_long);
           // lng.Text = file[1].Substring(0,file[1].Length - 10);

            var findButton = dialog.FindViewById<Button>(Resource.Id.findOnMap_button);
            findButton.Click += (s, q) =>
            {
                var editLat = dialog.FindViewById<EditText>(Resource.Id.edit_lat);
                var editLong = dialog.FindViewById<EditText>(Resource.Id.edit_long);
                if (IsStringNumber(editLat.Text) && IsStringNumber(editLong.Text) && (editLat.Text.Length>0 && editLong.Text.Length>0))
                {
                    var location = new LatLng(double.Parse(editLat.Text.Replace(',','.'), CultureInfo.InvariantCulture), double.Parse(editLong.Text.Replace(',', '.'), CultureInfo.InvariantCulture));
                    MarkerOptions markerOptions = new MarkerOptions().SetPosition(location);
                    CameraPosition.Builder builder = CameraPosition.InvokeBuilder();
                    builder.Target(location);
                    builder.Zoom(18);
                    CameraPosition cameraPosition = builder.Build();
                    CameraUpdate cameraUpdate = CameraUpdateFactory.NewCameraPosition(cameraPosition);
                    gMap.MoveCamera(cameraUpdate);
                    gMap.AddMarker(markerOptions);
                    dialog.Dismiss();
                }
                else
                {
                    Toast.MakeText(this, "Некорректный ввод координат!", ToastLength.Short).Show();
                }
            };

            var cancel_but = dialog.FindViewById<Button>(Resource.Id.myCancel_button);
            cancel_but.Click += (s, q) =>
            {
                dialog.Dismiss();
            };

            dialog.SetCancelable(false);
            dialog.Show();
        }

        public async Task<PermissionStatus> CheckAndRequestLocationPermission()
        {
            var status = await Permissions.CheckStatusAsync<Permissions.LocationWhenInUse>();
            //var status1 = await Permissions.CheckStatusAsync<Permissions.StorageWrite>();
            if (status == PermissionStatus.Granted)
                return status;

            if (status == PermissionStatus.Denied && DeviceInfo.Platform == DevicePlatform.iOS)
            {
                // Prompt the user to turn on in settings
                // On iOS once a permission has been denied it may not be requested again from the application
                return status;
            }

            if (Permissions.ShouldShowRationale<Permissions.LocationWhenInUse>())
            {
                // Prompt the user with additional information as to why the permission is needed
            }

            status = await Permissions.RequestAsync<Permissions.LocationWhenInUse>();

            return status;
        }
        public void ViewGraundOverlay()
        {
            var temp = Android.App.Application.Context.GetExternalFilesDir("").AbsolutePath;
            var path = Path.Combine(temp, "WMaps");
            string pathGroundOVerlayOption = new string("");
            var currentFile = new List<string>();
            if (File.Exists(Path.Combine(path, "CurrentFile")))
            {


                currentFile = Second_activity.ReadFile(Path.Combine(path, "CurrentFile"));
                pathGroundOVerlayOption = Path.Combine(path, currentFile[0],"GroundOverlayOption");
            }
            var file = new List<string>();
            if (File.Exists(pathGroundOVerlayOption))
            {
                using (var sr = new StreamReader(pathGroundOVerlayOption))
                {
                    string line;
                    while ((line = sr.ReadLine()) != null)
                    {
                        file.Add(line);
                    }
                }
            }
            if (currentFile.Count > 0)
            {
                if (true ) 
                {
                    //var image = BitmapDescriptorFactory.FromBitmap();
                    // var sourceBitmap = Android.Graphics.BitmapFactory.DecodeFile(file[0]);
                    //// var a = Android.Graphics.BitmapFactory.DecodeFile(file[0]);
                    // var listOfBitmap = new List<Android.Graphics.Bitmap>();

                    // var countOfBitmap = (file.Count - 1) / 6;
                    // for (int i = 0; i < countOfBitmap / 2; i++)
                    // {
                    //     for (int j = 0; j < countOfBitmap/2; j++)
                    //     {
                    //         listOfBitmap.Add(Android.Graphics.Bitmap.CreateBitmap(sourceBitmap,
                    //             j * (sourceBitmap.Width / (int)Math.Sqrt( countOfBitmap)),
                    //             i * (sourceBitmap.Height / (int)Math.Sqrt(countOfBitmap)),
                    //             sourceBitmap.Width / (int)Math.Sqrt(countOfBitmap),
                    //             sourceBitmap.Height / (int)Math.Sqrt(countOfBitmap)));
                    //     }
                    // }
                    // for (int i = 0; i < countOfBitmap; i++)
                    // {
                    //     using (var newBmp = File.Create(Path.Combine(path, "TestBitmap.jpeg")))
                    //     {
                    //         listOfBitmap[0].Compress(Android.Graphics.Bitmap.CompressFormat.Jpeg, 100, newBmp);
                    //     }
                    // }
                    if (currentFile.Count > 0 && long.Parse(currentFile[1]) > 15 * 1024 * 1024)
                    {


                        var folderPath = Path.Combine(path, file[0]);

                        int index = 0;
                        for (int i = 3; i < file.Count; i += 6)
                        {
                            var resultImagePath = Path.Combine(folderPath, "files", $"{index}.jpeg");
                            var image = BitmapDescriptorFactory.FromPath(resultImagePath);
                            index++;
                            GroundOverlayOptions groundOverlayOptions = new GroundOverlayOptions()
                            .Position(new LatLng(double.Parse(file[i]), double.Parse(file[i + 1])), float.Parse(file[i + 2]), float.Parse(file[i + 3]))
                            .InvokeBearing(float.Parse(file[i + 4]))
                            .InvokeImage(image)
                            .Clickable(true);
                            gMap.AddGroundOverlay(groundOverlayOptions);

                        }

                        // var a =Android.Graphics.BitmapFactory.DecodeFile(file[5]);
                        //  var bitmap =Android.Graphics.Bitmap.CreateBitmap(a, 0, 0, a.Width / 4, a.Height/4);
                        //  var image = BitmapDescriptorFactory.FromBitmap(bitmap);
                        //GroundOverlayOptions groundOverlayOptions = new GroundOverlayOptions()
                        //    .Position(new LatLng(double.Parse(file[0]), double.Parse(file[1])), float.Parse(file[2]), float.Parse(file[3]))
                        //    .InvokeBearing(float.Parse(file[4]))
                        //    .InvokeImage(image)
                        //    .Clickable(true);
                        //gMap.AddGroundOverlay(groundOverlayOptions);

                        //Android.Graphics.Bitmap.CreateBitmap()


                        LatLng location = new LatLng(double.Parse(file[3]), double.Parse(file[4]));
                        CameraPosition.Builder builder = CameraPosition.InvokeBuilder();
                        builder.Target(location);
                        builder.Zoom(18);
                        CameraPosition cameraPosition = builder.Build();
                        CameraUpdate cameraUpdate = CameraUpdateFactory.NewCameraPosition(cameraPosition);
                        gMap.MoveCamera(cameraUpdate);
                    }
                    else
                    {
                        file = Second_activity.ReadFile(Path.Combine(path, currentFile[0], "GroundOverlayOption"));
                        var a = Android.Graphics.BitmapFactory.DecodeFile(file[5]);
                        
                        var image = BitmapDescriptorFactory.FromBitmap(a);
                        GroundOverlayOptions groundOverlayOptions = new GroundOverlayOptions()
                            .Position(new LatLng(double.Parse(file[0]), double.Parse(file[1])), float.Parse(file[2]), float.Parse(file[3]))
                            .InvokeBearing(float.Parse(file[4]))
                            .InvokeImage(image)
                            .Clickable(true);
                        gMap.AddGroundOverlay(groundOverlayOptions);

                        LatLng location = new LatLng(double.Parse(file[0]), double.Parse(file[1]));
                        CameraPosition.Builder builder = CameraPosition.InvokeBuilder();
                        builder.Target(location);
                        builder.Zoom(18);
                        CameraPosition cameraPosition = builder.Build();
                        CameraUpdate cameraUpdate = CameraUpdateFactory.NewCameraPosition(cameraPosition);
                        gMap.MoveCamera(cameraUpdate);
                    }
                    //catch (System.Exception)
                    //{
                    //    Directory.Delete(path, true);

                    //};

                }
            }
        }

        bool isStart = true;
        private GoogleMap gMap;
        private void SetUpMap()
        {
            if (gMap == null)
            {
                FragmentManager.FindFragmentById<MapFragment>(Resource.Id.map).GetMapAsync(this);
            }
        }
        public void OnMapReady(GoogleMap googleMap)
        {
           
            googleMap.MapType = GoogleMap.MapTypeSatellite;
            if (isStart)
            {
                googleMap.MyLocationEnabled = true;
                isStart = false;
            }
            gMap = googleMap;
            gMap.SetOnGroundOverlayClickListener(this);
            ViewGraundOverlay();
        }
        public override void OnRequestPermissionsResult(int requestCode, string[] permissions, [GeneratedEnum] Android.Content.PM.Permission[] grantResults)
        {
            Xamarin.Essentials.Platform.OnRequestPermissionsResult(requestCode, permissions, grantResults);

            base.OnRequestPermissionsResult(requestCode, permissions, grantResults);
        }
        public bool OnNavigationItemSelected(IMenuItem item)
        {
            switch (item.ItemId)
            {
                case Resource.Id.navigation_home:
                    return true;
                case Resource.Id.navigation_dashboard:
                    this.Finish();
                    StartActivity(typeof(Second_activity));
                    return true;
            }
            return false;
        }

        public void OnGroundOverlayClick(GroundOverlay groundOverlay)
        {
            Dialog dialog = new Dialog(this);
            dialog.SetContentView(Resource.Layout.SetTransparencyDialog);
            var transparencyBar = dialog.FindViewById<SeekBar>(Resource.Id.seekBar1);
            transparencyBar.Max = 100;
            transparencyBar.Min = 0;
            transparencyBar.SetProgress((int)(groundOverlay.Transparency*100), true);
            var button = dialog.FindViewById<Button>(Resource.Id.Close_dialog);
            button.Click += (s, q) =>
            {
                groundOverlay.Transparency = transparencyBar.Progress / 100f;
                dialog.Dismiss();
            };
            dialog.SetCancelable(false);
            dialog.Show();
        }
    }
}