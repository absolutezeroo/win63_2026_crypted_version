package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_3561;
   import _SafePkg_2470._SafeCls_3304;
   import _SafePkg_2470._SafeCls_3284;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class MessageListItemView implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4684:GroupForumView;
      
      private var _SafeStr_4593:GroupForumController;
      
      private var _window:_SafeCls_1828;
      
      private var _headerLineContainer:_SafeCls_1828;
      
      private var _SafeStr_6343:ITextWindow;
      
      private var _SafeStr_7382:ITextWindow;
      
      private var _SafeStr_4869:_SafeCls_1828;
      
      private var _messageArea:_SafeCls_1828;
      
      private var _SafeStr_5585:_SafeCls_1828;
      
      private var _avatarWidget:_SafeCls_2592;
      
      private var _author:ITextWindow;
      
      private var _SafeStr_6968:ITextWindow;
      
      private var _SafeStr_5113:IRegionWindow;
      
      private var _SafeStr_6495:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_5384:IRegionWindow;
      
      private var _SafeStr_5377:IRegionWindow;
      
      private var _SafeStr_4803:ITextWindow;
      
      private var _SafeStr_6241:Vector.<ITextWindow>;
      
      private var _SafeStr_6913:Vector.<ITextWindow>;
      
      private var _SafeStr_4633:_SafeCls_3304;
      
      private var _SafeStr_5759:_SafeCls_3284;
      
      private var _SafeStr_4748:_SafeCls_3561;
      
      private var _SafeStr_6551:String;
      
      private var _SafeStr_8137:Boolean;
      
      public function MessageListItemView(param1:_SafeCls_1828, param2:GroupForumView)
      {
         super();
         bind(param2);
         _window = param1.clone() as _SafeCls_1828;
         _headerLineContainer = _window.findChildByName("texts_container") as _SafeCls_1828;
         _SafeStr_6343 = _headerLineContainer.findChildByName("date") as ITextWindow;
         _SafeStr_7382 = _headerLineContainer.findChildByName("reply_num") as ITextWindow;
         _SafeStr_4869 = _window.findChildByName("msg_container") as _SafeCls_1828;
         _messageArea = _window.findChildByName("message_text_container") as _SafeCls_1828;
         _SafeStr_5585 = _window.findChildByName("avatar_image") as _SafeCls_1828;
         _avatarWidget = _SafeCls_2270(_SafeStr_5585.findChildByName("avatar_widget")).widget as _SafeCls_2592;
         _author = _SafeStr_5585.findChildByName("author") as ITextWindow;
         _SafeStr_6968 = _SafeStr_5585.findChildByName("author_post_count") as ITextWindow;
         _SafeStr_5113 = _window.findChildByName("delete_message") as IRegionWindow;
         _SafeStr_6495 = _SafeStr_5113.getChildByName("icon") as IStaticBitmapWrapperWindow;
         _SafeStr_5384 = _window.findChildByName("report_message") as IRegionWindow;
         _SafeStr_5377 = _window.findChildByName("reply_message") as IRegionWindow;
         _SafeStr_4803 = _messageArea.findChildByName("message_text") as ITextWindow;
         _messageArea.removeChild(_SafeStr_4803);
         _SafeStr_6241 = new Vector.<ITextWindow>();
         _SafeStr_6913 = new Vector.<ITextWindow>();
         _SafeStr_5585.addEventListener("WME_CLICK",onSelectAuthor);
         _SafeStr_5113.addEventListener("WME_CLICK",onDeleteOrUndelete);
         _SafeStr_5384.addEventListener("WME_CLICK",onReport);
         _SafeStr_5377.addEventListener("WME_CLICK",onReply);
      }
      
      public function bind(param1:GroupForumView) : void
      {
         _SafeStr_4684 = param1;
         _SafeStr_4593 = _SafeStr_4684.controller;
      }
      
      public function initialize(param1:_SafeCls_3304, param2:_SafeCls_3284, param3:_SafeCls_3561, param4:Boolean = false) : void
      {
         _SafeStr_4633 = param1;
         _SafeStr_5759 = param2;
         _SafeStr_4748 = param3;
         _window.name = "message_" + param3.messageId;
         _headerLineContainer.id = param3.messageId;
         _SafeStr_6343.caption = _SafeStr_4684.getAsDaysHoursMinutes(param3.creationTimeAsSecondsAgo);
         _SafeStr_7382.caption = "#" + (param3.messageIndex + 1);
         var _loc5_:int = param4 ? -1 : param3.state;
         updateMessageText(_loc5_);
         var _loc6_:Array = MessageListView.getMessageColorForState(_loc5_);
         _SafeStr_4869.color = _loc6_[0];
         _SafeStr_5585.color = _loc6_[1];
         _SafeStr_5585.id = param3.authorId;
         updateAvatar();
         _author.caption = param3.authorName;
         _SafeStr_6968.caption = param3.authorPostCount + " " + _SafeStr_4593.localizationManager.getLocalization("messageboard.messages","posts");
         handleButtonVisibility(_loc5_);
      }
      
      private function updateMessageText(param1:int) : void
      {
         recycleTextBlocks();
         if(param1 == 20 && !_SafeStr_4633.isStaff)
         {
            addPlainTextBlock(MessageListView.getModerationMessage(_SafeStr_4593,_SafeStr_4748));
         }
         else if(param1 > 1 && !_SafeStr_4633.canModerate)
         {
            addPlainTextBlock(MessageListView.getModerationMessage(_SafeStr_4593,_SafeStr_4748));
         }
         else
         {
            initMessageText(_SafeStr_4748.messageText);
         }
      }
      
      private function handleButtonVisibility(param1:int) : void
      {
         var _loc3_:Boolean = _SafeStr_4633.canModerate;
         var _loc2_:Boolean = _SafeStr_4633.isStaff;
         _SafeStr_5113.visible = true;
         _SafeStr_5113.enable();
         _SafeStr_6495.assetUri = "forum_forum_hide";
         if(_loc3_)
         {
            switch(param1 - 10)
            {
               case 0:
                  _SafeStr_6495.assetUri = "forum_forum_unhide";
                  break;
               case 10:
                  if(_loc2_)
                  {
                     _SafeStr_6495.assetUri = "forum_forum_unhide";
                     break;
                  }
                  _SafeStr_5113.visible = false;
                  _SafeStr_5113.disable();
            }
         }
         else
         {
            _SafeStr_5113.visible = false;
            _SafeStr_5113.disable();
         }
         _SafeStr_5384.visible = _SafeStr_4633.canReport;
         if(_SafeStr_5384.visible)
         {
            _SafeStr_5384.enable();
         }
         else
         {
            _SafeStr_5384.disable();
         }
         _SafeStr_5377.visible = _SafeStr_4633.canPostMessage;
         if(_SafeStr_5377.visible)
         {
            _SafeStr_5377.enable();
         }
         else
         {
            _SafeStr_5377.disable();
         }
      }
      
      private function addPlainTextBlock(param1:String) : void
      {
         var _loc2_:ITextWindow = claimTextBlock();
         _loc2_.text = param1 == null ? "" : param1;
      }
      
      private function updateAvatar() : void
      {
         _SafeStr_6551 = _SafeStr_4748.authorFigure;
         _avatarWidget.figure = _SafeStr_6551;
      }
      
      private function initMessageText(param1:String) : void
      {
         var _loc6_:int = 0;
         var _loc3_:* = undefined;
         var _loc7_:Array = param1.split("\r");
         var _loc2_:StringBuffer = new StringBuffer();
         var _loc5_:int = 0;
         for each(var _loc4_ in _loc7_)
         {
            _loc6_ = 0;
            _loc3_ = MessageListView._SafeStr_8609.exec(_loc4_);
            if(_loc3_ != null)
            {
               _loc6_ = 1;
               _loc4_ = _loc4_.substr(_loc3_[0].length);
            }
            if(_loc6_ != _loc5_)
            {
               addTextBlock(_loc2_,_loc5_);
               _loc5_ = _loc6_;
            }
            else if(_loc2_.length > 0)
            {
               _loc2_.add("\r");
            }
            parseMessageChunk(_loc2_,_loc4_);
         }
         addTextBlock(_loc2_,_loc5_);
      }
      
      private function parseMessageChunk(param1:StringBuffer, param2:String) : void
      {
         var _loc3_:* = undefined;
         var _loc5_:Number = NaN;
         var _loc4_:String = null;
         while(true)
         {
            _loc3_ = MessageListView.LINE_PATTERN.exec(param2);
            if(!_loc3_)
            {
               break;
            }
            if(_loc3_.index > 0)
            {
               param1.addEscaped(param2.substr(0,_loc3_.index));
            }
            _loc5_ = Number(_loc3_[0].length);
            switch(param2.charAt(_loc3_.index))
            {
               case "*":
                  param1.add(" <b>");
                  parseMessageChunk(param1,param2.substr(_loc3_.index + 1,_loc5_ - 2));
                  param1.add("</b> ");
                  break;
               case "_":
                  param1.add(" <i>");
                  parseMessageChunk(param1,param2.substr(_loc3_.index + 1,_loc5_ - 2));
                  param1.add("</i> ");
                  break;
               case "@":
                  if(_loc3_.index == 0 || _loc3_.index > 0 && param2.substr(_loc3_.index - 1,1) == " ")
                  {
                     _loc4_ = param2.substr(_loc3_.index + 1,_loc5_ - 1);
                     param1.add("<u>").addEscaped(_loc4_).add("</u>");
                     break;
                  }
                  param1.add("@");
                  param2 = param2.substr(_loc3_.index + 1);
                  continue;
               default:
                  param1.add(param2.charAt(_loc3_.index + 1));
                  param2 = param2.substr(_loc3_.index + 2);
                  continue;
            }
            param2 = param2.substr(_loc3_.index + _loc5_);
         }
         param1.addEscaped(param2);
      }
      
      private function addTextBlock(param1:StringBuffer, param2:int) : void
      {
         var _loc4_:String = param1.toString();
         var _loc3_:ITextWindow = claimTextBlock();
         _loc3_.htmlText = _loc4_;
         if(param2 > 0)
         {
            _loc3_.x = _SafeStr_4803.x + param2 * 20;
            _loc3_.width = _SafeStr_4803.width - (param2 + 1) * 20;
            _loc3_.color = 4291611852;
            _loc3_.background = true;
         }
         param1.reset();
      }
      
      private function claimTextBlock() : ITextWindow
      {
         var _loc1_:ITextWindow = _SafeStr_6241.length > 0 ? _SafeStr_6241.pop() : ITextWindow(_SafeStr_4803.clone());
         _loc1_.x = _SafeStr_4803.x;
         _loc1_.y = _SafeStr_4803.y;
         _loc1_.width = _SafeStr_4803.width;
         _loc1_.height = _SafeStr_4803.height;
         _loc1_.color = _SafeStr_4803.color;
         _loc1_.background = _SafeStr_4803.background;
         _loc1_.text = "";
         _messageArea.addChild(_loc1_);
         _SafeStr_6913.push(_loc1_);
         return _loc1_;
      }
      
      private function recycleTextBlocks() : void
      {
         for each(var _loc1_ in _SafeStr_6913)
         {
            if(_loc1_.parent != null)
            {
               _SafeCls_1828(_loc1_.parent).removeChild(_loc1_);
            }
            _loc1_.x = _SafeStr_4803.x;
            _loc1_.y = _SafeStr_4803.y;
            _loc1_.width = _SafeStr_4803.width;
            _loc1_.height = _SafeStr_4803.height;
            _loc1_.color = _SafeStr_4803.color;
            _loc1_.background = _SafeStr_4803.background;
            _loc1_.text = "";
            _SafeStr_6241.push(_loc1_);
         }
         _SafeStr_6913.length = 0;
      }
      
      private function onReport(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4748 != null)
         {
            _SafeStr_4593.reportMessage(_SafeStr_4633,_SafeStr_5759.threadId,_SafeStr_4748.messageId);
         }
      }
      
      private function onDeleteOrUndelete(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4748 == null)
         {
            return;
         }
         if(_SafeStr_4748.state == 10 || _SafeStr_4748.state == 20 && _SafeStr_4633.isStaff)
         {
            _SafeStr_4593.unDeleteMessage(_SafeStr_4633,_SafeStr_5759.threadId,_SafeStr_4748.messageId);
         }
         else
         {
            _SafeStr_4593.deleteMessage(_SafeStr_4633,_SafeStr_5759.threadId,_SafeStr_4748.messageId);
         }
      }
      
      private function onSelectAuthor(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4748 != null)
         {
            _SafeStr_4593.getUserInfo(_SafeStr_4748.authorId);
         }
      }
      
      private function onReply(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4748 != null)
         {
            _SafeStr_4684.openComposeMessageView(_SafeStr_5759,_SafeStr_4748);
         }
      }
      
      public function recycle() : void
      {
         recycleTextBlocks();
         _SafeStr_4633 = null;
         _SafeStr_5759 = null;
         _SafeStr_4748 = null;
         _SafeStr_6551 = null;
         _SafeStr_8137 = false;
         _window.name = "";
         _headerLineContainer.id = 0;
         _SafeStr_6343.caption = "";
         _SafeStr_7382.caption = "";
         _author.caption = "";
         _SafeStr_6968.caption = "";
         _SafeStr_5113.visible = true;
         _SafeStr_5113.enable();
         _SafeStr_5384.visible = true;
         _SafeStr_5384.enable();
         _SafeStr_5377.visible = true;
         _SafeStr_5377.enable();
      }
      
      public function get messageId() : int
      {
         return _SafeStr_4748?.messageId;
      }
      
      public function get hasPendingAvatarLoad() : Boolean
      {
         return _SafeStr_8137;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         recycleTextBlocks();
         for each(var _loc1_ in _SafeStr_6241)
         {
            _loc1_.dispose();
         }
         _SafeStr_6241 = null;
         _SafeStr_4803.dispose();
         _SafeStr_4803 = null;
         _SafeStr_5585.removeEventListener("WME_CLICK",onSelectAuthor);
         _SafeStr_5113.removeEventListener("WME_CLICK",onDeleteOrUndelete);
         _SafeStr_5384.removeEventListener("WME_CLICK",onReport);
         _SafeStr_5377.removeEventListener("WME_CLICK",onReply);
         _window.dispose();
         _window = null;
         _SafeStr_6913 = null;
         _SafeStr_5377 = null;
         _SafeStr_5384 = null;
         _SafeStr_6495 = null;
         _SafeStr_5113 = null;
         _SafeStr_6968 = null;
         _author = null;
         _avatarWidget = null;
         _SafeStr_5585 = null;
         _messageArea = null;
         _SafeStr_4869 = null;
         _SafeStr_7382 = null;
         _SafeStr_6343 = null;
         _headerLineContainer = null;
         _SafeStr_4748 = null;
         _SafeStr_5759 = null;
         _SafeStr_4633 = null;
         _SafeStr_6551 = null;
         _SafeStr_8137 = false;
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
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafeCls_3304 = "_-X2Y"
 * @identifier _SafeCls_3561 = "_-01E"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4633 = "_-Gu"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_4748 = "_-B1C"
 * @identifier _SafeStr_4803 = "_-QK"
 * @identifier _SafeStr_4869 = "_-w1r"
 * @identifier _SafeStr_5113 = "_-62X"
 * @identifier _SafeStr_5377 = "_-xn"
 * @identifier _SafeStr_5384 = "_-7R"
 * @identifier _SafeStr_5585 = "_-02o"
 * @identifier _SafeStr_5759 = "_-b1Y"
 * @identifier _SafeStr_6241 = "_-91k"
 * @identifier _SafeStr_6343 = "_-g1S"
 * @identifier _SafeStr_6495 = "_-627"
 * @identifier _SafeStr_6551 = "_-728"
 * @identifier _SafeStr_6913 = "_-518"
 * @identifier _SafeStr_6968 = "_-O2x"
 * @identifier _SafeStr_7382 = "_-F2e"
 * @identifier _SafeStr_8137 = "_-LM"
 * @identifier _SafeStr_8609 = "_-wx"
 */
