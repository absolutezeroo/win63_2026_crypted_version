package com.sulake.habbo.session.events
{
   import flash.display.BitmapData;
   import flash.events.Event;
   
   public class FurniIconImageReadyEvent extends Event
   {
      
      public static const _SafeStr_11210:String = "FIIRE_ICON_READY";
      
      private var _SafeStr_9355:Boolean;
      
      private var _SafeStr_8605:int;
      
      private var _SafeStr_7590:String;
      
      private var _assetName:String;
      
      private var _SafeStr_4582:BitmapData;
      
      public function FurniIconImageReadyEvent(param1:String, param2:Boolean, param3:int, param4:String, param5:BitmapData, param6:Boolean = false, param7:Boolean = false)
      {
         super("FIIRE_ICON_READY",param6,param7);
         _assetName = param1;
         _SafeStr_9355 = param2;
         _SafeStr_8605 = param3;
         _SafeStr_7590 = param4;
         _SafeStr_4582 = param5;
      }
      
      public function get assetName() : String
      {
         return _assetName;
      }
      
      public function get wallItem() : Boolean
      {
         return _SafeStr_9355;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_8605;
      }
      
      public function get extra() : String
      {
         return _SafeStr_7590;
      }
      
      public function get furniIconImage() : BitmapData
      {
         return _SafeStr_4582;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_8605 = "_-mJ"
 * @identifier _SafeStr_9355 = "_-81g"
 * @identifier _SafeStr_11210 = "_-119"
 */
