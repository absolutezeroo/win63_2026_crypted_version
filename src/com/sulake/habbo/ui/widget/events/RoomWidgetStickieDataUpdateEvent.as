package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetStickieDataUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const UPDATE_STICKIE_DATA:String = "RWSDUE_STICKIE_DATA";
      
      private var _SafeStr_4841:int = -1;
      
      private var _SafeStr_6938:String;
      
      private var _text:String;
      
      private var _SafeStr_5209:String;
      
      private var _SafeStr_4593:Boolean;
      
      public function RoomWidgetStickieDataUpdateEvent(param1:String, param2:int, param3:String, param4:String, param5:String, param6:Boolean, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param7,param8);
         _SafeStr_4841 = param2;
         _SafeStr_6938 = param3;
         _text = param4;
         _SafeStr_5209 = param5;
         _SafeStr_4593 = param6;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get objectType() : String
      {
         return _SafeStr_6938;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get colorHex() : String
      {
         return _SafeStr_5209;
      }
      
      public function get controller() : Boolean
      {
         return _SafeStr_4593;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5209 = "_-OM"
 * @identifier _SafeStr_6938 = "_-a1k"
 */
