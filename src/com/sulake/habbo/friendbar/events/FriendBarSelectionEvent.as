package com.sulake.habbo.friendbar.events
{
   import flash.events.Event;
   
   public class FriendBarSelectionEvent extends Event
   {
      
      public static const FRIEND_SELECTED:String = "FBVE_FRIEND_SELECTED";
      
      private var _SafeStr_7252:int;
      
      private var _friendName:String;
      
      public function FriendBarSelectionEvent(param1:int, param2:String)
      {
         super("FBVE_FRIEND_SELECTED");
         _SafeStr_7252 = param1;
         _friendName = param2;
      }
      
      public function get friendId() : int
      {
         return _SafeStr_7252;
      }
      
      public function get friendName() : String
      {
         return _friendName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7252 = "_-qx"
 */
