package com.sulake.habbo.session
{
   import flash.display.BitmapData;
   
   public class BadgeInfo
   {
      
      private var _SafeStr_4582:BitmapData;
      
      private var _SafeStr_9843:Boolean;
      
      public function BadgeInfo(param1:BitmapData, param2:Boolean)
      {
         super();
         _SafeStr_4582 = param1;
         _SafeStr_9843 = param2;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_4582;
      }
      
      public function get placeHolder() : Boolean
      {
         return _SafeStr_9843;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_9843 = "_-P2t"
 */
