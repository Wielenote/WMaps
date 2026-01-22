using System;
using System.Collections.Generic;
using System.Text;

namespace WMaps
{
    public class GeoPoint
    {
        public double Lat { get; }
        public double Long { get; }
        public GeoPoint (double latitude, double longitude)
        {
            Lat = latitude;
            Long = longitude;
        }
        public GeoPoint()
        {
            Lat = 0;
            Long = 0;
        }
    }
}
