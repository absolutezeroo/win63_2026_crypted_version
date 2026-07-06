package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetOpenProfileMessage extends RoomWidgetMessage
   {
      
      public static const _SafeStr_11621:String = "RWOPEM_OPEN_USER_PROFILE";
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_9754:String;
      
      public function RoomWidgetOpenProfileMessage(param1:String, param2:int, param3:String)
      {
         super(param1);
         _SafeStr_5971 = param2;
         _SafeStr_9754 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get trackingLocation() : String
      {
         return _SafeStr_9754;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_9754 = "_-b1y"
 * @identifier _SafeStr_11621 = "_-N1x"
 */
