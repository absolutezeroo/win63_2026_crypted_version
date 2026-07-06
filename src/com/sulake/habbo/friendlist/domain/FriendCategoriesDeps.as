package com.sulake.habbo.friendlist.domain
{
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.friendlist.HabboFriendList;
   import com.sulake.habbo.friendlist._SafeCls_2269;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.messenger._SafeCls_96;
   import com.sulake.habbo.notifications._SafeCls_180;
   
   public class FriendCategoriesDeps implements _SafeCls_1966
   {
      
      private var _friendList:HabboFriendList;
      
      public function FriendCategoriesDeps(param1:HabboFriendList)
      {
         super();
         this._friendList = param1;
      }
      
      public function get view() : _SafeCls_2269
      {
         return _friendList.tabs.findTab(1).tabView as _SafeCls_2269;
      }
      
      public function get messenger() : _SafeCls_96
      {
         return this._friendList.messenger;
      }
      
      public function get notifications() : _SafeCls_180
      {
         return this._friendList.notifications;
      }
      
      public function get avatarManager() : _SafeCls_581
      {
         return this._friendList.avatarManager;
      }
      
      public function get localizations() : _SafeCls_85
      {
         return this._friendList.localization;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_96 = "_-Nn"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1966 = "_-ZZ"
 * @identifier _SafeCls_2269 = "_-FW"
 */
