package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetTrophyDataUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const UPDATE_TROPHY_DATA:String = "RWTDUE_TROPHY_DATA";
      
      private var _color:Number;
      
      private var _name:String;
      
      private var _SafeStr_6343:String;
      
      private var _SafeStr_5626:String;
      
      private var _SafeStr_8455:int;
      
      public function RoomWidgetTrophyDataUpdateEvent(param1:String, param2:Number, param3:String, param4:String, param5:String, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param7,param8);
         _color = param2;
         _name = param3;
         _SafeStr_6343 = param4;
         _SafeStr_5626 = param5;
         _SafeStr_8455 = param6;
      }
      
      public function get color() : Number
      {
         return _color;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get date() : String
      {
         return _SafeStr_6343;
      }
      
      public function get message() : String
      {
         return _SafeStr_5626;
      }
      
      public function get viewType() : int
      {
         return _SafeStr_8455;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_6343 = "_-g1S"
 * @identifier _SafeStr_8455 = "_-WM"
 */
