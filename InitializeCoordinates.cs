using GeoCoordinatePortable;
using System;
using System.Collections.Generic;
using System.Globalization;
using System.IO;

namespace WMaps
{
    public class InitializeCoordinates
    {
        public Dictionary<Corners, GeoCoordinate> Coordinates { get; }
        public List<List<GeoCoordinate>> SplitCoordinatesValues { get; }
        public enum Corners
        {
            btmLeft,
            btmRight,
            upRight,
            upLeft
        };
        public InitializeCoordinates(string filePath)
        {
            var file = ReadFile(filePath);
             Coordinates = FindCoordinates(file);
        }
        private static Dictionary<Corners, GeoCoordinate> FindCoordinates(List<string> file)
        {
            for (int i = 0; i < file.Count; i++)
            {
                if (file[i].Contains("<coordinates>"))
                {
                    return SplitCoordinates(file[i + 1]);
                }
                if (file[i + 1].Contains("north"))
                {
                    return GetCoordinates(file);
                }
            }
            return null;
        }
        private static Dictionary<Corners,GeoCoordinate> GetCoordinates(List<string> file)
        {
            Dictionary<Corners, GeoCoordinate> coordinates = new Dictionary<Corners, GeoCoordinate>() {
                {Corners.btmLeft,new GeoCoordinate()},
                { Corners.btmRight,new GeoCoordinate()},
                { Corners.upRight,new GeoCoordinate()},
                { Corners.upLeft,new GeoCoordinate()} };
            List<string> lines = new List<string>();
            for (int i = 0; i < file.Count; i++)
            {
                if (file[i].Contains("north"))
                {
                    lines.Add(GetSingleCoordinate(file, i)); //north
                    lines.Add(GetSingleCoordinate(file, i+1)); // south
                    lines.Add(GetSingleCoordinate(file, i+2)); //east
                    lines.Add(GetSingleCoordinate(file, i+3)); // west
                    break;
                }
            }
            coordinates[Corners.btmLeft] = new GeoCoordinate(double.Parse(lines[1], CultureInfo.InvariantCulture), double.Parse(lines[3], CultureInfo.InvariantCulture));
            coordinates[Corners.btmRight] = new GeoCoordinate(double.Parse(lines[1], CultureInfo.InvariantCulture), double.Parse(lines[2], CultureInfo.InvariantCulture));
            coordinates[Corners.upRight] = new GeoCoordinate(double.Parse(lines[0], CultureInfo.InvariantCulture), double.Parse(lines[2], CultureInfo.InvariantCulture));
            coordinates[Corners.upLeft] = new GeoCoordinate(double.Parse(lines[0], CultureInfo.InvariantCulture), double.Parse(lines[3], CultureInfo.InvariantCulture));
            return coordinates;
        }
        public static string GetSingleCoordinate(List<string> file,int i)
        {
            return (file[i].Substring(file[i].IndexOf('>')+1, file[i].LastIndexOf('<') - (file[i].IndexOf('>')+1)));

        }
        private static Dictionary<Corners, GeoCoordinate> SplitCoordinates(string line)
        {
            Dictionary<Corners, GeoCoordinate> coordinates = new Dictionary<Corners, GeoCoordinate>() { 
                {Corners.btmLeft,new GeoCoordinate()},
                { Corners.btmRight,new GeoCoordinate()}, 
                { Corners.upRight,new GeoCoordinate()},
                { Corners.upLeft,new GeoCoordinate()} };
            for (int i = 0; i < 4; i++)
            {
                coordinates[(Corners)i] = WriteCoordinateToDictionary(ref line, (Corners)i);
            }
            return coordinates;
        }


        private static GeoCoordinate WriteCoordinateToDictionary(ref string line,Corners corner)
        {
            var indexOfSTartCoordinates = FindIndexOfFirstDigit(line);
            var indexOfZero = line.IndexOf(",0");
            var tempLine = line.Substring(indexOfSTartCoordinates, indexOfZero - indexOfSTartCoordinates);
            var longitude = tempLine.Substring(0, tempLine.IndexOf(","));
            var latitude = tempLine.Substring(tempLine.IndexOf(",") + 1, tempLine.Length - tempLine.IndexOf(",") - 1);
            line = line.Remove(0, indexOfZero + 2);
           return new GeoCoordinate(double.Parse(latitude, CultureInfo.InvariantCulture), double.Parse(longitude, CultureInfo.InvariantCulture));
            
        }
        private static int FindIndexOfFirstDigit(string line)
        {
            for (int i = 0; i < line.Length; i++)
            {
                if (char.IsDigit(line[i]))
                {
                    return i;
                }
            }
            return 0;
        }
        private static List<string> ReadFile(string path)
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



        public InitializeCoordinates(string path, int countOFParts) : this(path)
        {
            var listOfCoordinates = new GeoCoordinate[countOFParts + 1,countOFParts + 1];
            listOfCoordinates[0, 0] = Coordinates[Corners.upLeft];
            listOfCoordinates[0, countOFParts] = Coordinates[Corners.upRight];
            listOfCoordinates[countOFParts, 0] = Coordinates[Corners.btmLeft];
            listOfCoordinates[countOFParts, countOFParts] = Coordinates[Corners.btmRight];
            SetColumnCoordinates(ref listOfCoordinates, countOFParts, 0);
            SetColumnCoordinates(ref listOfCoordinates, countOFParts, countOFParts);
            for (int i = 0; i < countOFParts + 1; i++)
            {
                SetLineCoordinates(ref listOfCoordinates, countOFParts, i);
            }
            SplitCoordinatesValues = new List<List<GeoCoordinate>>();
            for (int i = 0; i < countOFParts + 1; i++)
            {
                SplitCoordinatesValues.Add(ConvertArrayLineToList(listOfCoordinates,i));
            }
        }
        List<GeoCoordinate> ConvertArrayLineToList(GeoCoordinate[,] geoCoordinates, int i)
        {
            var result = new List<GeoCoordinate>();
            for (int j = 0; j < geoCoordinates.GetLength(0); j++)
            {
                result.Add(geoCoordinates[i,j]);
            }
            return result;
        }
        void SetColumnCoordinates(ref GeoCoordinate[,] geoCoordinates,int countOfParts,int i)
        {
            var asimut = Geodesia.FindAsimut(geoCoordinates[0, i], geoCoordinates[countOfParts, i]);
            var distance = geoCoordinates[0, i].GetDistanceTo(geoCoordinates[countOfParts, i])/1000/6371/countOfParts;
            for (int j = 1; j < countOfParts; j++)
            {
                geoCoordinates[j, i] = FindGeoPoint(geoCoordinates[j-1, i], asimut, distance);
            }
        }
        void SetLineCoordinates(ref GeoCoordinate[,] listOfCoordinates, int countOfParts,int j)
        {
            var asimut = Geodesia.FindAsimut(listOfCoordinates[j, 0], listOfCoordinates[j, countOfParts]);
            var distance = listOfCoordinates[j, 0].GetDistanceTo(listOfCoordinates[j, countOfParts]) / 1000 / 6371 / countOfParts;
            for (int i = 1; i < countOfParts; i++)
            {
                listOfCoordinates[j, i] = FindGeoPoint(listOfCoordinates[j, i - 1], asimut, distance);
            }
        }
        GeoCoordinate FindGeoPoint(GeoCoordinate  point, double asimut, double distance)
        {
            var lat = Geodesia.FindLatitude(point.Latitude, distance, asimut);
            var lng =point.Longitude + Geodesia.FindLongitude(distance, asimut, point.Latitude);
            return new GeoCoordinate(lat, lng);
        }
    }
}
