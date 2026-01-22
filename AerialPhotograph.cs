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
    class AerialPhotograph
    {
        public double Bearing { get; }
        public GeoCoordinate Center { get; }
        public double Width { get; }
        public double Height { get; }

        public AerialPhotograph(GeoCoordinate upLeft, GeoCoordinate upRight, GeoCoordinate btmLeft,GeoCoordinate btmRight, int countOfImages)
        {
            Center = FindCenter(btmLeft, upRight);
            Bearing = FindBearing(upLeft,upRight,Center);
            Width = upLeft.GetDistanceTo(upRight) /*/ Math.Sqrt(countOfImages)*/;
            Height = btmLeft.GetDistanceTo(upLeft)/* / Math.Sqrt(countOfImages)*/;
        }

        private double FindBearing(GeoCoordinate upLeft, GeoCoordinate upRight, GeoCoordinate center)
        {
            var tempPoint = FindGeoPoint(upLeft, upRight, 2);
            return Geodesia.FindAsimut(center, tempPoint);
        }

        private GeoCoordinate FindGeoPoint(GeoCoordinate upLeft, GeoCoordinate upRight, int del)
        {
            var lat = Geodesia.FindLatitude(upLeft.Latitude, upLeft.GetDistanceTo(upRight) / 1000 / 6371 / del, Geodesia.FindAsimut(upLeft, upRight));
            var lng = upLeft.Longitude + Geodesia.FindLongitude(upLeft.GetDistanceTo(upRight) / 1000 / 6371 / del, Geodesia.FindAsimut(upLeft, upRight),upLeft.Latitude);
            return new GeoCoordinate(lat, lng);
        }

        private GeoCoordinatePortable.GeoCoordinate FindCenter(GeoCoordinatePortable.GeoCoordinate btmLeft, GeoCoordinatePortable.GeoCoordinate upRight)
        {
            var asimut = Geodesia.FindAsimut(btmLeft, upRight);
            var latitude = Geodesia.FindLatitude(btmLeft.Latitude, btmLeft.GetDistanceTo(upRight) / 6371 / 1000 / 2, asimut);
            var longitude = btmLeft.Longitude + Geodesia.FindLongitude(btmLeft.GetDistanceTo(upRight) / 6371 / 1000 / 2, asimut, btmLeft.Latitude);
            return new GeoCoordinatePortable.GeoCoordinate(latitude, longitude);
        }
    }
}