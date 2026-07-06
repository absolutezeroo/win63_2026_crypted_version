package com.sulake.habbo.moderation
{
   import _SafePkg_2384._SafeCls_2501;
   import _SafePkg_2384._SafeCls_3239;
   import _SafePkg_2384._SafeCls_2601;
   import _SafePkg_2384._SafeCls_2915;
   import _SafePkg_1992._SafeCls_4106;
   import _SafePkg_1992._SafeCls_1852;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   
   public class RoomToolCtrl implements _SafeCls_47, ITrackedWindow
   {
      
      private var _main:ModerationManager;
      
      private var _flatId:int;
      
      private var _SafeStr_4556:_SafeCls_4106;
      
      private var _frame:_SafeCls_2110;
      
      private var _SafeStr_4652:IItemListWindow;
      
      private var _disposed:Boolean;
      
      private var _msgSelect:_SafeCls_2308;
      
      private var _SafeStr_5389:ITextFieldWindow;
      
      private var _includeInfo:Boolean = true;
      
      private var _SafeStr_6237:_SafeCls_1857;
      
      private var _SafeStr_7413:_SafeCls_1857;
      
      private var _SafeStr_7200:_SafeCls_1857;
      
      private var _SafeStr_8689:_SafeCls_1828;
      
      public function RoomToolCtrl(param1:ModerationManager, param2:int)
      {
         super();
         _main = param1;
         _flatId = param2;
      }
      
      public static function getLowestPoint(param1:_SafeCls_1828) : int
      {
         var _loc2_:int = 0;
         var _loc4_:_SafeCls_1728 = null;
         var _loc3_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.numChildren)
         {
            _loc4_ = param1.getChildAt(_loc2_);
            if(_loc4_.visible)
            {
               _loc3_ = Math.max(_loc3_,_loc4_.y + _loc4_.height);
            }
            _loc2_++;
         }
         return _loc3_;
      }
      
      public static function moveChildrenToColumn(param1:_SafeCls_1828, param2:int, param3:int) : void
      {
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_1728 = null;
         _loc4_ = 0;
         while(_loc4_ < param1.numChildren)
         {
            _loc5_ = param1.getChildAt(_loc4_);
            if(_loc5_ != null && _loc5_.visible && _loc5_.height > 0)
            {
               _loc5_.y = param2;
               param2 += _loc5_.height + param3;
            }
            _loc4_++;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function show() : void
      {
         _frame = _SafeCls_2110(_main.getXmlWindow("roomtool_frame"));
         var _loc1_:IItemListWindow = _frame.findChildByName("list_cont") as IItemListWindow;
         var _loc2_:_SafeCls_1828 = _loc1_.getListItemByName("room_cont") as _SafeCls_1828;
         _SafeStr_8689 = _loc2_.findChildByName("room_data") as _SafeCls_1828;
         _loc2_.removeChild(_SafeStr_8689);
         _main.messageHandler.addRoomInfoListener(this);
         _main.connection.send(new _SafeCls_2915(_flatId));
         _SafeCls_51.log("BEGINNING TO SHOW: " + _flatId);
      }
      
      public function getType() : int
      {
         return 9;
      }
      
      public function getId() : String
      {
         return "" + _flatId;
      }
      
      public function getFrame() : _SafeCls_2110
      {
         return _frame;
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         dispose();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         _main.messageHandler.removeRoomEnterListener(this);
         if(_frame != null)
         {
            _frame.destroy();
            _frame = null;
         }
         if(_SafeStr_4556 != null)
         {
            _SafeStr_4556.dispose();
            _SafeStr_4556 = null;
         }
         _main = null;
         _SafeStr_4652 = null;
         _msgSelect = null;
         _SafeStr_5389 = null;
         _SafeStr_6237 = null;
         _SafeStr_7413 = null;
         _SafeStr_7200 = null;
      }
      
      public function onRoomChange() : void
      {
         setSendButtonState("send_caution_but");
         setSendButtonState("send_message_but");
      }
      
      private function setSendButtonState(param1:String) : void
      {
         var _loc3_:Boolean = _SafeStr_4556 != null && _SafeStr_4556.flatId == _main.currentFlatId;
         var _loc2_:_SafeCls_2013 = _SafeCls_2013(_frame.findChildByName(param1));
         if(_loc3_ && _main.initMsg.roomAlertPermission)
         {
            _loc2_.enable();
         }
         else
         {
            _loc2_.disable();
         }
      }
      
      public function onRoomInfo(param1:_SafeCls_4106) : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeCls_51.log("GOT ROOM INFO: " + param1.flatId + ", " + _flatId);
         if(param1.flatId != _flatId)
         {
            _SafeCls_51.log("NOT THE SAME FLAT: " + param1.flatId + ", " + _flatId);
            return;
         }
         _SafeStr_4556 = param1;
         populate();
         _main.messageHandler.removeRoomInfoListener(this);
         _frame.visible = true;
         _main.messageHandler.addRoomEnterListener(this);
      }
      
      public function populate() : void
      {
         _SafeStr_4652 = IItemListWindow(_frame.findChildByName("list_cont"));
         var _loc1_:_SafeCls_1728 = _frame.findChildByTag("close");
         _loc1_.procedure = onClose;
         _SafeStr_5389 = ITextFieldWindow(_frame.findChildByName("message_input"));
         _SafeStr_5389.procedure = onInputClick;
         _msgSelect = _SafeCls_2308(_frame.findChildByName("msgTemplatesSelect"));
         prepareMsgSelect(_msgSelect);
         _msgSelect.procedure = onSelectTemplate;
         _SafeStr_6237 = _SafeCls_1857(_frame.findChildByName("kick_check"));
         _SafeStr_7413 = _SafeCls_1857(_frame.findChildByName("lock_check"));
         _SafeStr_7200 = _SafeCls_1857(_frame.findChildByName("changename_check"));
         refreshRoomData(_SafeStr_4556.room,"room_cont");
         setTxt("owner_name_txt",_SafeStr_4556.ownerName);
         setTxt("owner_in_room_txt",_SafeStr_4556.ownerInRoom ? "Yes" : "No");
         setTxt("user_count_txt","" + _SafeStr_4556.userCount);
         _frame.findChildByName("enter_room_but").procedure = onEnterRoom;
         _frame.findChildByName("chatlog_but").procedure = onChatlog;
         _frame.findChildByName("edit_in_hk_but").procedure = onEditInHk;
         _frame.findChildByName("send_caution_but").procedure = onSendCaution;
         _frame.findChildByName("send_message_but").procedure = onSendMessage;
         if(!_main.initMsg.roomKickPermission)
         {
            _SafeStr_6237.disable();
         }
         _frame.findChildByName("owner_name_txt").procedure = onOwnerName;
         this.onRoomChange();
      }
      
      private function disposeItemFromList(param1:IItemListWindow, param2:_SafeCls_1728) : void
      {
         var _loc3_:_SafeCls_1728 = param1.removeListItem(param2);
         if(_loc3_ != null)
         {
            _loc3_.dispose();
         }
      }
      
      private function refreshRoomData(param1:_SafeCls_1852, param2:String) : void
      {
         var _loc6_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_4652.getListItemByName(param2));
         var _loc7_:_SafeCls_1828 = _SafeCls_1828(_loc6_.findChildByName("room_data"));
         if(_loc7_ == null)
         {
            _loc7_ = _loc6_.addChild(_SafeStr_8689.clone()) as _SafeCls_1828;
         }
         if(!param1.exists)
         {
            disposeItemFromList(_SafeStr_4652,_loc6_);
            disposeItemFromList(_SafeStr_4652,_SafeStr_4652.getListItemByName("event_spacing"));
            return;
         }
         var _loc4_:ITextWindow = ITextWindow(_loc7_.findChildByName("name"));
         _loc4_.caption = param1.name;
         _loc4_.height = _loc4_.textHeight + 5;
         var _loc3_:ITextWindow = ITextWindow(_loc7_.findChildByName("desc"));
         _loc3_.caption = param1.desc;
         _loc3_.height = _loc3_.textHeight + 5;
         var _loc5_:_SafeCls_1828 = _SafeCls_1828(_loc7_.findChildByName("tags_cont"));
         var _loc8_:ITextWindow = ITextWindow(_loc5_.findChildByName("tags_txt"));
         _loc8_.caption = getTagsAsString(param1.tags);
         _loc8_.height = _loc8_.textHeight + 5;
         _loc5_.height = _loc8_.height;
         if(param1.tags.length < 1)
         {
            _loc7_.removeChild(_loc5_);
         }
         moveChildrenToColumn(_loc7_,_loc4_.y,0);
         _loc7_.height = getLowestPoint(_loc7_);
         _loc6_.height = _loc7_.height + 2 * _loc7_.y;
         _SafeCls_51.log("XXXX: " + _loc6_.height + ", " + _loc7_.height + ", " + _loc4_.height + ", " + _loc3_.height + ", " + _loc5_.height + ", " + _loc8_.height);
      }
      
      private function getTagsAsString(param1:Array) : String
      {
         var _loc3_:* = null;
         var _loc2_:String = "";
         for each(_loc3_ in param1)
         {
            if(_loc2_ == "")
            {
               _loc2_ = _loc3_;
            }
            else
            {
               _loc2_ = _loc2_ + ", " + _loc3_;
            }
         }
         return _loc2_;
      }
      
      private function setTxt(param1:String, param2:String) : void
      {
         var _loc3_:ITextWindow = ITextWindow(_frame.findChildByName(param1));
         _loc3_.text = param2;
      }
      
      private function onOwnerName(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.windowTracker.show(new UserInfoFrameCtrl(_main,_SafeStr_4556.ownerId),_frame,false,false,true);
      }
      
      private function onEnterRoom(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_51.log("Enter room clicked");
         _main.goToRoom(_SafeStr_4556.flatId);
      }
      
      private function onChatlog(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _main.windowTracker.show(new ChatlogCtrl(new _SafeCls_2601(0,_SafeStr_4556.flatId),_main,4,_SafeStr_4556.flatId),_frame,false,false,true);
      }
      
      private function onEditInHk(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_51.log("Edit in hk clicked");
         _main.openHkPage("roomadmin.url","" + _SafeStr_4556.flatId);
      }
      
      private function onSendCaution(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_51.log("Sending caution...");
         act(true);
      }
      
      private function onSendMessage(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeCls_51.log("Sending message...");
         act(false);
      }
      
      private function act(param1:Boolean) : void
      {
         if(_includeInfo || _SafeStr_5389.text == "")
         {
            _main.windowManager.alert("Alert","You must input a message to the user",0,onAlertClose);
            return;
         }
         var _loc2_:int = determineAction(param1,_SafeStr_6237.isSelected);
         _main.connection.send(new _SafeCls_3239(_loc2_,_SafeStr_5389.text,""));
         if(_SafeStr_7413.isSelected || Boolean(_SafeStr_7200.isSelected) || Boolean(_SafeStr_6237.isSelected))
         {
            _main.connection.send(new _SafeCls_2501(_SafeStr_4556.flatId,_SafeStr_7413.isSelected,_SafeStr_7200.isSelected,_SafeStr_6237.isSelected));
         }
         this.dispose();
      }
      
      private function determineAction(param1:Boolean, param2:Boolean) : int
      {
         if(param2)
         {
            return param1 ? 1 : 4;
         }
         return param1 ? 0 : 3;
      }
      
      private function onInputClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WE_FOCUSED")
         {
            return;
         }
         if(!_includeInfo)
         {
            return;
         }
         _SafeStr_5389.text = "";
         _includeInfo = false;
      }
      
      private function onAlertClose(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         param1.dispose();
      }
      
      private function prepareMsgSelect(param1:_SafeCls_2308) : void
      {
         _SafeCls_51.log("MSG TEMPLATES: " + _main.initMsg.roomMessageTemplates.length);
         param1.populate(_main.initMsg.roomMessageTemplates);
      }
      
      private function onSelectTemplate(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WE_SELECTED")
         {
            return;
         }
         var _loc3_:String = _main.initMsg.roomMessageTemplates[_msgSelect.selection];
         if(_loc3_ != null)
         {
            _includeInfo = false;
            _SafeStr_5389.text = _loc3_;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1852 = "_-k1n"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2501 = "_-RZ"
 * @identifier _SafeCls_2601 = "_-kz"
 * @identifier _SafeCls_2915 = "_-wd"
 * @identifier _SafeCls_3239 = "_-i1l"
 * @identifier _SafeCls_4106 = "_-O2f"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_5389 = "_-wE"
 * @identifier _SafeStr_6237 = "_-K2p"
 * @identifier _SafeStr_7200 = "_-Wh"
 * @identifier _SafeStr_7413 = "_-R26"
 * @identifier _SafeStr_8689 = "_-eo"
 */
