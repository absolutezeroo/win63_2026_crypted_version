package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_3303;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IScrollableListWindow;
   
   public class ForumsListView implements _SafeCls_47
   {
      
      private static const ITEM_POOL_MAX_SIZE:int = 20;
      
      private static var ITEM_POOL:Vector.<ForumListItemView> = new Vector.<ForumListItemView>();
      
      private var _SafeStr_4593:GroupForumController;
      
      private var _SafeStr_4684:GroupForumView;
      
      private var _SafeStr_4652:IScrollableListWindow;
      
      private var _SafeStr_6621:_SafeCls_1828;
      
      private var _SafeStr_4805:Vector.<ForumListItemView>;
      
      private var _forums:Array;
      
      private var _disposed:Boolean;
      
      public function ForumsListView(param1:GroupForumView, param2:IScrollableListWindow, param3:Array)
      {
         super();
         _SafeStr_4684 = param1;
         _SafeStr_4593 = _SafeStr_4684.controller;
         _SafeStr_4652 = param2;
         _SafeStr_6621 = _SafeStr_4593.windowManager.buildFromXML(XML(new HabboFriendBarCom.groupforum_forum_list_item_xml())) as _SafeCls_1828;
         _SafeStr_4805 = new Vector.<ForumListItemView>();
         _forums = param3;
      }
      
      public function update() : void
      {
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_3303 = null;
         var _loc2_:ForumListItemView = null;
         clear();
         _SafeStr_4652.invalidate();
         _loc3_ = 0;
         while(_loc3_ < _forums.length)
         {
            _loc1_ = _forums[_loc3_];
            _loc2_ = claimView();
            _loc2_.initialize(_loc1_,_loc3_);
            _SafeStr_4805.push(_loc2_);
            _SafeStr_4652.addListItem(_loc2_.window);
            _loc3_++;
         }
         updateItemWidths();
      }
      
      private function clear() : void
      {
         if(_SafeStr_4652 != null && _SafeStr_4652.numListItems > 0)
         {
            _SafeStr_4652.removeListItems();
         }
         for each(var _loc1_ in _SafeStr_4805)
         {
            recycleView(_loc1_);
         }
         _SafeStr_4805.length = 0;
      }
      
      public function updateItemWidths() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_4652.numListItems)
         {
            _SafeStr_4652.getListItemAt(_loc1_).width = _SafeStr_4652.scrollableWindow.width - 2;
            _loc1_++;
         }
      }
      
      private function claimView() : ForumListItemView
      {
         var _loc1_:ForumListItemView = null;
         if(ITEM_POOL.length > 0)
         {
            _loc1_ = ITEM_POOL.pop();
         }
         else
         {
            _loc1_ = new ForumListItemView(_SafeStr_6621,_SafeStr_4684);
         }
         _loc1_.bind(_SafeStr_4684);
         return _loc1_;
      }
      
      private function recycleView(param1:ForumListItemView) : void
      {
         if(ITEM_POOL.length < 20)
         {
            param1.recycle();
            ITEM_POOL.push(param1);
         }
         else
         {
            param1.dispose();
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         clear();
         if(_SafeStr_6621 != null)
         {
            _SafeStr_6621.dispose();
            _SafeStr_6621 = null;
         }
         _forums = null;
         _SafeStr_4805 = null;
         _SafeStr_4652 = null;
         _SafeStr_4593 = null;
         _SafeStr_4684 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_3303 = "_-Q2d"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_4805 = "_-J2A"
 * @identifier _SafeStr_6621 = "_-D26"
 */
