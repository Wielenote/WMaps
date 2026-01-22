using Android.App;
using Android.Content;
using Android.Content.Res;
using Android.Graphics;
using Android.OS;
using Android.Runtime;
using Android.Views;
using Android.Widget;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;

namespace WMaps
{
    class MyListViewAdapter:BaseAdapter<string>
    {
        private Context _context;
        private List<string> _items;
        AssetManager _asset;
        public MyListViewAdapter(Context context,List<string> items,AssetManager asset)
        {
            _context = context;
            _items = items;
            _asset = asset;

        }
        public override int Count => _items.Count;
        public override long GetItemId(int position)
        {
            return position;
        }
        public override string this[int position] => _items[position];
        public override View GetView(int position, View convertView, ViewGroup parent)
        {
            View row = convertView;

            if (row == null)
            {
                row = LayoutInflater.From(_context).Inflate(Resource.Layout.listViewRow, null, false);
            }
            TextView txtName = row.FindViewById<TextView>(Resource.Id.txtName);
            Typeface tf = Typeface.CreateFromAsset(_asset, "myFont.ttf");
            txtName.SetTypeface(tf, TypefaceStyle.Italic);

            txtName.Text = _items[position];
            return row;
        }
    }
}