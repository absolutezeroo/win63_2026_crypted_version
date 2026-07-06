package com.sulake.habbo.advertisement.events
{
   import flash.display.BitmapData;
   import flash.events.Event;
   
   public class AdEvent extends Event
   {
      
      public static const ROOM_AD_IMAGE_LOADED:String = "AE_ROOM_AD_IMAGE_LOADED";
      
      public static const ROOM_AD_IMAGE_LOADING_FAILED:String = "AE_ROOM_AD_IMAGE_LOADING_FAILED";
      
      public static const ROOM_AD_SHOW:String = "AE_ROOM_AD_SHOW";
      
      private var _SafeStr_4582:BitmapData;
      
      private var _SafeStr_6722:int;
      
      private var _SafeStr_4899:String;
      
      private var _SafeStr_8292:String;
      
      private var _SafeStr_9895:BitmapData;
      
      private var _SafeStr_9773:BitmapData;
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_8829:int;
      
      public function AdEvent(param1:String, param2:int, param3:BitmapData = null, param4:String = "", param5:String = "", param6:BitmapData = null, param7:BitmapData = null, param8:int = -1, param9:int = -1, param10:Boolean = false, param11:Boolean = false)
      {
         super(param1,param10,param11);
         _SafeStr_4582 = param3;
         _SafeStr_6722 = param2;
         _SafeStr_4899 = param4;
         _SafeStr_8292 = param5;
         _SafeStr_9895 = param6;
         _SafeStr_9773 = param7;
         _SafeStr_4841 = param8;
         _SafeStr_8829 = param9;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_4582;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get imageUrl() : String
      {
         return _SafeStr_4899;
      }
      
      public function get clickUrl() : String
      {
         return _SafeStr_8292;
      }
      
      public function get adWarningL() : BitmapData
      {
         return _SafeStr_9895;
      }
      
      public function get adWarningR() : BitmapData
      {
         return _SafeStr_9773;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get objectCategory() : int
      {
         return _SafeStr_8829;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_4899 = "_-D11"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_8292 = "_-Iu"
 * @identifier _SafeStr_8829 = "_-r1z"
 * @identifier _SafeStr_9773 = "_-W0"
 * @identifier _SafeStr_9895 = "_-z1B"
 */
