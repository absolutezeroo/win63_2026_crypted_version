package com.sulake.room.object.visualization.utils
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_1742;
   import flash.display.BitmapData;
   
   public class _SafeCls_3905 implements _SafeCls_3904
   {
      
      private static const _SafeStr_6685:Vector.<_SafeCls_3905> = new Vector.<_SafeCls_3905>();
      
      private var _assetName:String;
      
      private var _libraryAssetName:String;
      
      private var _SafeStr_5171:BitmapDataAsset;
      
      private var _flipH:Boolean;
      
      private var _flipV:Boolean;
      
      private var _SafeStr_10186:Boolean;
      
      private var _offsetX:int;
      
      private var _offsetY:int;
      
      private var _width:int;
      
      private var _SafeStr_4970:int;
      
      private var _SafeStr_5267:Boolean;
      
      public function _SafeCls_3905()
      {
         super();
      }
      
      public static function allocate(param1:String, param2:String, param3:_SafeCls_1742, param4:Boolean, param5:Boolean, param6:int, param7:int, param8:Boolean = false) : _SafeCls_3905
      {
         var _loc9_:_SafeCls_3905 = _SafeStr_6685.length > 0 ? _SafeStr_6685.pop() : new _SafeCls_3905();
         _loc9_._assetName = param1;
         _loc9_._libraryAssetName = param2;
         var _loc10_:BitmapDataAsset = param3 as BitmapDataAsset;
         if(_loc10_ != null)
         {
            _loc9_._SafeStr_5171 = _loc10_;
            _loc9_._SafeStr_5267 = false;
         }
         else
         {
            _loc9_._SafeStr_5171 = null;
            _loc9_._SafeStr_5267 = true;
         }
         _loc9_._flipH = param4;
         _loc9_._flipV = param5;
         _loc9_._offsetX = param6;
         _loc9_._offsetY = param7;
         _loc9_._SafeStr_10186 = param8;
         return _loc9_;
      }
      
      public function recycle() : void
      {
         _SafeStr_5171 = null;
         _SafeStr_6685.push(this);
      }
      
      private function initialize() : void
      {
         var _loc1_:BitmapData = null;
         if(!_SafeStr_5267 && _SafeStr_5171 != null)
         {
            _loc1_ = _SafeStr_5171.content as BitmapData;
            if(_loc1_ != null)
            {
               _width = _loc1_.width;
               _SafeStr_4970 = _loc1_.height;
            }
            _SafeStr_5267 = true;
         }
      }
      
      public function get flipV() : Boolean
      {
         return _flipV;
      }
      
      public function get flipH() : Boolean
      {
         return _flipH;
      }
      
      public function get width() : int
      {
         initialize();
         return _width;
      }
      
      public function get height() : int
      {
         initialize();
         return _SafeStr_4970;
      }
      
      public function get assetName() : String
      {
         return _assetName;
      }
      
      public function get libraryAssetName() : String
      {
         return _libraryAssetName;
      }
      
      public function get asset() : _SafeCls_1742
      {
         return _SafeStr_5171;
      }
      
      public function get usesPalette() : Boolean
      {
         return _SafeStr_10186;
      }
      
      public function get offsetX() : int
      {
         if(!_flipH)
         {
            return _offsetX;
         }
         return -(width + _offsetX);
      }
      
      public function get offsetY() : int
      {
         if(!_flipV)
         {
            return _offsetY;
         }
         return -(height + _offsetY);
      }
      
      public function get originalOffsetX() : int
      {
         return _offsetX;
      }
      
      public function get originalOffsetY() : int
      {
         return _offsetY;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeCls_3905 = "_-Gn"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_5171 = "_-aU"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_6685 = "_-a1d"
 * @identifier _SafeStr_10186 = "_-w1X"
 */
