package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetConversionPointMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_10745:String = "RWCPM_CONVERSION_POINT";
      
      private var _SafeStr_4689:String;
      
      private var _SafeStr_9391:String;
      
      private var _action:String;
      
      private var _extraString:String;
      
      private var _SafeStr_9033:int;
      
      public function RoomWidgetConversionPointMessage(param1:String, param2:String, param3:String, param4:String, param5:String = "", param6:int = 0)
      {
         super(param1);
         _SafeStr_4689 = param2;
         _SafeStr_9391 = param3;
         _action = param4;
         _extraString = param5 ? param5 : "";
         _SafeStr_9033 = param6 ? param6 : 0;
      }
      
      public function get category() : String
      {
         return _SafeStr_4689;
      }
      
      public function get pointType() : String
      {
         return _SafeStr_9391;
      }
      
      public function get action() : String
      {
         return _action;
      }
      
      public function get extraString() : String
      {
         return _extraString;
      }
      
      public function get extraInt() : int
      {
         return _SafeStr_9033;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_9033 = "_-91C"
 * @identifier _SafeStr_9391 = "_-O1G"
 * @identifier _SafeStr_10745 = "_-c7"
 */
