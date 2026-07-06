package com.sulake.habbo.friendlist.domain
{
   import com.sulake.habbo.friendlist.*;
   
   public class FriendListTabs
   {
      
      private var _SafeStr_5299:_SafeCls_2014;
      
      private var _SafeStr_5431:Array = [];
      
      private var _SafeStr_8498:FriendListTab;
      
      private var _SafeStr_6349:int = 200;
      
      private var _SafeStr_8975:int = 200;
      
      private var _windowWidth:int = 230;
      
      public function FriendListTabs(param1:_SafeCls_2014)
      {
         super();
         _SafeStr_5299 = param1;
         _SafeStr_5431.push(new FriendListTab(_SafeStr_5299.getFriendList(),1,new FriendsView(),"${friendlist.friends}","friends_footer","hdr_friends"));
         _SafeStr_5431.push(new FriendListTab(_SafeStr_5299.getFriendList(),2,new _SafeCls_3766(),"${friendlist.tab.friendrequests}","friend_requests_footer","hdr_friend_requests"));
         _SafeStr_5431.push(new FriendListTab(_SafeStr_5299.getFriendList(),3,new SearchView(),"${generic.search}","search_footer","hdr_search"));
         toggleSelected(null);
      }
      
      public function getTabs() : Array
      {
         return _SafeStr_5431;
      }
      
      public function findTab(param1:int) : FriendListTab
      {
         for each(var _loc2_ in _SafeStr_5431)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function clearSelections() : void
      {
         for each(var _loc1_ in _SafeStr_5431)
         {
            _loc1_.setSelected(false);
         }
      }
      
      public function findSelectedTab() : FriendListTab
      {
         for each(var _loc1_ in _SafeStr_5431)
         {
            if(_loc1_.selected)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      public function toggleSelected(param1:FriendListTab) : void
      {
         var _loc2_:FriendListTab = findSelectedTab();
         if(_loc2_ == null)
         {
            _SafeStr_6349 = _SafeStr_8975;
            setSelected(determineDisplayedTab(param1),true);
         }
         else if(_loc2_ == param1 || param1 == null)
         {
            _SafeStr_8975 = _SafeStr_6349;
            _SafeStr_6349 = 0;
            clearSelections();
         }
         else
         {
            setSelected(determineDisplayedTab(param1),true);
         }
      }
      
      private function setSelected(param1:FriendListTab, param2:Boolean) : void
      {
         var _loc3_:FriendListTab = findSelectedTab();
         clearSelections();
         param1.setSelected(param2);
         if(param2)
         {
            _SafeStr_8498 = param1;
         }
      }
      
      private function determineDisplayedTab(param1:FriendListTab) : FriendListTab
      {
         if(param1 != null)
         {
            return param1;
         }
         if(_SafeStr_8498 != null)
         {
            return _SafeStr_8498;
         }
         return _SafeStr_5431[0];
      }
      
      public function get tabContentHeight() : int
      {
         return _SafeStr_6349;
      }
      
      public function get windowWidth() : int
      {
         return _windowWidth;
      }
      
      public function get tabContentWidth() : int
      {
         return _windowWidth - 2;
      }
      
      public function set tabContentHeight(param1:int) : void
      {
         _SafeStr_6349 = param1;
      }
      
      public function set windowWidth(param1:int) : void
      {
         _windowWidth = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2014 = "_-D1x"
 * @identifier _SafeCls_3766 = "_-22U"
 * @identifier _SafeStr_5299 = "_-q18"
 * @identifier _SafeStr_5431 = "_-v4"
 * @identifier _SafeStr_6349 = "_-Jp"
 * @identifier _SafeStr_8498 = "_-24"
 * @identifier _SafeStr_8975 = "_-J1G"
 */
