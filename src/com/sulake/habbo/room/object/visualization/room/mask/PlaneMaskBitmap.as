package com.sulake.habbo.room.object.visualization.room.mask
{
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   
   public class PlaneMaskBitmap
   {
      
      public static const _SafeStr_8251:Number = -1;
      
      public static const MAX_NORMAL_COORDINATE_VALUE:Number = 1;
      
      private var _SafeStr_5171:_SafeCls_3904 = null;
      
      private var _SafeStr_8850:Number = -1;
      
      private var _SafeStr_9038:Number = 1;
      
      private var _SafeStr_9101:Number = -1;
      
      private var _SafeStr_9026:Number = 1;
      
      public function PlaneMaskBitmap(param1:_SafeCls_3904, param2:Number = -1, param3:Number = 1, param4:Number = -1, param5:Number = 1)
      {
         super();
         _SafeStr_8850 = param2;
         _SafeStr_9038 = param3;
         _SafeStr_9101 = param4;
         _SafeStr_9026 = param5;
         _SafeStr_5171 = param1;
      }
      
      public function get asset() : _SafeCls_3904
      {
         return _SafeStr_5171;
      }
      
      public function get normalMinX() : Number
      {
         return _SafeStr_8850;
      }
      
      public function get normalMaxX() : Number
      {
         return _SafeStr_9038;
      }
      
      public function get normalMinY() : Number
      {
         return _SafeStr_9101;
      }
      
      public function get normalMaxY() : Number
      {
         return _SafeStr_9026;
      }
      
      public function dispose() : void
      {
         _SafeStr_5171 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeStr_5171 = "_-aU"
 * @identifier _SafeStr_8251 = "_-K2o"
 * @identifier _SafeStr_8850 = "_-V2A"
 * @identifier _SafeStr_9026 = "_-Zc"
 * @identifier _SafeStr_9038 = "_-M2r"
 * @identifier _SafeStr_9101 = "_-B2b"
 */
