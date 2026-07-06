package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_3561;
   import _SafePkg_2470._SafeCls_3304;
   import _SafePkg_2470._SafeCls_3284;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.ITextWindow;
   
   public class MessageListView implements _SafeCls_47
   {
      
      private static const ITEM_POOL_MAX_SIZE:int = 20;
      
      private static const AVATAR_LOAD_INTERVAL_MS:int = 100;
      
      private static const _SafeStr_11328:int = 2;
      
      public static const UNREAD_MESSAGE_STATUS:int = -1;
      
      public static const _SafeStr_10475:int = 20;
      
      public static const QUOTE_BG_COLOR:uint = 4291611852;
      
      private static var ITEM_POOL:Vector.<MessageListItemView> = new Vector.<MessageListItemView>();
      
      public static const LINE_PATTERN:RegExp = /\\?(?:(?:\*([^*]+)\*)|(?:_([^_]+)_)|(?:@\S+))/;
      
      public static const _SafeStr_8609:RegExp = /^>(?: ?|$)/;
      
      private var _SafeStr_4593:GroupForumController;
      
      private var _SafeStr_4684:GroupForumView;
      
      private var _SafeStr_4652:IScrollableListWindow;
      
      private var _SafeStr_6621:_SafeCls_1828;
      
      private var _SafeStr_4805:Vector.<MessageListItemView>;
      
      private var _SafeStr_4633:_SafeCls_3304;
      
      private var _SafeStr_5759:_SafeCls_3284;
      
      private var _SafeStr_6135:MessagesListData;
      
      private var _SafeStr_8077:Boolean = true;
      
      private var _disposed:Boolean;
      
      public function MessageListView(param1:GroupForumView, param2:IScrollableListWindow, param3:_SafeCls_3304, param4:_SafeCls_3284, param5:MessagesListData)
      {
         super();
         _SafeStr_4684 = param1;
         _SafeStr_4593 = _SafeStr_4684.controller;
         _SafeStr_4652 = param2;
         _SafeStr_6621 = _SafeStr_4593.windowManager.buildFromXML(XML(new HabboFriendBarCom.groupforum_message_list_item_xml())) as _SafeCls_1828;
         _SafeStr_4805 = new Vector.<MessageListItemView>();
         _SafeStr_4633 = param3;
         _SafeStr_5759 = param4;
         _SafeStr_6135 = param5;
      }
      
      private static function getMessageColor(param1:int) : Array
      {
         switch(param1)
         {
            case 10:
               return [4293519840,4292335567];
            case 20:
               return [4294952634,4294959058];
            case -1:
               return [4294964441,4291227641];
            case 0:
            case 1:
            default:
               return [4294967295,4291227641];
         }
      }
      
      internal static function getModerationMessage(param1:GroupForumController, param2:_SafeCls_3561) : String
      {
         switch(param2.state - 10)
         {
            case 0:
               return param1.localizationManager.getLocalizationWithParams("groupforum.view.message_hidden_by_admin","","admin_name",param2.adminName);
            case 10:
               return param1.localizationManager.getLocalizationWithParams("groupforum.view.message_hidden_by_staff","","admin_name",param2.adminName);
            default:
               return null;
         }
      }
      
      internal static function getMessageColorForState(param1:int) : Array
      {
         return getMessageColor(param1);
      }
      
      public function update() : void
      {
         var _loc4_:Boolean = false;
         var _loc1_:MessageListItemView = null;
         clear();
         _SafeStr_4652.invalidate();
         var _loc3_:int = _SafeStr_4593.getThreadLastReadMessageIndex(_SafeStr_6135.threadId);
         _SafeStr_8077 = true;
         _SafeStr_4652.autoArrangeItems = false;
         for each(var _loc2_ in _SafeStr_6135.messages)
         {
            _loc4_ = _loc2_.messageIndex > _loc3_;
            _loc1_ = claimView();
            _loc1_.initialize(_SafeStr_4633,_SafeStr_5759,_loc2_,_loc4_);
            _SafeStr_4805.push(_loc1_);
            _SafeStr_4652.addListItem(_loc1_.window);
         }
         _SafeStr_8077 = false;
         updateItemSizes();
      }
      
      public function updateItemSizes() : void
      {
         if(_SafeStr_8077)
         {
            return;
         }
         var _loc1_:Number = Number(_SafeStr_4652.scrollableWindow.width);
         updateItemSizesInternal();
         if(_SafeStr_4652.scrollableWindow.width != _loc1_)
         {
            updateItemSizesInternal();
         }
      }
      
      private function updateItemSizesInternal() : void
      {
         var _loc5_:int = 0;
         var _loc1_:_SafeCls_1828 = null;
         var _loc3_:_SafeCls_1828 = null;
         var _loc4_:_SafeCls_1828 = null;
         var _loc7_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:ITextWindow = null;
         _SafeStr_4652.autoArrangeItems = false;
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_4652.numListItems)
         {
            _loc1_ = _SafeStr_4805[_loc5_].window;
            _loc3_ = _loc1_.findChildByName("texts_container") as _SafeCls_1828;
            _loc4_ = _SafeCls_1828(_loc1_.findChildByName("message_text_container"));
            _loc1_.width = _SafeStr_4652.scrollableWindow.width - 2;
            _loc7_ = 2;
            _loc6_ = 0;
            while(_loc6_ < _loc4_.numChildren)
            {
               _loc2_ = ITextWindow(_loc4_.getChildAt(_loc6_));
               _loc2_.y = _loc7_;
               _loc7_ = int(_loc2_.bottom);
               _loc6_++;
            }
            _loc4_.height = _loc7_;
            _loc1_.height = _loc3_.height + _loc4_.bottom;
            _loc5_++;
         }
         _SafeStr_4652.autoArrangeItems = true;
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
      
      public function updateElement(param1:_SafeCls_3561) : void
      {
         for each(var _loc2_ in _SafeStr_4805)
         {
            if(_loc2_.messageId == param1.messageId)
            {
               _loc2_.initialize(_SafeStr_4633,_SafeStr_5759,param1);
               updateItemSizes();
               return;
            }
         }
      }
      
      public function scrollToSpecificElement(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:_SafeCls_1828 = null;
         if(!param2)
         {
            for each(var _loc4_ in _SafeStr_4805)
            {
               if(_loc4_.messageId == param1)
               {
                  _loc3_ = _loc4_.window;
                  break;
               }
            }
         }
         else if(param1 > 0 && param1 <= _SafeStr_4805.length)
         {
            _loc3_ = _SafeStr_4805[param1 - 1].window;
         }
         if(_loc3_ != null)
         {
            _SafeStr_4652.scrollV = _loc3_.bottom / _SafeStr_4652.maxScrollV;
         }
      }
      
      private function claimView() : MessageListItemView
      {
         var _loc1_:MessageListItemView = null;
         if(ITEM_POOL.length > 0)
         {
            _loc1_ = ITEM_POOL.pop();
         }
         else
         {
            _loc1_ = new MessageListItemView(_SafeStr_6621,_SafeStr_4684);
         }
         _loc1_.bind(_SafeStr_4684);
         return _loc1_;
      }
      
      private function recycleView(param1:MessageListItemView) : void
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
         _SafeStr_4805 = null;
         _SafeStr_6135 = null;
         _SafeStr_5759 = null;
         _SafeStr_4633 = null;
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
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafeCls_3304 = "_-X2Y"
 * @identifier _SafeCls_3561 = "_-01E"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4633 = "_-Gu"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_4805 = "_-J2A"
 * @identifier _SafeStr_5759 = "_-b1Y"
 * @identifier _SafeStr_6135 = "_-eA"
 * @identifier _SafeStr_6621 = "_-D26"
 * @identifier _SafeStr_8077 = "_-d1A"
 * @identifier _SafeStr_8609 = "_-wx"
 * @identifier _SafeStr_10475 = "_-Gp"
 * @identifier _SafeStr_11328 = "_-c11"
 */
