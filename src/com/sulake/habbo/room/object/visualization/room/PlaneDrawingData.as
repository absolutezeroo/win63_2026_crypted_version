package com.sulake.habbo.room.object.visualization.room
{
   import com.sulake.room.object.visualization._SafeCls_2550;
   import flash.geom.Point;
   
   public class PlaneDrawingData implements _SafeCls_2550
   {
      
      private var _SafeStr_4713:Number;
      
      private var _SafeStr_6600:Vector.<Point>;
      
      private var _color:uint;
      
      private var _maskAssetNames:Array;
      
      private var _SafeStr_6651:Array;
      
      private var _SafeStr_6643:Array;
      
      private var _SafeStr_6767:Array;
      
      private var _SafeStr_10173:Boolean = false;
      
      private var _assetNames:Array = [];
      
      public function PlaneDrawingData(param1:PlaneDrawingData = null, param2:uint = 0, param3:Boolean = false)
      {
         super();
         _maskAssetNames = [];
         _SafeStr_6651 = [];
         _SafeStr_6643 = [];
         _SafeStr_6767 = [];
         if(param1 != null)
         {
            _maskAssetNames = param1._maskAssetNames;
            _SafeStr_6651 = param1._SafeStr_6651;
            _SafeStr_6643 = param1._SafeStr_6643;
            _SafeStr_6767 = param1._SafeStr_6767;
         }
         _color = param2;
         _SafeStr_10173 = param3;
      }
      
      public function addMask(param1:String, param2:Point, param3:Boolean, param4:Boolean) : void
      {
         _maskAssetNames.push(param1);
         _SafeStr_6651.push(param2);
         _SafeStr_6643.push(param3);
         _SafeStr_6767.push(param4);
      }
      
      public function addAssetColumn(param1:Array) : void
      {
         _assetNames.push(param1);
      }
      
      public function set z(param1:Number) : void
      {
         _SafeStr_4713 = param1;
      }
      
      public function get z() : Number
      {
         return _SafeStr_4713;
      }
      
      public function set cornerPoints(param1:Vector.<Point>) : void
      {
         _SafeStr_6600 = param1;
      }
      
      public function get cornerPoints() : Vector.<Point>
      {
         return _SafeStr_6600;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get maskAssetNames() : Array
      {
         return _maskAssetNames;
      }
      
      public function get maskAssetLocations() : Array
      {
         return _SafeStr_6651;
      }
      
      public function get maskAssetFlipHs() : Array
      {
         return _SafeStr_6643;
      }
      
      public function get maskAssetFlipVs() : Array
      {
         return _SafeStr_6767;
      }
      
      public function isBottomAligned() : Boolean
      {
         return _SafeStr_10173;
      }
      
      public function get assetNameColumns() : Array
      {
         return _assetNames;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2550 = "_-82n"
 * @identifier _SafeStr_4713 = "_-x1l"
 * @identifier _SafeStr_6600 = "_-02k"
 * @identifier _SafeStr_6643 = "_-I10"
 * @identifier _SafeStr_6651 = "_-R19"
 * @identifier _SafeStr_6767 = "_-Tq"
 * @identifier _SafeStr_10173 = "_-lD"
 */
