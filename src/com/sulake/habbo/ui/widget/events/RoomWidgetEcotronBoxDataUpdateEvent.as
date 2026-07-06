package com.sulake.habbo.ui.widget.events
{
   import flash.display.BitmapData;
   
   public class RoomWidgetEcotronBoxDataUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const UPDATE_PACKAGEINFO:String = "RWEBDUE_PACKAGEINFO";
      
      public static const _SafeStr_10424:String = "RWEBDUE_CONTENTS";
      
      private var _SafeStr_4841:int = -1;
      
      private var _text:String;
      
      private var _furniTypeName:String;
      
      private var _SafeStr_4593:Boolean;
      
      private var _SafeStr_9190:BitmapData;
      
      public function RoomWidgetEcotronBoxDataUpdateEvent(param1:String, param2:int, param3:String, param4:String, param5:Boolean = false, param6:BitmapData = null, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param7,param8);
         _SafeStr_4841 = param2;
         _text = param3;
         _furniTypeName = param4;
         _SafeStr_4593 = param5;
         _SafeStr_9190 = param6;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get controller() : Boolean
      {
         return _SafeStr_4593;
      }
      
      public function get iconBitmapData() : BitmapData
      {
         return _SafeStr_9190;
      }
      
      public function get furniTypeName() : String
      {
         return _furniTypeName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_9190 = "_-D2f"
 * @identifier _SafeStr_10424 = "_-g1X"
 */
