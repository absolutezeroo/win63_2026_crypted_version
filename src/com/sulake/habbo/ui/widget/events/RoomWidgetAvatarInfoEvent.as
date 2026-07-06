package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetAvatarInfoEvent extends RoomWidgetUpdateEvent
   {
      
      public static const AVATAR_INFO:String = "RWAIE_AVATAR_INFO";
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _SafeStr_8226:int;
      
      private var _SafeStr_7952:Boolean;
      
      private var _SafeStr_7722:int;
      
      public function RoomWidgetAvatarInfoEvent(param1:int, param2:String, param3:int, param4:int, param5:Boolean, param6:Boolean = false, param7:Boolean = false)
      {
         super("RWAIE_AVATAR_INFO",param6,param7);
         _SafeStr_5971 = param1;
         _userName = param2;
         _SafeStr_8226 = param3;
         _SafeStr_7722 = param4;
         _SafeStr_7952 = param5;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get userType() : int
      {
         return _SafeStr_8226;
      }
      
      public function get roomIndex() : int
      {
         return _SafeStr_7722;
      }
      
      public function get allowNameChange() : Boolean
      {
         return _SafeStr_7952;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7722 = "_-Ic"
 * @identifier _SafeStr_7952 = "_-522"
 * @identifier _SafeStr_8226 = "_-v1w"
 */
