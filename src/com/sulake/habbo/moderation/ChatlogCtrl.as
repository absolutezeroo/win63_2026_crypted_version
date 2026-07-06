package com.sulake.habbo.moderation
{
   import _SafePkg_1992._SafeCls_4385;
   import _SafePkg_1992._SafeCls_4395;
   import _SafePkg_2231._SafeCls_3400;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.utils.StringUtil;
   import flash.events.TimerEvent;
   import flash.text.TextFormat;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   
   public class ChatlogCtrl implements _SafeCls_47, ITrackedWindow, _SafeCls_2732
   {
      
      private static var CHAT_LINE_POOL_MAX_SIZE:int = 1000;
      
      private static const CHAT_REPORTED_USER_COLOUR:uint = 4293973667;
      
      private static const CHAT_REPORTEE_COLOUR:uint = 4288921072;
      
      private static var CHAT_LINE_POOL:Array = [];
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_4872:int;
      
      private var _msg:IMessageComposer;
      
      private var _main:ModerationManager;
      
      private var _frame:_SafeCls_1828;
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _rooms:Array;
      
      private var _embedded:Boolean;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_6023:_SafeCls_1828;
      
      private var _SafeStr_6897:_SafeCls_1828;
      
      private var _hilitedUserIds:Dictionary;
      
      private var _SafeStr_5526:Timer;
      
      private var _SafeStr_7995:_SafeCls_481;
      
      private var _SafeStr_7643:_SafeCls_3400;
      
      private var _contentLines:Array = [];
      
      private var _headers:Array = [];
      
      public function ChatlogCtrl(param1:IMessageComposer, param2:ModerationManager, param3:int, param4:int, param5:_SafeCls_3400 = null, param6:_SafeCls_1828 = null, param7:IItemListWindow = null, param8:Boolean = false)
      {
         super();
         _main = param2;
         _SafeStr_4778 = param3;
         _SafeStr_4872 = param4;
         _msg = param1;
         _SafeStr_7995 = new _SafeCls_481();
         _SafeStr_7643 = param5;
         _frame = param6;
         _SafeStr_4652 = param7;
         _embedded = param8;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc1_:_SafeCls_2110 = _SafeCls_2110(_main.getXmlWindow("evidence_frame"));
         _loc1_.visible = false;
         var _loc3_:IItemListWindow = IItemListWindow(_loc1_.findChildByName("evidence_list"));
         _SafeStr_6897 = _loc3_.getListItemAt(0) as _SafeCls_1828;
         _SafeStr_6023 = _loc3_.getListItemAt(1) as _SafeCls_1828;
         _loc3_.removeListItems();
         _SafeStr_5526 = new Timer(1000,1);
         _SafeStr_5526.addEventListener("timer",onResizeTimer);
         if(!_embedded)
         {
            _frame = _loc1_;
            _frame.procedure = onWindow;
            _frame.visible = true;
            _loc2_ = _frame.findChildByTag("close");
            _loc2_.procedure = onClose;
            _SafeStr_4652 = _loc3_;
         }
         else
         {
            _loc1_.dispose();
         }
         _main.connection.send(_msg);
         _main.messageHandler.addChatlogListener(this);
      }
      
      public function hide() : void
      {
         dispose();
      }
      
      public function onChatlog(param1:String, param2:int, param3:int, param4:Array, param5:Dictionary) : void
      {
         var _loc6_:* = null;
         if(param2 != _SafeStr_4778 || param3 != _SafeStr_4872 || _disposed)
         {
            return;
         }
         for each(_loc6_ in _contentLines)
         {
            recycleContentLine(_loc6_);
         }
         for each(_loc6_ in _headers)
         {
            _loc6_.dispose();
         }
         _contentLines = [];
         _headers = [];
         _main.messageHandler.removeChatlogListener(this);
         _rooms = param4;
         _hilitedUserIds = param5;
         populate();
         onResizeTimer(null);
         if(!_embedded)
         {
            _frame.caption = param1;
            _frame.visible = true;
         }
      }
      
      public function getType() : int
      {
         return _SafeStr_4778;
      }
      
      public function getId() : String
      {
         return "" + _SafeStr_4872;
      }
      
      public function setId(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function getFrame() : _SafeCls_2110
      {
         return _frame as _SafeCls_2110;
      }
      
      private function populate() : void
      {
         var _loc1_:* = null;
         _SafeStr_4652.autoArrangeItems = false;
         _SafeStr_4652.removeListItems();
         for each(_loc1_ in _rooms)
         {
            populateEvidence(_loc1_);
         }
         _SafeStr_4652.autoArrangeItems = true;
      }
      
      private function populateEvidence(param1:_SafeCls_4395) : void
      {
         var _loc10_:String = null;
         var _loc7_:int = 0;
         var _loc8_:_SafeCls_4385 = null;
         var _loc6_:_SafeCls_1828 = createHeaderLine();
         var _loc9_:_SafeCls_1728 = _loc6_.findChildByName("text");
         var _loc2_:_SafeCls_2013 = _SafeCls_2013(_loc6_.findChildByName("btnHeaderAction"));
         var _loc3_:_SafeCls_2013 = _SafeCls_2013(_loc6_.findChildByName("btnHeaderAction2"));
         if(_loc3_)
         {
            _loc3_.visible = false;
         }
         switch(param1.recordType - 1)
         {
            case 0:
               if(param1.roomId > 0)
               {
                  _loc2_.caption = "Room tool";
                  if(param1.roomName == null)
                  {
                     _loc9_.caption = "Room #" + param1.roomId;
                  }
                  else
                  {
                     _loc9_.caption = "Room: " + param1.roomName;
                  }
                  _loc3_.visible = true;
                  _loc3_.caption = "View room";
                  new OpenRoomInSpectatorMode(_main,_loc3_,param1.roomId);
                  if(_embedded)
                  {
                     new OpenRoomTool(null,_main,_loc2_,param1.roomId);
                     break;
                  }
                  new OpenRoomTool(_frame as _SafeCls_2110,_main,_loc2_,param1.roomId);
               }
               break;
            case 1:
               _loc9_.caption = "IM session";
               break;
            case 2:
               _loc9_.caption = "Forum thread";
               _loc3_.visible = true;
               _loc3_.caption = "Open thread";
               new OpenDiscussionThread(_main,_loc3_,param1.groupId,param1.threadId);
               _loc2_.caption = "Delete";
               new HideDiscussionThread(_main,this,_loc2_,param1.groupId,param1.threadId);
               break;
            case 3:
               _loc9_.caption = "Forum message";
               _loc3_.visible = true;
               _loc3_.caption = "Open Message";
               new OpenDiscussionMessage(_main,_loc3_,param1.groupId,param1.threadId,param1.context.messageIndex);
               _loc2_.caption = "Delete";
               new HideDiscussionMessage(_main,this,_loc2_,param1.groupId,param1.threadId,param1.messageId);
               break;
            case 4:
               _loc9_.caption = "Selfie report";
               _loc3_.visible = true;
               _loc3_.caption = "View selfie";
               new OpenExternalLink(_main,_loc3_,param1.context.url);
               _loc2_.visible = true;
               _loc2_.caption = "Room tool";
               if(_embedded)
               {
                  new OpenRoomTool(null,_main,_loc2_,param1.roomId);
                  break;
               }
               new OpenRoomTool(_frame as _SafeCls_2110,_main,_loc2_,param1.roomId);
               break;
            case 5:
               _loc9_.caption = "Photo report";
               _loc3_.visible = true;
               _loc3_.caption = "Moderate photo";
               _loc10_ = _main.getProperty("stories.admin.tool.base.url");
               if(StringUtil.isEmpty(_loc10_))
               {
                  _loc10_ = "https://theallseeingeye.sulake.com/habbo-stories-admin/#/photos/";
               }
               _loc10_ += param1.context.extraDataId;
               new OpenExternalLink(_main,_loc3_,_loc10_);
               _loc2_.visible = true;
               _loc2_.caption = "Room tool";
               if(_embedded)
               {
                  new OpenRoomTool(null,_main,_loc2_,param1.roomId);
                  break;
               }
               new OpenRoomTool(_frame as _SafeCls_2110,_main,_loc2_,param1.roomId);
         }
         addHeaderLineToList(_loc6_);
         var _loc4_:Boolean = true;
         var _loc5_:int = -1;
         _loc7_ = 0;
         while(_loc7_ < param1.chatlog.length)
         {
            _loc8_ = param1.chatlog[_loc7_];
            populateContentLine(_loc8_,_loc4_);
            _loc4_ = !_loc4_;
            if(_loc8_.hasHighlighting && _loc5_ == -1)
            {
               _loc5_ = _loc7_;
            }
            _loc7_++;
         }
         if(_loc5_ > -1)
         {
            _SafeStr_4652.autoArrangeItems = true;
            if(_SafeStr_4652.maxScrollV > 0)
            {
               _SafeStr_4652.scrollV = _SafeStr_4652.getListItemAt(_loc5_).y / _SafeStr_4652.maxScrollV;
            }
         }
      }
      
      private function addContentLineToList(param1:_SafeCls_1828) : void
      {
         _SafeStr_4652.addListItem(param1);
         _contentLines.push(param1);
      }
      
      private function addHeaderLineToList(param1:_SafeCls_1828) : void
      {
         _SafeStr_4652.addListItem(param1);
         _headers.push(param1);
      }
      
      private function createContentLine() : _SafeCls_1828
      {
         if(CHAT_LINE_POOL.length > 0)
         {
            return CHAT_LINE_POOL.pop() as _SafeCls_1828;
         }
         return _SafeCls_1828(_SafeStr_6023.clone());
      }
      
      private function recycleContentLine(param1:_SafeCls_1828) : void
      {
         var _loc2_:ITextWindow = null;
         if(CHAT_LINE_POOL.length < CHAT_LINE_POOL_MAX_SIZE)
         {
            _loc2_ = ITextWindow(param1.findChildByName("chatter_txt"));
            _loc2_.removeEventListener("WME_CLICK",onUserClick);
            param1.width = _SafeStr_6023.width;
            param1.height = _SafeStr_6023.height - 10;
            CHAT_LINE_POOL.push(param1);
         }
         else
         {
            param1.dispose();
         }
      }
      
      private function createHeaderLine() : _SafeCls_1828
      {
         return _SafeStr_6897.clone() as _SafeCls_1828;
      }
      
      private function populateContentLine(param1:_SafeCls_4385, param2:Boolean) : void
      {
         var _loc5_:TextFormat = null;
         var _loc7_:_SafeCls_1828 = createContentLine();
         var _loc8_:_SafeCls_1728 = _loc7_.findChildByName("time_txt");
         var _loc4_:ITextWindow = ITextWindow(_loc7_.findChildByName("chatter_txt"));
         var _loc6_:ITextWindow = _loc7_.findChildByName("msg_txt") as ITextWindow;
         _loc8_.caption = param1.timeStamp;
         var _loc9_:* = _hilitedUserIds[param1.chatterId];
         if(_loc9_ != null)
         {
            _loc7_.color = _loc9_ as int == 0 ? 4293973667 : 4288921072;
         }
         else
         {
            _loc7_.color = param2 ? 4291030266 : 4294967295;
         }
         if(param1.hasHighlighting)
         {
            _loc5_ = _loc6_.getTextFormat();
            _loc5_.bold = true;
            _loc6_.setTextFormat(_loc5_);
            _loc6_.bold = true;
         }
         if(param1.chatterId > 0)
         {
            _loc4_.text = param1.chatterName;
            _loc4_.underline = true;
            _loc4_.addEventListener("WME_CLICK",onUserClick);
            if(!_SafeStr_7995.getValue(param1.chatterName))
            {
               _SafeStr_7995.add(param1.chatterName,param1.chatterId);
            }
         }
         else if(param1.chatterId == 0)
         {
            _loc4_.text = "Bot / pet";
            _loc4_.underline = false;
         }
         else
         {
            _loc4_.text = "-";
            _loc4_.underline = false;
         }
         _loc4_.color = _loc7_.color;
         _loc8_.color = _loc7_.color;
         _loc6_.color = _loc7_.color;
         _loc6_.text = param1.msg;
         var _loc3_:int = Math.max(_loc8_.height,_loc6_.textHeight + 5);
         _loc6_.height = _loc3_;
         if(_loc6_.getTextFormat())
         {
            _loc6_.getTextFormat().align = "left";
            _loc6_.getTextFormat().rightMargin = _loc6_.getTextFormat().rightMargin + 10;
         }
         _loc4_.height = _loc3_;
         _loc8_.height = _loc3_;
         _loc7_.height = _loc3_;
         addContentLineToList(_loc7_);
      }
      
      private function onUserClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:String = param1.target.caption;
         var _loc3_:int = _SafeStr_7995.getValue(_loc2_);
         _main.windowTracker.show(new UserInfoFrameCtrl(_main,_loc3_,_SafeStr_7643),_frame as _SafeCls_2110,false,false,true);
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      private function onWindow(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WE_RESIZED" || param2 != _frame)
         {
            return;
         }
         _SafeStr_5526.reset();
         _SafeStr_5526.start();
      }
      
      private function onResizeTimer(param1:TimerEvent) : void
      {
         refreshListDims();
         var _loc2_:Boolean = refreshScrollBarVisibility();
      }
      
      private function refreshListDims() : void
      {
         var _loc4_:_SafeCls_1828 = null;
         var _loc2_:ITextWindow = null;
         var _loc3_:int = 0;
         _SafeStr_4652.autoArrangeItems = false;
         var _loc1_:int = _SafeStr_4652.numListItems;
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            _loc4_ = _SafeCls_1828(_SafeStr_4652.getListItemAt(_loc3_));
            if(_loc4_.name == "chatline")
            {
               _loc2_ = ITextWindow(_loc4_.findChildByName("msg_txt"));
               _loc2_.width = _loc4_.width - _loc2_.x;
               _loc2_.height = _loc2_.textHeight + 5;
               _loc4_.height = _loc2_.height;
            }
            _loc3_++;
         }
         _SafeStr_4652.autoArrangeItems = true;
      }
      
      private function refreshScrollBarVisibility() : Boolean
      {
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_4652.parent);
         var _loc4_:_SafeCls_1728 = _loc2_.getChildByName("scroller") as _SafeCls_1728;
         var _loc3_:Boolean = _SafeStr_4652.scrollableRegion.height > _SafeStr_4652.height;
         if(_loc4_.visible)
         {
            if(_loc3_)
            {
               return false;
            }
            _loc4_.visible = false;
            _SafeStr_4652.width += 22;
            return true;
         }
         if(_loc3_)
         {
            _loc4_.visible = true;
            _SafeStr_4652.width -= 22;
            return true;
         }
         return false;
      }
      
      public function dispose() : void
      {
         var _loc1_:* = null;
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _main = null;
         _msg = null;
         _SafeStr_7643 = null;
         if(_SafeStr_4652 != null)
         {
            _SafeStr_4652.removeListItems();
            _SafeStr_4652.dispose();
            _SafeStr_4652 = null;
         }
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         _rooms = null;
         _hilitedUserIds = null;
         if(_SafeStr_5526 != null)
         {
            _SafeStr_5526.stop();
            _SafeStr_5526.removeEventListener("timer",onResizeTimer);
            _SafeStr_5526 = null;
         }
         if(!_embedded)
         {
            for each(_loc1_ in _contentLines)
            {
               recycleContentLine(_loc1_);
            }
            for each(_loc1_ in _headers)
            {
               _loc1_.dispose();
            }
         }
         _contentLines = [];
         _headers = [];
         if(_SafeStr_6023 != null)
         {
            _SafeStr_6023.dispose();
            _SafeStr_6023 = null;
         }
         if(_SafeStr_6897 != null)
         {
            _SafeStr_6897.dispose();
            _SafeStr_6897 = null;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2732 = "_-L16"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafeCls_4385 = "_-BZ"
 * @identifier _SafeCls_4395 = "_-H5"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5526 = "_-P2N"
 * @identifier _SafeStr_6023 = "_-O3"
 * @identifier _SafeStr_6897 = "_-n1A"
 * @identifier _SafeStr_7643 = "_-Y15"
 * @identifier _SafeStr_7995 = "_-o1E"
 */
