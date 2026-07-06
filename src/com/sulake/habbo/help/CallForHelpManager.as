package com.sulake.habbo.help
{
   import _SafePkg_1872._SafeCls_3732;
   import _SafePkg_1872._SafeCls_2541;
   import _SafePkg_1872._SafeCls_2702;
   import _SafePkg_1872._SafeCls_3708;
   import _SafePkg_1872._SafeCls_2540;
   import _SafePkg_1872._SafeCls_3410;
   import _SafePkg_1872._SafeCls_3451;
   import _SafePkg_1872._SafeCls_3116;
   import _SafePkg_1789._SafeCls_1788;
   import _SafePkg_1843._SafeCls_3722;
   import _SafePkg_1843._SafeCls_2447;
   import _SafePkg_1843._SafeCls_3126;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_2685;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_3750;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_2862;
   import com.sulake.habbo.help.cfh.registry.user.UserRegistryItem;
   import com.sulake.habbo.window.widgets.IIlluminaInputWidget;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class CallForHelpManager implements _SafeCls_47
   {
      
      private static const FIELD_MAX_CHARS:int = 253;
      
      private static const EMERGENCY_HELP_REQUEST_TITLE:String = "emergency_help_request";
      
      private var _disposed:Boolean;
      
      private var _habboHelp:HabboHelp;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5117:ChatReportController;
      
      private var _SafeStr_4673:int = -1;
      
      private var _reportedUserName:String = "";
      
      private var _SafeStr_4930:int = -1;
      
      private var _reportedRoomName:String;
      
      private var _SafeStr_8701:String;
      
      private var _SafeStr_6109:int = -1;
      
      private var _SafeStr_5995:int = -1;
      
      private var _SafeStr_7403:int = -1;
      
      private var _SafeStr_9893:String;
      
      private var _SafeStr_9969:int = -1;
      
      private var _SafeStr_4910:int;
      
      private var _SafeStr_9629:int;
      
      private var _SafeStr_6084:int;
      
      private var _SafeStr_5626:String;
      
      public function CallForHelpManager(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _SafeStr_5117 = new ChatReportController(_habboHelp,onChatReportEvent);
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3722(onCallForHelpReply));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3126(onCallForHelpResult));
         _habboHelp.communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2447(onIssueClose));
      }
      
      private static function getCloseReasonKey(param1:int) : String
      {
         if(param1 == 1)
         {
            return "useless";
         }
         if(param1 == 2)
         {
            return "abusive";
         }
         return "resolved";
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            closeWindow();
            if(_SafeStr_5117)
            {
               _SafeStr_5117.dispose();
               _SafeStr_5117 = null;
            }
            _habboHelp = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get reportedUserId() : int
      {
         return _SafeStr_4673;
      }
      
      public function get reportedUserName() : String
      {
         return _reportedUserName;
      }
      
      public function get reportedRoomId() : int
      {
         return _SafeStr_4930;
      }
      
      public function get reportedRoomName() : String
      {
         return _reportedRoomName;
      }
      
      public function get reportedExtraDataId() : String
      {
         return _SafeStr_9893;
      }
      
      public function get reportedRoomObjectId() : int
      {
         return _SafeStr_9969;
      }
      
      public function get reportedGroupId() : int
      {
         return _SafeStr_6109;
      }
      
      public function get reportedThreadId() : int
      {
         return _SafeStr_5995;
      }
      
      public function get reportedMessageId() : int
      {
         return _SafeStr_7403;
      }
      
      public function set reportedUserId(param1:int) : void
      {
         _SafeStr_4673 = param1;
      }
      
      public function set reportedUserName(param1:String) : void
      {
         _reportedUserName = param1;
      }
      
      public function set reportedRoomId(param1:int) : void
      {
         _SafeStr_4930 = param1;
      }
      
      public function set reportedRoomName(param1:String) : void
      {
         _reportedRoomName = param1;
      }
      
      public function set reportedExtraDataId(param1:String) : void
      {
         _SafeStr_9893 = param1;
      }
      
      public function set reportedRoomObjectId(param1:int) : void
      {
         _SafeStr_9969 = param1;
      }
      
      public function set reportedGroupId(param1:int) : void
      {
         _SafeStr_6109 = param1;
      }
      
      public function set reportedThreadId(param1:int) : void
      {
         _SafeStr_5995 = param1;
      }
      
      public function set reportedMessageId(param1:int) : void
      {
         _SafeStr_7403 = param1;
      }
      
      public function reportBully(param1:int, param2:int) : void
      {
         if(_habboHelp.guardiansEnabled)
         {
            _SafeStr_4673 = param1;
            _SafeStr_4930 = param2;
            _habboHelp.queryForGuideReportingStatus(3);
         }
         else
         {
            reportUser(param1,1,123);
         }
      }
      
      public function reportUser(param1:int, param2:int, param3:int) : void
      {
         _SafeStr_4673 = param1;
         _SafeStr_4930 = -1;
         _SafeStr_9629 = param3;
         _habboHelp.queryForPendingCallsForHelp(param2);
      }
      
      public function reportRoom(param1:int, param2:String, param3:String) : void
      {
         _SafeStr_4930 = param1;
         _reportedRoomName = param2;
         _SafeStr_8701 = param3;
         _SafeStr_4673 = -1;
         _habboHelp.queryForPendingCallsForHelp(4);
      }
      
      public function reportThread(param1:int, param2:int) : void
      {
         _SafeStr_6109 = param1;
         _SafeStr_5995 = param2;
         _habboHelp.queryForPendingCallsForHelp(7);
      }
      
      public function reportMessage(param1:int, param2:int, param3:int) : void
      {
         _SafeStr_6109 = param1;
         _SafeStr_5995 = param2;
         _SafeStr_7403 = param3;
         _habboHelp.queryForPendingCallsForHelp(8);
      }
      
      public function reportSelfie(param1:String, param2:String, param3:int, param4:int, param5:int) : void
      {
         _habboHelp.sendMessage(new _SafeCls_3116(param1,param3,param4,param2,param5));
      }
      
      public function reportPhoto(param1:String, param2:int, param3:int, param4:int, param5:int) : void
      {
         _habboHelp.setReportMessage(new _SafeCls_2702(param1,param3,param4,param2,param5,"",""));
         _habboHelp.queryForPendingCallsForHelp(9);
      }
      
      public function openEmergencyHelpRequest() : void
      {
         reportUser(0,1,-1);
      }
      
      private function showAbusiveNotice() : void
      {
         closeWindow();
         _window = _habboHelp.getXmlWindow("abusive_notice") as _SafeCls_1828;
         _window.center();
         _window.findChildByName("header_button_close").visible = false;
         _window.procedure = onAbusiveNoticeEvent;
      }
      
      public function showEmergencyHelpRequest(param1:int) : void
      {
         var _loc3_:ISelectableWindow = null;
         var _loc6_:ISelectableWindow = null;
         closeWindow();
         _SafeStr_4910 = param1;
         if(_SafeStr_4910 == 6)
         {
            _window = _habboHelp.getXmlWindow("bully_report") as _SafeCls_1828;
            _window.procedure = onBullyReportEvent;
         }
         else
         {
            _window = _habboHelp.getXmlWindow("emergency_help_request") as _SafeCls_1828;
            _window.procedure = onEmergencyHelpRequestEvent;
            IIlluminaInputWidget(_SafeCls_2270(_window.findChildByName("help_message")).widget).maxChars = 253;
         }
         _window.center();
         var _loc4_:IItemListWindow = _window.findChildByName("user_panel") as IItemListWindow;
         var _loc5_:IItemListWindow = _window.findChildByName("room_panel") as IItemListWindow;
         var _loc2_:ISelectorWindow = ISelectorWindow(_window.findChildByName("topic_selector"));
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.getSelectableByName("" + _SafeStr_9629);
            if(_loc3_ != null)
            {
               _loc2_.setSelected(_loc3_);
            }
            _loc6_ = _loc2_.getSelectableByName("123");
            if(_loc6_ != null && _habboHelp.guardiansEnabled)
            {
               _loc6_.visible = false;
            }
         }
         switch(_SafeStr_4910 - 1)
         {
            case 0:
               showPanels(true,false);
               break;
            case 2:
               showPanels(false,false);
               break;
            case 3:
               showPanels(false,true);
               break;
            case 5:
               populateUserList();
               break;
            case 6:
            case 7:
               showPanels(false,false);
         }
      }
      
      private function showChatReportTool() : void
      {
         closeWindow();
         _SafeStr_5117.show(_habboHelp.ownUserId,_SafeStr_4673,_SafeStr_4910);
      }
      
      private function showPanels(param1:Boolean, param2:Boolean) : void
      {
         var _loc3_:IItemListWindow = _window.findChildByName("user_panel") as IItemListWindow;
         var _loc5_:IItemListWindow = _window.findChildByName("room_panel") as IItemListWindow;
         var _loc4_:Boolean = param1 || param2;
         _window.findChildByName("submit_box_wide").visible = _loc4_;
         _window.findChildByName("submit_box_narrow").visible = !_loc4_;
         _window.findChildByName("separator").visible = _loc4_;
         _loc5_.visible = param2;
         _loc3_.visible = param1;
         if(param2)
         {
            _loc5_.getListItemByName("room_name").caption = _reportedRoomName ?? "";
            _loc5_.getListItemByName("room_description").caption = _SafeStr_8701 ?? "";
         }
         if(param1)
         {
            populateUserList();
         }
         if(!_loc4_)
         {
            _window.width = 301;
         }
      }
      
      private function populateUserList() : void
      {
         var _loc3_:_SafeCls_1828 = null;
         var _loc4_:Boolean = false;
         var _loc2_:IItemListWindow = _window.findChildByName("user_list") as IItemListWindow;
         var _loc1_:_SafeCls_1828 = _loc2_.getListItemAt(0) as _SafeCls_1828;
         _loc2_.removeListItems();
         var _loc5_:int = 0;
         for each(var _loc6_ in _habboHelp.userRegistry.getRegistry())
         {
            _loc3_ = _loc1_.clone() as _SafeCls_1828;
            _loc4_ = _loc6_.userId == _SafeStr_4673;
            _loc3_.name = _loc6_.userId.toString();
            _loc3_.blend = _loc4_ ? 1 : 0;
            _loc3_.procedure = onUserSelectEvent;
            _loc3_.findChildByName("user_name").caption = _loc6_.userName;
            _loc3_.findChildByName("room_name").id = _loc6_.roomId;
            if(_loc4_)
            {
               _SafeStr_4930 = _loc6_.roomId;
            }
            _loc3_.findChildByName("room_name").caption = _loc6_.roomName != "" ? _habboHelp.localization.getLocalizationWithParams("help.emergency.main.step.two.room.name","","room_name",_loc6_.roomName) : "";
            _SafeCls_2592(_SafeCls_2270(_loc3_.findChildByName("user_avatar")).widget).figure = _loc6_.figure;
            _loc2_.addListItemAt(_loc3_,_loc5_);
            if(_loc4_)
            {
               _loc5_ = 1;
            }
         }
      }
      
      private function refreshUserList() : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_1828 = null;
         var _loc1_:IItemListWindow = _window.findChildByName("user_list") as IItemListWindow;
         _loc3_ = 0;
         while(_loc3_ < _loc1_.numListItems)
         {
            _loc2_ = _SafeCls_1828(_loc1_.getListItemAt(_loc3_));
            _loc2_.blend = int(_loc2_.name) == _SafeStr_4673 ? 1 : 0;
            _loc3_++;
         }
      }
      
      public function showPendingRequest(param1:String) : void
      {
         closeWindow();
         _window = _habboHelp.getXmlWindow("pending_request") as _SafeCls_1828;
         _window.findChildByName("request_message").caption = param1;
         _window.center();
         _window.procedure = onPendingReuqestEvent;
      }
      
      private function closeWindow() : void
      {
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function onAbusiveNoticeEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            var _loc3_:String = param2.name;
            if("close_button" === _loc3_)
            {
               closeWindow();
            }
         }
      }
      
      private function onEmergencyHelpRequestEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "submit_button":
                  if(!saveEmergencyHelpRequestData())
                  {
                     return;
                  }
                  basicInfoDone();
                  break;
               case "header_button_close":
                  closeWindow();
            }
         }
      }
      
      private function onBullyReportEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "submit_button":
                  if(_SafeStr_4673 > 0)
                  {
                     _habboHelp.sendMessage(new _SafeCls_1788(_SafeStr_4673));
                     _habboHelp.sendMessage(new _SafeCls_3410(_SafeStr_4673,_SafeStr_4930));
                     closeWindow();
                     break;
                  }
                  _habboHelp.windowManager.alert("${generic.alert.title}","${guide.bully.request.usermissing}",0,null);
                  break;
               case "header_button_close":
                  closeWindow();
            }
         }
      }
      
      private function onChatReportEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "submit_button":
                  if(_SafeStr_5117.collectSelectedEntries(_SafeStr_4910,-1).length == 0)
                  {
                     _habboHelp.windowManager.alert("${generic.alert.title}","${help.cfh.error.chatmissing}",0,null);
                     return;
                  }
                  submitCallForHelp();
                  _SafeStr_5117.closeWindow();
                  closeWindow();
                  break;
               case "header_button_close":
                  _SafeStr_5117.closeWindow();
            }
         }
      }
      
      private function onUserSelectEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            selectUserToReport(param2 as _SafeCls_1828);
         }
      }
      
      private function selectUserToReport(param1:_SafeCls_1828) : void
      {
         if(_window == null || _window.name != "emergency_help_request" || param1 == null)
         {
            return;
         }
         var _loc2_:int = int(param1.name);
         if(_SafeStr_4673 == _loc2_)
         {
            _SafeStr_4673 = 0;
            _SafeStr_4930 = -1;
         }
         else
         {
            _SafeStr_4673 = _loc2_;
            _SafeStr_4930 = param1.findChildByName("room_name").id;
         }
         refreshUserList();
      }
      
      private function basicInfoDone() : void
      {
         var _loc1_:Boolean = isChatSelectionRequired();
         if(_SafeStr_4910 == 3)
         {
            if(!_habboHelp.instantMessageRegistry.hasUserChatted(_SafeStr_4673))
            {
               _habboHelp.windowManager.alert("${generic.alert.title}","${help.cfh.error.nochathistory}",0,null);
            }
         }
         else if(_loc1_ && !_habboHelp.chatRegistry.hasContentWithoutChatFromUser(_habboHelp.ownUserId) && _habboHelp.chatRegistry.hasContentWithoutChatFromUser(_SafeStr_4673))
         {
            _habboHelp.windowManager.alert("${generic.alert.title}","${help.cfh.error.nochathistory}",0,null);
            return;
         }
         if(_loc1_)
         {
            showChatReportTool();
         }
         else
         {
            submitCallForHelp();
         }
      }
      
      private function isChatSelectionRequired() : Boolean
      {
         if(_SafeStr_4910 == 7 || _SafeStr_4910 == 8 || _SafeStr_4910 == 4)
         {
            return false;
         }
         return _SafeStr_4673 <= 0 || _habboHelp.chatRegistry.getItemsByUser(_SafeStr_4673).length > 0 || _SafeStr_4910 == 3;
      }
      
      private function saveEmergencyHelpRequestData(param1:Boolean = true) : Boolean
      {
         if(_window == null || _window.name != "emergency_help_request")
         {
            return false;
         }
         _SafeStr_5626 = IIlluminaInputWidget(_SafeCls_2270(_window.findChildByName("help_message")).widget).message;
         if(_SafeStr_5626 == null || _SafeStr_5626 == "")
         {
            _habboHelp.windowManager.alert("${generic.alert.title}","${help.cfh.error.nomsg}",0,null);
            return false;
         }
         if(_SafeStr_5626.length < _habboHelp.getInteger("help.cfh.length.minimum",15))
         {
            _habboHelp.windowManager.alert("${generic.alert.title}","${help.cfh.error.msgtooshort}",0,null);
            return false;
         }
         _SafeStr_6084 = 0;
         var _loc2_:ISelectableWindow = ISelectorWindow(_window.findChildByName("topic_selector")).getSelected();
         if(_loc2_ != null)
         {
            _SafeStr_6084 = int(_loc2_.name);
         }
         if(_SafeStr_6084 == 0)
         {
            _habboHelp.windowManager.alert("${generic.alert.title}","${help.cfh.error.notopic}",0,null);
            return false;
         }
         if(_SafeStr_4910 == 8 || _SafeStr_4910 == 7)
         {
            return true;
         }
         if(_SafeStr_4673 <= 0 && (_SafeStr_4910 != 8 && _SafeStr_4910 == 7) || _SafeStr_4910 == 4 && !_habboHelp.getBoolean("room.report.enabled"))
         {
            _habboHelp.windowManager.alert("${generic.alert.title}","${guide.bully.request.usermissing}",0,null);
            return false;
         }
         if(_habboHelp.friendList.getFriend(_SafeStr_4673) != null)
         {
            _habboHelp.windowManager.confirm("${help.cfh.unfriend.confirm.title}","${help.cfh.unfriend.confirm.message}",0x10 | 0x20,onFriendReportConfirmation);
            return false;
         }
         return true;
      }
      
      private function submitCallForHelp() : void
      {
         var _loc1_:int = 0;
         closeWindow();
         switch(_SafeStr_4910 - 1)
         {
            case 0:
            case 3:
               _loc1_ = _SafeStr_5117.reportedRoomId <= 0 ? _SafeStr_4930 : _SafeStr_5117.reportedRoomId;
               _habboHelp.sendMessage(new _SafeCls_2540(_SafeStr_5626,_SafeStr_6084,_SafeStr_4673,_loc1_,_SafeStr_5117.collectSelectedEntries(_SafeStr_4910,-1),"",""));
               break;
            case 2:
               _habboHelp.sendMessage(new _SafeCls_3732(_SafeStr_5626,_SafeStr_6084,_SafeStr_4673,_SafeStr_5117.collectSelectedEntries(3,-1),"",""));
               break;
            case 6:
               _habboHelp.sendMessage(new _SafeCls_3708(_SafeStr_6109,_SafeStr_5995,_SafeStr_6084,_SafeStr_5626,"",""));
               break;
            case 7:
               _habboHelp.sendMessage(new _SafeCls_3451(_SafeStr_6109,_SafeStr_5995,_SafeStr_7403,_SafeStr_6084,_SafeStr_5626,"",""));
         }
         _habboHelp.ignoreAndUnfriendReportedUser();
      }
      
      private function onFriendReportConfirmation(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         if(param2.type == "WE_OK")
         {
            basicInfoDone();
         }
         param1.dispose();
      }
      
      private function onPendingReuqestEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "keep_button":
               case "header_button_close":
                  closeWindow();
                  break;
               case "discard_button":
                  deletePendingCallsForHelp();
                  closeWindow();
            }
         }
      }
      
      private function onCallForHelpReply(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2685 = _SafeCls_3722(param1).getParser();
         _habboHelp.windowManager.alert("${help.cfh.reply.title}",_loc2_.message,0,null);
      }
      
      private function onCallForHelpResult(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_2862 = _SafeCls_3126(param1).getParser();
         var _loc4_:int = _loc3_.resultType;
         var _loc2_:String = _loc3_.messageText;
         if(_loc2_ == "")
         {
            _loc2_ = "${help.cfh.sent.text}";
         }
         _habboHelp.windowManager.alert("${help.cfh.sent.title}",_loc2_,0,null);
      }
      
      private function onIssueClose(param1:_SafeCls_2447) : void
      {
         var _loc3_:_SafeCls_3750 = param1.getParser();
         var _loc2_:String = _loc3_.messageText;
         if(_loc2_ == "")
         {
            _loc2_ = "${help.cfh.closed." + getCloseReasonKey(_loc3_.closeReason) + "}";
         }
         _habboHelp.windowManager.alert("${mod.alert.title}",_loc2_,0,null);
      }
      
      private function deletePendingCallsForHelp() : void
      {
         _habboHelp.sendMessage(new _SafeCls_2541());
      }
      
      public function get chatReportController() : ChatReportController
      {
         return _SafeStr_5117;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1788 = "_-P2x"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2447 = "_-5Q"
 * @identifier _SafeCls_2540 = "_-J1X"
 * @identifier _SafeCls_2541 = "_-C1b"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2685 = "_-I2s"
 * @identifier _SafeCls_2702 = "_-F2C"
 * @identifier _SafeCls_2862 = "_-Y1U"
 * @identifier _SafeCls_3116 = "_-kL"
 * @identifier _SafeCls_3126 = "_-J6"
 * @identifier _SafeCls_3410 = "_-gD"
 * @identifier _SafeCls_3451 = "_-h1k"
 * @identifier _SafeCls_3708 = "_-H2R"
 * @identifier _SafeCls_3722 = "_-1U"
 * @identifier _SafeCls_3732 = "_-31K"
 * @identifier _SafeCls_3750 = "_-XL"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafeStr_4673 = "_-F16"
 * @identifier _SafeStr_4910 = "_-nU"
 * @identifier _SafeStr_4930 = "_-g1O"
 * @identifier _SafeStr_5117 = "_-k1S"
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_5995 = "_-U1H"
 * @identifier _SafeStr_6084 = "_-LZ"
 * @identifier _SafeStr_6109 = "_-p1D"
 * @identifier _SafeStr_7403 = "_-327"
 * @identifier _SafeStr_8701 = "_-UO"
 * @identifier _SafeStr_9629 = "_-HN"
 * @identifier _SafeStr_9893 = "_-y1c"
 * @identifier _SafeStr_9969 = "_-S2e"
 */
