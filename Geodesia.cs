using Android.App;
using Android.Content;
using Android.OS;
using Android.Runtime;
using Android.Views;
using Android.Widget;
using GeoCoordinatePortable;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace WMaps
{
    static class Geodesia
    {
        public static double FindAsimut(double llat1, double llong1, double llat2, double llong2)
        {
            var lat1 = llat1 * Math.PI / 180;
            var lat2 = llat2 * Math.PI / 180;
            var long1 = llong1 * Math.PI / 180;
            var long2 = llong2 * Math.PI / 180;


            var cl1 = Math.Cos(lat1);
            var cl2 = Math.Cos(lat2);
            var sl1 = Math.Sin(lat1);
            var sl2 = Math.Sin(lat2);
            var delta = long2 - long1;
            var cdelta = Math.Cos(delta);
            var sdelta = Math.Sin(delta);



            var x = (cl1 * sl2) - (sl1 * cl2 * cdelta);
            var y = sdelta * cl2;
            var z = rad2deg(Math.Atan(-y / x));


            if (x < 0)
                z += 180;

            var z2 = (z + 180) % 360 - 180;
            z2 = -deg2rad(z2);
            var anglerad2 = z2 - ((2 * Math.PI) * Math.Floor((z2 / (2 * Math.PI))));
            return (anglerad2 * 180) / Math.PI;
        }
        public static double FindAsimut(GeoCoordinatePortable.GeoCoordinate first, GeoCoordinatePortable.GeoCoordinate second)
        {
            var lat1 = first.Latitude * Math.PI / 180;
            var lat2 = second.Latitude * Math.PI / 180;
            var long1 = first.Longitude * Math.PI / 180;
            var long2 = second.Longitude * Math.PI / 180;


            var cl1 = Math.Cos(lat1);
            var cl2 = Math.Cos(lat2);
            var sl1 = Math.Sin(lat1);
            var sl2 = Math.Sin(lat2);
            var delta = long2 - long1;
            var cdelta = Math.Cos(delta);
            var sdelta = Math.Sin(delta);



            var x = (cl1 * sl2) - (sl1 * cl2 * cdelta);
            var y = sdelta * cl2;
            var z = rad2deg(Math.Atan(-y / x));


            if (x < 0)
                z += 180;

            var z2 = (z + 180) % 360 - 180;
            z2 = -deg2rad(z2);
            var anglerad2 = z2 - ((2 * Math.PI) * Math.Floor((z2 / (2 * Math.PI))));
            return (anglerad2 * 180) / Math.PI;
        }
        /// <summary>
        /// Возвращает разницу долгот
        /// </summary>
        /// <param name="distance"></param>
        /// <param name="asimut"></param>
        /// <param name="lat1"></param>
        /// <returns></returns>
        public static double FindLongitude(double distance, double asimut, double lat1)
        {
            lat1 = deg2rad(lat1);
            asimut = deg2rad(asimut);
            return rad2deg(Math.Atan((Math.Sin(distance) * Math.Sin(asimut)) / (Math.Cos(lat1) * Math.Cos(distance) - Math.Sin(lat1) * Math.Sin(distance) * Math.Cos(asimut))));
        }
        public static double FindLatitude(double lat1, double distance, double asimut)
        {
            lat1 = deg2rad(lat1);
            asimut = deg2rad(asimut);
            return rad2deg(Math.Asin(Math.Sin(lat1) * Math.Cos(distance) + Math.Cos(lat1) * Math.Sin(distance) * Math.Cos(asimut)));
        }

        private static double deg2rad(double deg)
        {
            return (deg * Math.PI / 180.0);
        }

        private static double rad2deg(double rad)
        {
            return (rad * 180.0 / Math.PI);
        }
    }
}