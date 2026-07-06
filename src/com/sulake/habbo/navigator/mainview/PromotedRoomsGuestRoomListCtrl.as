package com.sulake.habbo.navigator.mainview
{
   import _SafePkg_2008._SafeCls_4304;
   import com.sulake.habbo.navigator.HabboNavigator;
   import com.sulake.habbo.navigator.domain.RoomSessionTags;
   
   public class PromotedRoomsGuestRoomListCtrl extends GuestRoomListCtrl
   {
      
      private var _SafeStr_4689:_SafeCls_4304;
      
      public function PromotedRoomsGuestRoomListCtrl(param1:HabboNavigator)
      {
         super(param1,-6,false);
      }
      
      public function set category(param1:_SafeCls_4304) : void
      {
         _SafeStr_4689 = param1;
      }
      
      override public function getRooms() : Array
      {
         return _SafeStr_4689.rooms;
      }
      
      override public function beforeEnterRoom(param1:int) : void
      {
         navigator.data.roomSessionTags = new RoomSessionTags(_SafeStr_4689.code,"" + (param1 + 2));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4304 = "_-x13"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4689 = "_-2N"
 */
