package com.sulake.habbo.session.events
{
   import flash.display.BitmapData;
   import flash.events.Event;
   
   public class BadgeImageReadyEvent extends Event
   {
      
      public static const BADGE_READY:String = "BIRE_BADGE_IMAGE_READY";
      
      private var _SafeStr_5053:String;
      
      private var _SafeStr_4582:BitmapData;
      
      public function BadgeImageReadyEvent(param1:String, param2:BitmapData, param3:Boolean = false, param4:Boolean = false)
      {
         super("BIRE_BADGE_IMAGE_READY",param3,param4);
         _SafeStr_5053 = param1;
         _SafeStr_4582 = param2;
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_5053;
      }
      
      public function get badgeImage() : BitmapData
      {
         return _SafeStr_4582;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_5053 = "_-oP"
 */
