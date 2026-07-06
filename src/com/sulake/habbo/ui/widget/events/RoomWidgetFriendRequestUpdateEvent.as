package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetFriendRequestUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const SHOW_FRIEND_REQUEST:String = "RWFRUE_SHOW_FRIEND_REQUEST";
      
      public static const HIDE_FRIEND_REQUEST:String = "RWFRUE_HIDE_FRIEND_REQUEST";
      
      private var _SafeStr_7451:int;
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      public function RoomWidgetFriendRequestUpdateEvent(param1:String, param2:int, param3:int = 0, param4:String = null, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_7451 = param2;
         _SafeStr_5971 = param3;
         _userName = param4;
      }
      
      public function get requestId() : int
      {
         return _SafeStr_7451;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7451 = "_-uW"
 */
