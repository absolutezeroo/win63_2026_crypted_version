package com.sulake.habbo.navigator.roomsettings
{
   import _SafePkg_1755._SafeCls_1754;
   import _SafePkg_1755._SafeCls_2817;
   import _SafePkg_1764._SafeCls_2047;
   import _SafePkg_1764._SafeCls_1877;
   import _SafePkg_1764._SafeCls_1774;
   import com.sulake.core.communication.messages.IMessageEvent;
   import flash.utils.Dictionary;
   
   public class _SafeCls_3514
   {
      
      private var _SafeStr_6796:Dictionary = new Dictionary();
      
      private var _SafeStr_4652:Array;
      
      public function _SafeCls_3514()
      {
         super();
      }
      
      public function onFriendsListFragment(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1754 = (param1 as _SafeCls_2047).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         for each(var _loc3_ in _loc2_.friendFragment)
         {
            _SafeStr_6796[_loc3_.id] = _loc3_.name;
         }
      }
      
      public function onFriendListUpdate(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2817 = (param1 as _SafeCls_1877).getParser();
         for each(var _loc3_ in _loc2_.removedFriendIds)
         {
            _SafeStr_6796[_loc3_] = null;
         }
         for each(var _loc4_ in _loc2_.addedFriends)
         {
            _SafeStr_6796[_loc4_.id] = _loc4_.name;
         }
         _SafeStr_4652 = _loc2_.removedFriendIds.length > 0 || _loc2_.addedFriends.length > 0 ? null : _SafeStr_4652;
      }
      
      public function get list() : Array
      {
         var _loc3_:int = 0;
         var _loc2_:String = null;
         if(_SafeStr_4652 == null)
         {
            _SafeStr_4652 = [];
            for(var _loc1_ in _SafeStr_6796)
            {
               _loc3_ = int(_loc1_);
               _loc2_ = _SafeStr_6796[_loc3_];
               if(_loc2_ != null)
               {
                  _SafeStr_4652.push(new FriendEntryData(_loc3_,_loc2_));
               }
            }
            _SafeStr_4652.sortOn("userName",1);
         }
         return _SafeStr_4652;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1754 = "_-6s"
 * @identifier _SafeCls_1774 = "_-Jd"
 * @identifier _SafeCls_1877 = "_-9v"
 * @identifier _SafeCls_2047 = "_-71i"
 * @identifier _SafeCls_2817 = "_-O1b"
 * @identifier _SafeCls_3514 = "_-2P"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_6796 = "_-U9"
 */
