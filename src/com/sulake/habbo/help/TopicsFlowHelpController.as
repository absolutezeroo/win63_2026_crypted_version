package com.sulake.habbo.help
{
   import _SafePkg_1872._SafeCls_3732;
   import _SafePkg_1872._SafeCls_2702;
   import _SafePkg_1872._SafeCls_3708;
   import _SafePkg_1872._SafeCls_2540;
   import _SafePkg_1872._SafeCls_3410;
   import _SafePkg_1872._SafeCls_3451;
   import _SafePkg_1753._SafeCls_1993;
   import _SafePkg_1753._SafeCls_3685;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextLinkWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.help.cfh.registry.chat.ChatRegistryItem;
   import com.sulake.habbo.help.cfh.registry.instantmessage.InstantMessageRegistryItem;
   import com.sulake.habbo.help.cfh.registry.user.UserRegistryItem;
   import com.sulake.habbo.utils.HabboWebTools;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.habbo.window.widgets.IIlluminaInputWidget;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class TopicsFlowHelpController implements _SafeCls_47
   {
      
      private static const START_CONTAINER:String = "start_container";
      
      private static const HELP_CONTAINER:String = "help_container";
      
      private static const USERS_CONTAINER:String = "users_container";
      
      private static const USER_CONTAINER:String = "user";
      
      private static const REASON_CONTAINER:String = "reason_container";
      
      private static const TOPIC_CONTAINER:String = "topic_container";
      
      private static const MESSAGE_CONTAINER:String = "message_container";
      
      private static const CHAT_CONTAINER:String = "chat_container";
      
      private static const BACK_BUTTON:String = "back_button";
      
      private static const SUMMARY_CONTAINER:String = "summary_container";
      
      private static const UNLAWFUL_MESSAGE_CONTENT:String = "unlawful_message_content";
      
      private static const HELP_MESSAGE:String = "help_message";
      
      private static const MESSAGE_CONTAINER_DESCRIPTION:String = "message_container_description";
      
      private static const _SafeStr_10601:String = "unlawful_message_confirm";
      
      private static const MESSAGE_NAME_INPUT:String = "help_message_name";
      
      private static const MESSAGE_EMAIL_INPUT:String = "help_message_email";
      
      private static const CONTINUE_BUTTON:String = "continue_button";
      
      private static const FIELD_MAX_CHARS:int = 253;
      
      private static const TOPIC_NAME_BULLYING:String = "bullying";
      
      private static const TOPIC_NAME_BAD_USER_NAME:String = "habbo_name";
      
      private static const DEFAULT_REPORT_MESSAGE_DESCRIPTION:String = "help.emergency.main.step.one.description";
      
      private static const UNLAWFUL_REPORT_MESSAGE_TITLE:String = "help.cfh.unlawful_activity.reason_description";
      
      private static const REQUIRES_CONTINUE_BUTTON:Array = ["users_container","message_container","chat_container"];
      
      private static const REQUIRES_USER_DATA:Array = ["reason_container","message_container","chat_container","summary_container"];
      
      private var _habboHelp:HabboHelp;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5179:IModalDialog;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _containers:Vector.<String>;
      
      private var _SafeStr_6064:IItemListWindow;
      
      private var _SafeStr_5000:IItemListWindow;
      
      private var _SafeStr_6051:IItemListWindow;
      
      private var _SafeStr_9345:_SafeCls_1828;
      
      private var _SafeStr_7892:_SafeCls_1828;
      
      private var _SafeStr_8387:_SafeCls_1828;
      
      private var _SafeStr_5474:String = "start_container";
      
      private var _SafeStr_5153:_SafeCls_3685;
      
      private var _SafeStr_6703:String;
      
      private var _SafeStr_5626:String;
      
      private var _reportedUserName:String;
      
      private var _SafeStr_5400:int = -1;
      
      private var _SafeStr_9413:Boolean = false;
      
      private var _unlawfulCategories:Array = ["unlawful_activity"];
      
      public function TopicsFlowHelpController(param1:HabboHelp)
      {
         super();
         _habboHelp = param1;
         _containers = new Vector.<String>(0);
         _containers.push("start_container","help_container","users_container","user","reason_container","message_container","chat_container","back_button","summary_container");
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         closeWindow();
         _habboHelp = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function openReportingUserName() : void
      {
         _SafeStr_9413 = true;
         showReportingDialog(-1,false);
         _SafeStr_5153 = getTopic("habbo_name");
         _SafeStr_4550.findChildByName("message_phase_title").caption = _habboHelp.localization.getLocalization("generic.reason") + " " + _habboHelp.localization.getLocalization("help.cfh.topic." + _SafeStr_5153.id);
         showContainer("message_container");
      }
      
      public function openReportingChatLineSelection() : void
      {
         showReportingDialog(-1,true);
         if(!userChatLinesAvailable())
         {
            return;
         }
         showContainer("chat_container");
         populateChatMessage();
      }
      
      public function openReportingContentReasonCategory(param1:int) : Boolean
      {
         showReportingDialog(param1,false);
         var _loc2_:Boolean = showReasons(param1);
         if(!_loc2_)
         {
            closeWindow();
         }
         return _loc2_;
      }
      
      public function openReportingIMSelection() : void
      {
         showReportingDialog(3,false);
         showContainer("chat_container");
         populateInstantMessages();
         if(_SafeStr_6051.numListItems == 0)
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.no_user_data}",0,null);
            closeWindow();
         }
      }
      
      private function showReportingDialog(param1:int, param2:Boolean) : void
      {
         _SafeStr_5400 = param1;
         if(_SafeStr_5179 == null)
         {
            openWindow();
         }
         _SafeStr_4550.findChildByName("change_user").visible = param2;
      }
      
      private function openWindow() : void
      {
         if(_SafeStr_5179 == null && !disposed)
         {
            _SafeStr_5179 = _habboHelp.getModalXmlWindow("topics_flow_help");
            _SafeStr_5179.rootWindow.procedure = windowEventProcedure;
            _SafeStr_4550 = _SafeStr_5179.rootWindow as _SafeCls_1828;
            _SafeStr_6064 = _SafeStr_4550.findChildByName("user_list") as IItemListWindow;
            _SafeStr_5000 = _SafeStr_4550.findChildByName("reason_list") as IItemListWindow;
            _SafeStr_6051 = _SafeStr_4550.findChildByName("chat_list") as IItemListWindow;
            _SafeStr_9345 = _SafeStr_6064.getListItemAt(0) as _SafeCls_1828;
            _SafeStr_7892 = _SafeStr_5000.getListItemAt(0) as _SafeCls_1828;
            _SafeStr_8387 = _SafeStr_6051.getListItemAt(0) as _SafeCls_1828;
            _SafeStr_6064.removeListItems();
            _SafeStr_5000.removeListItems();
            _SafeStr_6051.removeListItems();
            IIlluminaInputWidget(_SafeCls_2270(_SafeStr_4550.findChildByName("help_message")).widget).maxChars = 253;
            if(!_habboHelp.getBoolean("my.reports.status.enabled"))
            {
               _SafeStr_5179.rootWindow.findChildByName("reports_status_bitmap").visible = false;
               _SafeStr_5179.rootWindow.findChildByName("reports_status").visible = false;
            }
            deselectChatEntries();
         }
      }
      
      public function closeWindow() : void
      {
         if(_SafeStr_5179 != null)
         {
            _SafeStr_5179.dispose();
            _SafeStr_5179 = null;
         }
         _SafeStr_5474 = "start_container";
      }
      
      public function toggleWindow() : void
      {
         if(_SafeStr_5179 == null)
         {
            _SafeStr_5400 = -1;
            openWindow();
            showContainer("start_container");
         }
         else
         {
            closeWindow();
         }
      }
      
      private function showContainer(param1:String) : void
      {
         var _loc3_:Boolean = false;
         for each(var _loc2_ in _containers)
         {
            _SafeStr_4550.findChildByName(_loc2_).visible = false;
         }
         _SafeStr_4550.findChildByName("continue_button").visible = REQUIRES_CONTINUE_BUTTON.indexOf(param1) > -1;
         _SafeStr_4550.findChildByName("user").visible = REQUIRES_USER_DATA.indexOf(param1) > -1;
         _SafeStr_5474 = param1;
         updateBackButtonVisibility();
         _SafeStr_4550.findChildByName(param1).visible = true;
         if(param1 == "message_container")
         {
            _loc3_ = _unlawfulCategories.indexOf(_SafeStr_6703) > -1;
            _SafeStr_4550.findChildByName("unlawful_message_content").visible = _loc3_;
            _SafeStr_4550.findChildByName("help_message").height = _loc3_ ? 120 : 220;
            _SafeStr_4550.findChildByName("message_container_description").caption = _habboHelp.localization.getLocalization(_loc3_ ? "help.cfh.unlawful_activity.reason_description" : "help.emergency.main.step.one.description");
         }
         if(REQUIRES_USER_DATA.indexOf(param1) > -1)
         {
            updateUserData();
         }
      }
      
      private function updateBackButtonVisibility() : void
      {
         var _loc1_:Boolean = true;
         if(_SafeStr_5474 == "start_container")
         {
            _loc1_ = false;
         }
         else if(_SafeStr_5400 == 3)
         {
            _loc1_ = _SafeStr_5474 != "chat_container";
         }
         else if(_SafeStr_5400 > -1)
         {
            _loc1_ = _SafeStr_5474 != "reason_container";
         }
         else if(_SafeStr_9413)
         {
            _loc1_ = _SafeStr_5474 != "message_container";
         }
         _SafeStr_4550.findChildByName("back_button").visible = _loc1_;
      }
      
      private function verifyUserSelected() : Boolean
      {
         if(_habboHelp.reportedUserId == -1)
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${guide.bully.request.usermissing}",0,null);
            return false;
         }
         return true;
      }
      
      private function verifyMessage() : Boolean
      {
         if(_unlawfulCategories.indexOf(_SafeStr_6703) > -1)
         {
            if(!(_SafeStr_4550.findChildByName("unlawful_message_confirm") as _SafeCls_1857).isSelected || IIlluminaInputWidget(_SafeCls_2270(_SafeStr_4550.findChildByName("help_message_name")).widget).message == "" || IIlluminaInputWidget(_SafeCls_2270(_SafeStr_4550.findChildByName("help_message_email")).widget).message == "")
            {
               _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.emergency.main.step.one.description}",0,null);
               return false;
            }
         }
         _SafeStr_5626 = IIlluminaInputWidget(_SafeCls_2270(_SafeStr_4550.findChildByName("help_message")).widget).message;
         if(_SafeStr_5626 == null || _SafeStr_5626 == "")
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.nomsg}",0,null);
            return false;
         }
         if(_SafeStr_5626.length < _habboHelp.getInteger("help.cfh.length.minimum",15))
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.msgtooshort}",0,null);
            return false;
         }
         return true;
      }
      
      private function verifySelectedChatLines() : Boolean
      {
         var _loc1_:Array = _habboHelp.callForHelpManager.chatReportController.collectSelectedEntries(_SafeStr_5400,_habboHelp.reportedUserId);
         if(_loc1_ == null || _loc1_.length == 0)
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.chatmissing}",0,null);
            return false;
         }
         return true;
      }
      
      private function windowEventProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(disposed || param1.type != "WME_CLICK")
         {
            return;
         }
         switch(param2.name)
         {
            case "header_button_close":
               closeWindow();
               break;
            case "back_button":
               switch(_SafeStr_5474)
               {
                  case "reason_container":
                     showContainer("chat_container");
                     break;
                  case "topic_container":
                  case "message_container":
                     showContainer("reason_container");
                     populateReasons();
                     break;
                  case "chat_container":
                     if(populateUsers())
                     {
                        showContainer("users_container");
                        break;
                     }
                     showContainer("start_container");
                     break;
                  case "summary_container":
                     showContainer("message_container");
                     break;
                  default:
                     showContainer("start_container");
               }
               break;
            case "continue_button":
               switch(_SafeStr_5474)
               {
                  case "users_container":
                     if(verifyUserSelected())
                     {
                        showContainer("chat_container");
                        populateChatMessage();
                     }
                     break;
                  case "message_container":
                     if(verifyMessage())
                     {
                        showContainer("summary_container");
                     }
                     break;
                  case "chat_container":
                     if(verifySelectedChatLines())
                     {
                        showContainer("reason_container");
                        populateReasons();
                     }
                     break;
                  default:
                     showContainer("start_container");
               }
               break;
            case "button_habbo_help":
               showContainer("help_container");
               break;
            case "button_user_report":
            case "change_user":
               if(populateUsers())
               {
                  showContainer("users_container");
                  break;
               }
               _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.nochathistory}",0,null);
               break;
            case "button_account":
               HabboWebTools.openWebPage(_habboHelp.getProperty("zendesk.url"),"habboMain");
               _habboHelp.trackGoogle("helpWindow","click_selfHelp");
               closeWindow();
               break;
            case "tour_button":
               _habboHelp.guideHelpManager.createHelpRequest(_habboHelp.newIdentity ? 0 : 2);
               _habboHelp.trackGoogle("helpWindow","click_userTour");
               closeWindow();
               break;
            case "bully_button":
               closeWindow();
               _habboHelp.toggleNewHelpWindow();
               _habboHelp.trackGoogle("helpWindow","click_reportBully");
               break;
            case "instructions_button":
               _habboHelp.guideHelpManager.createHelpRequest(1);
               _habboHelp.trackGoogle("helpWindow","click_instructions");
               closeWindow();
               break;
            case "safetybooklet_link":
               _habboHelp.showSafetyBooklet();
               _habboHelp.trackGoogle("helpWindow","click_showSafetyBooklet");
               closeWindow();
               break;
            case "habboway_link":
               if(_habboHelp.getBoolean("habboway.enabled"))
               {
                  _habboHelp.showHabboWay();
               }
               else
               {
                  HabboWebTools.openWebPage(_habboHelp.getProperty("habboway.url"),"habboMain");
               }
               _habboHelp.trackGoogle("helpWindow","click_habboWay");
               closeWindow();
               break;
            case "faq_link":
               _habboHelp.openCfhFaq();
               break;
            case "sanction_info_link":
               _habboHelp.requestSanctionInfo(false);
               closeWindow();
               break;
            case "reports_status":
               _habboHelp.requestReportsStatus();
               closeWindow();
               break;
            case "submit_button":
               if(_SafeStr_5153)
               {
                  submitCallForHelp(true);
                  closeWindow();
                  break;
               }
               _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.notopic}",0,null);
         }
      }
      
      public function submitCallForHelp(param1:Boolean) : void
      {
         if(!_SafeStr_5626 || !_SafeStr_5153 || !_habboHelp)
         {
            return;
         }
         var _loc2_:String = "";
         var _loc3_:String = "";
         if(_unlawfulCategories.indexOf(_SafeStr_6703) > -1)
         {
            _loc2_ = IIlluminaInputWidget(_SafeCls_2270(_SafeStr_4550.findChildByName("help_message_name")).widget).message;
            _loc3_ = IIlluminaInputWidget(_SafeCls_2270(_SafeStr_4550.findChildByName("help_message_email")).widget).message;
         }
         _habboHelp.ignoreAndUnfriendReportedUser();
         switch(_SafeStr_5400 - 3)
         {
            case 0:
               _habboHelp.sendMessage(new _SafeCls_3732(_SafeStr_5626,_SafeStr_5153.id,_habboHelp.reportedUserId,_habboHelp.callForHelpManager.chatReportController.collectSelectedEntries(3,_habboHelp.reportedUserId),_loc2_,_loc3_));
               break;
            case 1:
               _habboHelp.sendMessage(new _SafeCls_2540(_SafeStr_5626,_SafeStr_5153.id,-1,_habboHelp.reportedRoomId,[],_loc2_,_loc3_));
               break;
            case 4:
               _habboHelp.sendMessage(new _SafeCls_3708(_habboHelp.callForHelpManager.reportedGroupId,_habboHelp.callForHelpManager.reportedThreadId,_SafeStr_5153.id,_SafeStr_5626,_loc2_,_loc3_));
               break;
            case 5:
               _habboHelp.sendMessage(new _SafeCls_3451(_habboHelp.callForHelpManager.reportedGroupId,_habboHelp.callForHelpManager.reportedThreadId,_habboHelp.callForHelpManager.reportedMessageId,_SafeStr_5153.id,_SafeStr_5626,_loc2_,_loc3_));
               break;
            case 6:
               _habboHelp.sendMessage(new _SafeCls_2702(_habboHelp.reportedExtraDataId,_habboHelp.reportedRoomId,_habboHelp.reportedUserId,_SafeStr_5153.id,_habboHelp.reportedRoomObjectId,_loc2_,_loc3_));
               break;
            default:
               if(param1 && _SafeStr_5153.name == "bullying" && _habboHelp.getBoolean("guides.enabled") && _habboHelp.guardiansEnabled)
               {
                  _habboHelp.sendMessage(new _SafeCls_3410(_habboHelp.reportedUserId,_habboHelp.reportedRoomId));
                  break;
               }
               _habboHelp.sendMessage(new _SafeCls_2540(_SafeStr_5626,_SafeStr_5153.id,_habboHelp.reportedUserId,_habboHelp.reportedRoomId,_habboHelp.callForHelpManager.chatReportController.collectSelectedEntries(1,-1),_loc2_,_loc3_));
         }
      }
      
      private function populateUsers() : Boolean
      {
         var _loc5_:* = undefined;
         var _loc1_:_SafeCls_1828 = null;
         var _loc2_:Boolean = false;
         _SafeStr_6064.removeListItems();
         var _loc3_:int = 0;
         var _loc6_:Boolean = false;
         for each(var _loc4_ in _habboHelp.userRegistry.getRegistry())
         {
            _loc5_ = _habboHelp.chatRegistry.getItemsByUser(_loc4_.userId);
            if(_loc5_.length != 0)
            {
               _loc1_ = _SafeStr_9345.clone() as _SafeCls_1828;
               _loc2_ = _loc4_.userId == _habboHelp.reportedUserId;
               _loc1_.name = _loc4_.userId.toString();
               _loc1_.findChildByName("user_bg").blend = _loc2_ ? 1 : 0;
               _loc1_.procedure = onUserSelectEvent;
               _loc1_.findChildByName("user_name").caption = _loc4_.userName;
               _loc1_.findChildByName("room_name").id = _loc4_.roomId;
               if(_loc2_)
               {
                  _habboHelp.reportedRoomId = _loc4_.roomId;
               }
               _loc1_.findChildByName("room_name").caption = _loc4_.roomName != "" ? _habboHelp.localization.getLocalizationWithParams("help.emergency.main.step.two.room.name","","room_name",_loc4_.roomName) : "";
               _SafeCls_2592(_SafeCls_2270(_loc1_.findChildByName("user_avatar")).widget).figure = _loc4_.figure;
               _SafeStr_6064.addListItemAt(_loc1_,_loc3_);
               if(_loc2_)
               {
                  _loc3_ = 1;
                  _loc6_ = true;
               }
            }
         }
         if(!_loc6_)
         {
            _habboHelp.reportedUserId = -1;
            _habboHelp.reportedRoomId = -1;
         }
         return _SafeStr_6064.numListItems > 0;
      }
      
      private function refreshUserList() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_1828 = null;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6064.numListItems)
         {
            _loc1_ = _SafeCls_1828(_SafeStr_6064.getListItemAt(_loc2_));
            _loc1_.findChildByName("user_bg").blend = int(_loc1_.name) == _habboHelp.reportedUserId ? 1 : 0;
            _loc2_++;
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
         var _loc2_:int = int(param1.name);
         _habboHelp.reportedUserId = _loc2_;
         _habboHelp.reportedRoomId = param1.findChildByName("room_name").id;
         refreshUserList();
      }
      
      private function populateRoomReportButton() : void
      {
         _SafeStr_5000.destroyListItems();
         var _loc3_:int = int(_SafeStr_5000.height);
         _SafeStr_5000.height = 0;
         _SafeStr_5000.height = _loc3_;
         var _loc4_:_SafeCls_1828 = _SafeStr_7892.clone() as _SafeCls_1828;
         _habboHelp.localization.registerParameter("help.cfh.topic." + 34,"name",_reportedUserName);
         var _loc1_:ITextWindow = _loc4_.findChildByName("name") as ITextWindow;
         _loc1_.caption = "${help.cfh.topic." + 34 + "}";
         if(_loc1_.height < _loc1_.textHeight)
         {
            _loc1_.height = _loc1_.textHeight + 5;
         }
         if(_loc4_.height < _loc1_.height + _loc1_.y * 2 + 5)
         {
            _loc4_.height = _loc1_.height + _loc1_.y * 2 + 5;
         }
         _loc4_.name = "inappropiate_room_group_event";
         _loc4_.addEventListener("WME_CLICK",onReportTopic);
         _SafeStr_5000.addListItem(_loc4_);
         _SafeStr_6703 = "room_report";
      }
      
      private function populateReasons() : void
      {
         var _loc1_:_SafeCls_1828 = null;
         _SafeStr_5000.destroyListItems();
         for each(var _loc2_ in _habboHelp.callForHelpCategories)
         {
            _loc1_ = _SafeStr_7892.clone() as _SafeCls_1828;
            _loc1_.findChildByName("name").caption = "${help.cfh.reason." + _loc2_.name + "}";
            _loc1_.name = _loc2_.name;
            _loc1_.addEventListener("WME_CLICK",populateTopicsEvent);
            _SafeStr_5000.addListItem(_loc1_);
         }
      }
      
      private function populateTopicsEvent(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_1728 = param1.target;
         populateTopics(_loc2_.name);
         _SafeStr_6703 = _loc2_.name;
      }
      
      private function populateTopics(param1:String) : Boolean
      {
         var _loc5_:* = undefined;
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_1828 = null;
         var _loc2_:ITextWindow = null;
         for each(var _loc7_ in _habboHelp.callForHelpCategories)
         {
            if(_loc7_.name == param1)
            {
               _loc5_ = _loc7_.topics;
               break;
            }
         }
         if(_loc5_ && _loc5_.length > 0)
         {
            _SafeStr_5000.destroyListItems();
            _loc3_ = int(_SafeStr_5000.height);
            _SafeStr_5000.height = 0;
            _SafeStr_5000.height = _loc3_;
            for each(var _loc6_ in _loc5_)
            {
               _loc4_ = _SafeStr_7892.clone() as _SafeCls_1828;
               _habboHelp.localization.registerParameter("help.cfh.topic." + _loc6_.id,"name",_reportedUserName);
               _loc2_ = _loc4_.findChildByName("name") as ITextWindow;
               _loc2_.caption = "${help.cfh.topic." + _loc6_.id + "}";
               if(_loc2_.height < _loc2_.textHeight)
               {
                  _loc2_.height = _loc2_.textHeight + 5;
               }
               if(_loc4_.height < _loc2_.height + _loc2_.y * 2 + 5)
               {
                  _loc4_.height = _loc2_.height + _loc2_.y * 2 + 5;
               }
               _loc4_.name = _loc6_.name;
               _loc4_.addEventListener("WME_CLICK",onReportTopic);
               _SafeStr_5000.addListItem(_loc4_);
            }
            _SafeStr_5474 = "topic_container";
            updateBackButtonVisibility();
            return true;
         }
         return false;
      }
      
      private function populateChatMessage() : void
      {
         var _loc1_:_SafeCls_1828 = null;
         var _loc2_:ITextLinkWindow = null;
         var _loc3_:_SafeCls_1857 = null;
         _SafeStr_6051.removeListItems();
         _habboHelp.chatRegistry.holdPurges = true;
         var _loc4_:Vector.<ChatRegistryItem> = _habboHelp.reportedUserId > 0 ? _habboHelp.chatRegistry.getItemsByUser(_habboHelp.reportedUserId) : _habboHelp.chatRegistry.getItems();
         _SafeCls_51.log("Found chat items: " + _loc4_.length + " from user:" + _habboHelp.reportedUserId);
         for each(var _loc5_ in _loc4_)
         {
            if(_loc5_.userId != _habboHelp.ownUserId)
            {
               _loc1_ = _SafeStr_8387.clone() as _SafeCls_1828;
               _loc2_ = _loc1_.findChildByName("chat_text") as ITextLinkWindow;
               _loc2_.caption = _loc5_.text;
               if(_loc2_.height < _loc2_.textHeight)
               {
                  _loc2_.height = _loc2_.textHeight + 5;
               }
               if(_loc1_.height < _loc2_.height + _loc2_.y * 2)
               {
                  _loc1_.height = _loc2_.height + _loc2_.y * 2;
               }
               _loc1_.id = _loc5_.index;
               _loc1_.procedure = onChatEntryEvent;
               _loc3_ = _loc1_.findChildByName("chat_check") as _SafeCls_1857;
               _loc3_.isSelected = _loc5_.selected;
               _SafeStr_6051.addListItem(_loc1_);
            }
         }
      }
      
      private function deselectChatEntries() : void
      {
         for each(var _loc2_ in _habboHelp.instantMessageRegistry.getItems())
         {
            for each(var _loc3_ in _loc2_)
            {
               _loc3_.selected = false;
            }
         }
         for each(var _loc1_ in _habboHelp.chatRegistry.getItems())
         {
            _loc1_.selected = false;
         }
      }
      
      private function onChatEntryEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_1857 = null;
         var _loc5_:ChatRegistryItem = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = param2.id;
            if(param2 is ITextLinkWindow)
            {
               _loc3_ = param2.parent.id;
               _loc4_ = (param2.parent as _SafeCls_1828).findChildByName("chat_check") as _SafeCls_1857;
            }
            if(param2 is _SafeCls_1857)
            {
               _loc3_ = param2.parent.id;
               _loc4_ = param2 as _SafeCls_1857;
            }
            _loc5_ = _habboHelp.chatRegistry.getItem(_loc3_);
            if(!_loc5_)
            {
               return;
            }
            if(!_loc5_.selected && _loc5_.roomId != _habboHelp.reportedRoomId)
            {
               _habboHelp.reportedRoomId = _loc5_.roomId;
            }
            _loc5_.selected = !_loc5_.selected;
            _loc4_.isSelected = _loc5_.selected;
         }
      }
      
      private function populateInstantMessages() : void
      {
         var _loc1_:_SafeCls_1828 = null;
         var _loc2_:_SafeCls_1857 = null;
         _SafeStr_6051.removeListItems();
         _habboHelp.instantMessageRegistry.holdPurges = true;
         var _loc3_:Vector.<InstantMessageRegistryItem> = _habboHelp.instantMessageRegistry.getItemsByUser(_habboHelp.reportedUserId);
         for each(var _loc4_ in _loc3_)
         {
            _loc1_ = _SafeStr_8387.clone() as _SafeCls_1828;
            _loc1_.findChildByName("chat_text").caption = _loc4_.text;
            _loc1_.id = _loc4_.index;
            _loc1_.procedure = onInstantMessageEntryEvent;
            _loc2_ = _loc1_.findChildByName("chat_check") as _SafeCls_1857;
            _loc2_.isSelected = _loc4_.selected;
            _SafeStr_6051.addListItem(_loc1_);
         }
      }
      
      private function onInstantMessageEntryEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_1857 = null;
         var _loc5_:InstantMessageRegistryItem = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = param2.id;
            if(param2 is ITextLinkWindow)
            {
               _loc3_ = param2.parent.id;
               _loc4_ = (param2.parent as _SafeCls_1828).findChildByName("chat_check") as _SafeCls_1857;
            }
            else if(param2 is _SafeCls_1857)
            {
               _loc3_ = param2.parent.id;
               _loc4_ = param2 as _SafeCls_1857;
            }
            _loc5_ = _habboHelp.instantMessageRegistry.getItem(_habboHelp.reportedUserId,_loc3_);
            if(_loc5_)
            {
               _loc5_.selected = !_loc5_.selected;
               _loc4_.isSelected = _loc5_.selected;
            }
         }
      }
      
      private function onReportTopic(param1:_SafeCls_1884 = null) : void
      {
         if(_SafeStr_5179 == null)
         {
            openWindow();
         }
         _SafeStr_5153 = getTopic(param1.target.name);
         showContainer("message_container");
      }
      
      private function isNotNeededToSelectUser() : Boolean
      {
         return _SafeStr_5400 == 4 || _SafeStr_5400 == 7 || _SafeStr_5400 == 8;
      }
      
      private function showReasons(param1:int) : Boolean
      {
         if(isNotNeededToSelectUser() || verifyUserSelected())
         {
            showContainer("reason_container");
            if(param1 == 4)
            {
               populateRoomReportButton();
            }
            else
            {
               populateReasons();
            }
            return true;
         }
         return false;
      }
      
      private function userChatLinesAvailable() : Boolean
      {
         populateUsers();
         if(_habboHelp.reportedUserId <= 0)
         {
            _habboHelp.windowManager.alertWithModal("${generic.alert.title}","${help.cfh.error.no_user_data}",0,null);
            closeWindow();
            return false;
         }
         return true;
      }
      
      private function getTopic(param1:String) : _SafeCls_3685
      {
         for each(var _loc3_ in _habboHelp.callForHelpCategories)
         {
            for each(var _loc2_ in _loc3_.topics)
            {
               if(_loc2_.name == param1)
               {
                  return _loc2_;
               }
            }
         }
         return null;
      }
      
      private function updateUserData() : void
      {
         var _loc1_:UserRegistryItem = null;
         switch(_SafeStr_5400 - 4)
         {
            case 0:
               _SafeStr_4550.findChildByName("reported_user_avatar").visible = false;
               _SafeStr_4550.findChildByName("user_info_title").visible = false;
               _SafeStr_4550.findChildByName("reported_user_name").caption = _habboHelp.callForHelpManager.reportedRoomName;
               break;
            case 3:
            case 4:
               _SafeStr_4550.findChildByName("reported_user_avatar").visible = false;
               _SafeStr_4550.findChildByName("user_info_title").visible = false;
               _SafeStr_4550.findChildByName("reported_user_name").visible = false;
               break;
            default:
               if(_habboHelp.reportedUserId > 0)
               {
                  _loc1_ = _habboHelp.userRegistry.getEntry(_habboHelp.reportedUserId);
                  if(_loc1_)
                  {
                     _reportedUserName = _loc1_.userName;
                     _SafeCls_2592(_SafeCls_2270(_SafeStr_4550.findChildByName("reported_user_avatar")).widget).figure = _loc1_.figure;
                  }
                  else
                  {
                     _SafeStr_4550.findChildByName("reported_user_avatar").visible = false;
                     _reportedUserName = _habboHelp.reportedUserName;
                  }
                  _SafeStr_4550.findChildByName("reported_user_name").caption = _reportedUserName;
               }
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
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1993 = "_-TN"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2540 = "_-J1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2702 = "_-F2C"
 * @identifier _SafeCls_3410 = "_-gD"
 * @identifier _SafeCls_3451 = "_-h1k"
 * @identifier _SafeCls_3685 = "_-g5"
 * @identifier _SafeCls_3708 = "_-H2R"
 * @identifier _SafeCls_3732 = "_-31K"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_1872 = "_-65"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_5000 = "_-j1t"
 * @identifier _SafeStr_5153 = "_-x1B"
 * @identifier _SafeStr_5179 = "_-n1F"
 * @identifier _SafeStr_5400 = "_-f19"
 * @identifier _SafeStr_5474 = "_-3o"
 * @identifier _SafeStr_5626 = "_-oI"
 * @identifier _SafeStr_6051 = "_-g1Q"
 * @identifier _SafeStr_6064 = "_-X1T"
 * @identifier _SafeStr_6703 = "_-xx"
 * @identifier _SafeStr_7892 = "_-S2P"
 * @identifier _SafeStr_8387 = "_-L1w"
 * @identifier _SafeStr_9345 = "_-q9"
 * @identifier _SafeStr_9413 = "_-C1o"
 * @identifier _SafeStr_10601 = "_-02p"
 */
