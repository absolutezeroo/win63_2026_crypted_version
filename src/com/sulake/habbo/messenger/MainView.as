package com.sulake.habbo.messenger
{
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_1727._SafeCls_3196;
   import _SafePkg_1727._SafeCls_3478;
   import _SafePkg_1727._SafeCls_2497;
   import _SafePkg_1727._SafeCls_2591;
   import _SafePkg_1789._SafeCls_1949;
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_1764._SafeCls_3273;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_3789;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendlist._SafeCls_1760;
   import com.sulake.habbo.messenger.habbicons.MessengerHabbiconPicker;
   import com.sulake.habbo.window.widgets.IIlluminaChatBubbleWidget;
   import com.sulake.habbo.window.widgets.IIlluminaInputHandler;
   import com.sulake.habbo.window.widgets.IIlluminaInputWidget;
   import com.sulake.habbo.window.widgets._SafeCls_2676;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.getTimer;
   
   public class MainView implements _SafeCls_47, IIlluminaInputHandler
   {
      
      private static const HIDDEN:String = "HIDDEN";
      
      private static const NO_CONVERSATION:int = -1;
      
      private static const NOTIFICATION_ICON_WIDTH:int = 55;
      
      private static const SCROLL_TRIGGER_HEIGHT:int = 150;
      
      private static const COMBINE_MESSAGING_THRESHOLD:int = 600000;
      
      private static const _SafeStr_10982:int = 4;
      
      private static const CHAT_ITEM_RENDER_MAX_BUNDLE_SIZE:int = 3;
      
      private static const CHAT_ITEM_RENDER_MAX_MESSAGES_SIZE:int = 7;
      
      private static const CHAT_ITEM_INITIAL_MULTIPLIER:int = 3;
      
      private static const _SafeStr_10477:int = 40;
      
      private static const _SafeStr_10805:int = 4000;
      
      private static const ERROR_MESSAGES:Dictionary = new Dictionary();
      
      ERROR_MESSAGES[3] = "${messenger.error.receivermuted}";
      ERROR_MESSAGES[4] = "${messenger.error.sendermuted}";
      ERROR_MESSAGES[5] = "${messenger.error.offline}";
      ERROR_MESSAGES[6] = "${messenger.error.notfriend}";
      ERROR_MESSAGES[7] = "${messenger.error.busy}";
      ERROR_MESSAGES[8] = "${messenger.error.receiverhasnochat}";
      ERROR_MESSAGES[9] = "${messenger.error.senderhasnochat}";
      ERROR_MESSAGES[10] = "${messenger.error.offline_failed}";
      ERROR_MESSAGES[11] = "${messenger.error.not_group_member}";
      ERROR_MESSAGES[12] = "${messenger.error.not_group_admin}";
      ERROR_MESSAGES[13] = "${messenger.error.sender_im_unavailable}";
      ERROR_MESSAGES[14] = "${messenger.error.recipient_im_unavailable}";
      
      private var _messenger:HabboMessenger;
      
      private var _SafeStr_5010:_SafeCls_1828;
      
      private var _frame:_SafeCls_1828;
      
      private var _SafeStr_4658:IItemListWindow;
      
      private var _SafeStr_5142:_SafeCls_1828;
      
      private var _SafeStr_5335:int;
      
      private var _SafeStr_6516:Boolean;
      
      private var _chatEntries:Dictionary = new Dictionary();
      
      private var _SafeStr_4622:int = -1;
      
      private var _SafeStr_6394:_SafeCls_1828;
      
      private var _SafeStr_6401:_SafeCls_2270;
      
      private var _SafeStr_6736:_SafeCls_1828;
      
      private var _SafeStr_6476:_SafeCls_1828;
      
      private var _SafeStr_6680:_SafeCls_1828;
      
      private var _SafeStr_5989:Boolean;
      
      private var _SafeStr_4825:MessengerHabbiconPicker;
      
      private var _SafeStr_9566:Boolean = false;
      
      private var _SafeStr_6222:int = 1;
      
      private var _awaitConfirmationEntries:Dictionary = new Dictionary();
      
      private var _SafeStr_5040:int;
      
      private var _historyFetchesTimestamps:Dictionary = new Dictionary();
      
      private var _SafeStr_6230:Dictionary = new Dictionary();
      
      public function MainView(param1:HabboMessenger)
      {
         super();
         _messenger = param1;
         _SafeStr_5010 = _messenger.getXmlWindow("messenger") as _SafeCls_1828;
         _frame = _SafeStr_5010.getChildByName("frame") as _SafeCls_1828;
         _SafeStr_5010.visible = false;
         _SafeStr_5010.procedure = messengerWindowProcedure;
         _SafeCls_3789(_frame.findChildByName("header_button_close")).style = 102;
         _SafeStr_5142 = _frame.findChildByName("avatar_list") as _SafeCls_1828;
         _SafeStr_6394 = _SafeStr_5142.getChildAt(0) as _SafeCls_1828;
         _SafeStr_5142.removeChild(_SafeStr_6394);
         _SafeStr_5335 = 0;
         _SafeStr_4658 = _frame.findChildByName("conversation") as IItemListWindow;
         _SafeStr_6401 = _SafeStr_4658.getListItemByName("msg_normal") as _SafeCls_2270;
         _SafeStr_6736 = _SafeStr_4658.getListItemByName("msg_notification") as _SafeCls_1828;
         _SafeStr_6476 = _SafeStr_4658.getListItemByName("msg_invitation") as _SafeCls_1828;
         _SafeStr_6680 = _SafeStr_4658.getListItemByName("msg_info") as _SafeCls_1828;
         _SafeStr_4658.removeListItems();
         _SafeStr_5040 = -1;
         IIlluminaInputWidget(_SafeCls_2270(_frame.findChildByName("input_widget")).widget).submitHandler = this;
      }
      
      private static function avatarVisible(param1:_SafeCls_1728) : Boolean
      {
         return param1 != null && param1.tags.indexOf("HIDDEN") < 0;
      }
      
      private static function setAvatarVisibilityTag(param1:_SafeCls_1728, param2:Boolean) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:Boolean = avatarVisible(param1);
         if(_loc3_ && !param2)
         {
            param1.tags.push("HIDDEN");
         }
         else if(!_loc3_ && param2)
         {
            param1.tags.splice(param1.tags.indexOf("HIDDEN"),1);
         }
      }
      
      private static function escapeExternalKeys(param1:String) : String
      {
         if(param1.search("\\${") == 0)
         {
            return " " + param1;
         }
         return param1;
      }
      
      private static function isWindowInTree(param1:_SafeCls_1728, param2:_SafeCls_1728) : Boolean
      {
         while(param1 != null)
         {
            if(param1 == param2)
            {
               return true;
            }
            param1 = param1.parent;
         }
         return false;
      }
      
      public function dispose() : void
      {
         if(!disposed)
         {
            _SafeStr_4658 = null;
            _SafeStr_5142 = null;
            if(_SafeStr_4825 != null)
            {
               _SafeStr_4825.dispose();
               _SafeStr_4825 = null;
            }
            if(_SafeStr_5010 != null)
            {
               _SafeStr_5010.dispose();
               _SafeStr_5010 = null;
               _frame = null;
            }
            if(_SafeStr_6401 != null)
            {
               _SafeStr_6401.dispose();
               _SafeStr_6401 = null;
            }
            if(_SafeStr_6736 != null)
            {
               _SafeStr_6736.dispose();
               _SafeStr_6736 = null;
            }
            if(_SafeStr_6476 != null)
            {
               _SafeStr_6476.dispose();
               _SafeStr_6476 = null;
            }
            if(_SafeStr_6680 != null)
            {
               _SafeStr_6680.dispose();
               _SafeStr_6680 = null;
            }
            if(_SafeStr_6394 != null)
            {
               _SafeStr_6394.dispose();
               _SafeStr_6394 = null;
            }
            _chatEntries = null;
            _messenger = null;
            _awaitConfirmationEntries = null;
            _historyFetchesTimestamps = null;
            _SafeStr_6230 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _messenger == null;
      }
      
      public function get isOpen() : Boolean
      {
         return _SafeStr_5010 != null && Boolean(_SafeStr_5010.visible);
      }
      
      public function toggle() : void
      {
         if(isOpen)
         {
            hide();
         }
         else
         {
            show();
         }
      }
      
      public function show(param1:Boolean = false) : void
      {
         if(param1 || visibleAvatarCount > 0)
         {
            _SafeStr_5010.visible = true;
            _SafeStr_5010.activate();
         }
         if(_SafeStr_4622 != -1)
         {
            setChatIndicatorVisibility(_SafeStr_4622,false);
         }
      }
      
      public function hide() : void
      {
         hideHabbiconPicker();
         _SafeStr_5010.visible = false;
      }
      
      public function hideTransientSelectors() : void
      {
         hideHabbiconPicker();
      }
      
      public function startConversation(param1:int, param2:Boolean = true, param3:ChatEntry = null) : void
      {
         var _loc6_:_SafeCls_1760 = null;
         var _loc9_:_SafeCls_1828 = null;
         var _loc5_:_SafeCls_2270 = null;
         var _loc8_:_SafeCls_2270 = null;
         var _loc7_:_SafeCls_2592 = null;
         var _loc4_:_SafeCls_2654 = null;
         if(!(param1 in _chatEntries))
         {
            _chatEntries[param1] = [];
            if(!_SafeStr_9566)
            {
               recordNotificationMessage(param1,"${messenger.moderationinfo}");
               _SafeStr_9566 = true;
            }
            _loc6_ = _messenger.getFriend(param1,param3);
            if(!_loc6_)
            {
               ErrorReportStorage.addDebugData("Messenger Mainview","User got start conversation request from nonexistent friend, id: " + param1);
               return;
            }
            if(!_loc6_.online)
            {
               recordNotificationMessage(param1,"${messenger.notification.persisted_messages}");
            }
            _loc9_ = _SafeStr_6394.clone() as _SafeCls_1828;
            setAvatarVisibilityTag(_loc9_,true);
            _loc9_.blend = 0;
            _loc9_.id = param1;
            if(param1 < 0)
            {
               _loc9_.name = String(param1);
            }
            _loc5_ = _loc9_.findChildByName("avatar_image") as _SafeCls_2270;
            _loc8_ = _loc9_.findChildByName("group_badge_image") as _SafeCls_2270;
            if(_loc6_.id > 0)
            {
               _loc7_ = _loc5_.widget as _SafeCls_2592;
               if(_loc6_ != null)
               {
                  _loc7_.figure = _loc6_.figure;
               }
               _loc8_.visible = false;
               _loc5_.visible = true;
            }
            else
            {
               _loc4_ = _loc8_.widget as _SafeCls_2654;
               _loc4_.badgeId = _loc6_.figure;
               _loc4_.groupId = _loc6_.id;
               _loc8_.visible = true;
               _loc5_.visible = false;
            }
            IRegionWindow(_loc9_.findChildByName("avatar_click_region")).toolTipCaption = _loc6_.name;
            _SafeStr_5142.addChild(_loc9_);
            refreshAvatarList();
         }
         if(param2 || !isOpen)
         {
            selectConversation(param1);
         }
         refreshChatCount(param2);
      }
      
      public function addConsoleMessage(param1:int, param2:int, param3:String, param4:int, param5:int, param6:String, param7:int, param8:int, param9:String, param10:String) : void
      {
         var _loc11_:_SafeCls_2676 = createBubbleMessage(param2,param3,param4);
         if(param7 > 0)
         {
            onConfirmOwnChatMessage(param6,_loc11_,param7);
         }
         else
         {
            recordChatMessage(param1,_loc11_,true,param5,param8,param9,param10,param6);
         }
      }
      
      public function addRoomInvite(param1:int, param2:String) : void
      {
         recordInvitationMessage(param1,_messenger.getText("messenger.invitation") + " " + param2,true);
      }
      
      public function setFollowingAllowed(param1:int, param2:Boolean) : void
      {
         if(param1 == _SafeStr_4622)
         {
            refreshButtons();
         }
      }
      
      public function onInstantMessageError(param1:int, param2:int, param3:String) : void
      {
         var _loc5_:String = null;
         var _loc4_:RegExp = null;
         if(param2 in ERROR_MESSAGES)
         {
            if(param3.length > 0)
            {
               _loc5_ = ERROR_MESSAGES[param2];
               _loc4_ = /[${}]/g;
               _loc5_ = _loc5_.replace(_loc4_,"");
               recordNotificationMessage(param1,_messenger.getText(_loc5_) + ": " + param3);
            }
            else
            {
               recordNotificationMessage(param1,ERROR_MESSAGES[param2]);
            }
         }
      }
      
      public function setOnlineStatus(param1:int, param2:Boolean) : void
      {
         if(param1 in _chatEntries)
         {
            recordInfoMessage(param1,param2 ? "${messenger.notification.online}" : "${messenger.notification.offline}");
         }
      }
      
      private function selectConversation(param1:int) : void
      {
         _SafeStr_4622 = param1;
         setAvatarVisibilityTag(getAvatarWrapper(param1),true);
         setChatIndicatorVisibility(param1,false);
         refreshConversationList();
         refreshAvatarList();
         var _loc3_:_SafeCls_1760 = _messenger.getFriend(_SafeStr_4622);
         var _loc2_:String = _loc3_ != null ? _loc3_.name : "";
         _frame.findChildByName("separator_label").visible = _SafeStr_4622 < 0 || _loc3_ != null;
         _messenger.localization.registerParameter("messenger.window.separator","friend_name",_loc2_);
         _messenger.localization.registerParameter("messenger.window.input.default","friend_name",_loc2_);
         _frame.invalidate();
      }
      
      public function hideConversation(param1:int) : void
      {
         var _loc2_:_SafeCls_1728 = getAvatarWrapper(param1);
         if(_loc2_ != null)
         {
            setAvatarVisibilityTag(_loc2_,false);
         }
         if(visibleAvatarCount == 0)
         {
            selectConversation(-1);
            hide();
         }
         else
         {
            for each(_loc2_ in _SafeStr_5142.iterator)
            {
               if(avatarVisible(_loc2_))
               {
                  _SafeStr_5335 = 0;
                  selectConversation(_loc2_.id);
                  break;
               }
            }
         }
         refreshChatCount();
      }
      
      private function refreshChatCount(param1:Boolean = false) : void
      {
         _messenger.localization.registerParameter("messenger.window.title","open_chat_count",visibleAvatarCount.toString());
         _messenger.conversationCountUpdated(visibleAvatarCount,hasUnreadChat && !param1);
      }
      
      private function createBubbleMessage(param1:int, param2:String, param3:int) : _SafeCls_2676
      {
         return param1 == 1 ? _SafeCls_2676.habbicon(param3) : _SafeCls_2676.text(param2);
      }
      
      private function recordChatMessage(param1:int, param2:_SafeCls_2676, param3:Boolean, param4:int, param5:int, param6:String, param7:String, param8:String = "", param9:int = 0) : void
      {
         var _loc10_:ChatEntry = null;
         if(param3)
         {
            recordChatEntry(param1,new ChatEntry(2,param1,param2,param4,param5,param6,param7,param8),true);
         }
         else
         {
            _loc10_ = new ChatEntry(1,param1,param2,param4,param5,param6,param7,param8,param9);
            if(param9 > 0)
            {
               _awaitConfirmationEntries[param9] = _loc10_;
            }
            recordChatEntry(param1,_loc10_);
         }
      }
      
      private function onConfirmOwnChatMessage(param1:String, param2:_SafeCls_2676, param3:int) : void
      {
         var _loc4_:int = 0;
         var _loc8_:Boolean = false;
         var _loc7_:int = 0;
         var _loc10_:_SafeCls_2270 = null;
         var _loc6_:IIlluminaChatBubbleWidget = null;
         var _loc9_:int = 0;
         var _loc5_:ChatEntry = _awaitConfirmationEntries[param3];
         if(_loc5_ != null)
         {
            _loc5_.isConfirmed(param2,param1);
            _SafeStr_6230[param1] = true;
            _loc4_ = _SafeStr_4658.numListItems;
            _loc8_ = false;
            _loc7_ = 0;
            while(_loc7_ < _loc4_ && !_loc8_)
            {
               _loc10_ = _SafeStr_4658.getListItemAt(_loc7_) as _SafeCls_2270;
               if(_loc10_ != null)
               {
                  _loc6_ = _loc10_.widget as IIlluminaChatBubbleWidget;
                  if(_loc6_ != null)
                  {
                     _loc9_ = 0;
                     while(_loc9_ < _loc6_.numMessages)
                     {
                        if(_loc6_.getAwaitingConfirmationId(_loc9_) == param3)
                        {
                           _loc6_.clearAwaitingConfirmationId(_loc9_);
                           _loc6_.setMessage(_loc9_,param2);
                           _loc8_ = true;
                           break;
                        }
                        _loc9_ += 1;
                     }
                  }
               }
               _loc7_ += 1;
            }
            delete _awaitConfirmationEntries[param3];
         }
      }
      
      private function recordNotificationMessage(param1:int, param2:String) : void
      {
         recordChatEntry(param1,new ChatEntry(3,0,_SafeCls_2676.text(param2),0));
      }
      
      private function recordInfoMessage(param1:int, param2:String, param3:Boolean = false) : void
      {
         recordChatEntry(param1,new ChatEntry(4,0,_SafeCls_2676.text(param2),0),param3);
      }
      
      private function recordInvitationMessage(param1:int, param2:String, param3:Boolean = false) : void
      {
         recordChatEntry(param1,new ChatEntry(5,0,_SafeCls_2676.text(param2),0),param3);
      }
      
      private function recordChatEntry(param1:int, param2:ChatEntry, param3:Boolean = false) : void
      {
         if(_messenger == null)
         {
            return;
         }
         if(param2.messageId != "")
         {
            if(param2.messageId in _SafeStr_6230)
            {
               return;
            }
            _SafeStr_6230[param2.messageId] = true;
         }
         if(!(param1 in _chatEntries))
         {
            if(param1 <= 0)
            {
               return;
            }
            startConversation(param1,false,param2.type == 2 ? param2 : null);
         }
         var _loc5_:Array = _chatEntries[param1];
         var _loc6_:ChatEntry = _loc5_.length > 0 ? _loc5_[_loc5_.length - 1] : null;
         _loc5_.push(param2);
         var _loc4_:_SafeCls_1828 = getAvatarWrapper(param1);
         if(_loc4_ != null)
         {
            setAvatarVisibilityTag(_loc4_,true);
            refreshAvatarList();
         }
         if(param1 == _SafeStr_4622)
         {
            addToConversationAndCombine(param2,_loc6_);
            _SafeStr_4658.arrangeListItems();
            _SafeStr_4658.scrollV = 1;
            if(!isOpen && param3)
            {
               setChatIndicatorVisibility(param1,true);
            }
         }
         else
         {
            if(param3)
            {
               setChatIndicatorVisibility(param1,true);
            }
            if(visibleAvatarCount == 1)
            {
               selectConversation(param1);
            }
         }
         refreshChatCount();
      }
      
      private function shouldCombineWithPreviousEntry(param1:int, param2:ChatEntry, param3:ChatEntry) : Boolean
      {
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Array = _chatEntries[param1];
         if(_loc6_.length > 0)
         {
            param3.sentTimeStamp();
            if(param1 > 0)
            {
               if(param2.type == param3.type && (param2.type == 1 || param2.type == 2) && param2.sentTimeStamp() < param3.sentTimeStamp() + 600000)
               {
                  _loc5_ = true;
               }
            }
            else
            {
               _loc4_ = param2.type == 2 && param3.senderId == param2.senderId;
               if(param2.type == param3.type && (param2.type == 1 || _loc4_) && param2.sentTimeStamp() < param3.sentTimeStamp() + 600000)
               {
                  _loc5_ = true;
               }
            }
         }
         return _loc5_;
      }
      
      private function getAvatarWrapper(param1:int) : _SafeCls_1828
      {
         return _SafeStr_5142.getChildByID(param1) as _SafeCls_1828;
      }
      
      private function setChatIndicatorVisibility(param1:int, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_1828 = getAvatarWrapper(param1);
         if(_loc3_ != null)
         {
            _loc3_.findChildByName("chat_indicator").visible = param2;
         }
      }
      
      private function createChatItem(param1:ChatEntry, param2:Boolean = false) : _SafeCls_1728
      {
         var _loc9_:_SafeCls_2270 = null;
         var _loc5_:IIlluminaChatBubbleWidget = null;
         var _loc11_:_SafeCls_1828 = null;
         var _loc10_:_SafeCls_1728 = null;
         var _loc4_:_SafeCls_1828 = null;
         var _loc6_:_SafeCls_1828 = null;
         var _loc3_:Boolean = false;
         var _loc7_:_SafeCls_1760 = null;
         switch(param1.type - 1)
         {
            case 0:
               _loc9_ = _SafeStr_6401.clone() as _SafeCls_2270;
               _loc9_.width = conversationItemWidth;
               _loc5_ = _loc9_.widget as IIlluminaChatBubbleWidget;
               _loc5_.flipped = false;
               _loc5_.appendMessage(param1.message,false,param1.awaitConfirmationId);
               _loc5_.timeStamp = param1.sentTimeStamp();
               _loc5_.figure = _messenger.sessionDataManager.figure;
               _loc5_.userName = _messenger.sessionDataManager.userName;
               _loc7_ = _messenger.getFriend(_SafeStr_4622);
               if(!param2 && _loc7_ != null && !_loc7_.online && (_loc7_.persistedMessageUser || _loc7_.pocketHabboUser))
               {
                  _loc5_.friendOnlineStatus = false;
               }
               return _loc9_;
            case 1:
               _loc9_ = _SafeStr_6401.clone() as _SafeCls_2270;
               _loc9_.width = conversationItemWidth;
               _loc5_ = _loc9_.widget as IIlluminaChatBubbleWidget;
               _loc5_.flipped = true;
               _loc5_.appendMessage(param1.message);
               _loc5_.timeStamp = param1.sentTimeStamp();
               for each(var _loc8_ in _SafeStr_5142.iterator)
               {
                  _loc3_ = _loc8_ != null && _loc8_.id == _SafeStr_4622;
                  if(!_loc3_ && _loc8_ != null && _SafeStr_4622 < 0)
                  {
                     _loc3_ = Number(_loc8_.name) == _SafeStr_4622;
                  }
                  if(_loc3_)
                  {
                     _loc5_.figure = param1.senderFigure;
                     _loc5_.userId = param1.senderId;
                     _loc5_.userName = param1.senderName;
                     break;
                  }
               }
               return _loc9_;
            case 2:
               _loc4_ = _SafeStr_6736.clone() as _SafeCls_1828;
               _loc4_.findChildByName("content").width = conversationItemWidth - 55;
               _loc4_.findChildByName("content").caption = param1.messageText;
               return _loc4_;
            case 3:
               _loc11_ = _SafeStr_6680.clone() as _SafeCls_1828;
               _loc10_ = _loc11_.findChildByName("content");
               _loc10_.limits.minWidth = conversationItemWidth;
               _loc10_.limits.maxWidth = conversationItemWidth;
               _loc10_.caption = param1.messageText;
               return _loc11_;
            case 4:
               _loc6_ = _SafeStr_6476.clone() as _SafeCls_1828;
               _loc6_.findChildByName("content").width = conversationItemWidth - 55;
               _loc6_.findChildByName("content").caption = param1.messageText;
               return _loc6_;
            default:
               return null;
         }
      }
      
      private function appendChatEntry(param1:ChatEntry) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1728 = createChatItem(param1);
         _SafeStr_4658.addListItem(_loc2_);
         return _loc2_;
      }
      
      private function adjustListItemWidths() : void
      {
         var _loc1_:int = 0;
         var _loc2_:_SafeCls_1728 = null;
         var _loc3_:_SafeCls_1728 = null;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_4658.numListItems)
         {
            _loc2_ = _SafeStr_4658.getListItemAt(_loc1_);
            switch(_loc2_.name)
            {
               case "msg_notification":
                  _SafeCls_1828(_loc2_).findChildByName("content").width = conversationItemWidth - 55;
                  break;
               case "msg_info":
                  _loc3_ = _SafeCls_1828(_loc2_).findChildByName("content");
                  _loc3_.limits.minWidth = conversationItemWidth;
                  _loc3_.limits.maxWidth = conversationItemWidth;
                  break;
               case "msg_normal":
            }
            _loc2_.width = conversationItemWidth;
            _loc1_++;
         }
         _SafeStr_4658.arrangeListItems();
         _frame.invalidate();
      }
      
      private function get conversationItemWidth() : int
      {
         return _frame.width - 27;
      }
      
      private function refreshButtons() : void
      {
         IItemListWindow(_frame.findChildByName("button_strip")).arrangeListItems();
      }
      
      public function loadMessageHistory(param1:int, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc7_:ChatEntry = null;
         var _loc5_:Array = [];
         var _loc3_:int = _messenger.sessionDataManager.userId;
         for each(var _loc6_ in param2)
         {
            if(!(_loc6_.messageId in _SafeStr_6230))
            {
               _loc4_ = _loc6_.senderId;
               _loc7_ = new ChatEntry(_loc4_ == _loc3_ ? 1 : 2,param1,createBubbleMessage(_loc6_.messageType,_loc6_.message,_loc6_.habbiconId),_loc6_.secondsSinceSent,_loc4_,_loc6_.senderName,_loc6_.senderFigure,_loc6_.messageId);
               _loc5_.push(_loc7_);
            }
         }
         if(_loc5_.length == 0)
         {
            return;
         }
         var _loc8_:Array = _chatEntries[param1];
         if(_loc8_ == null)
         {
            _loc8_ = [];
            _chatEntries[param1] = _loc8_;
         }
         _chatEntries[param1] = _loc5_.concat(_loc8_);
         if(param1 == _SafeStr_4622)
         {
            if(_SafeStr_5040 != -1)
            {
               _SafeStr_5040 += _loc5_.length;
            }
            addMissingChatEntries();
         }
      }
      
      private function requestHistory(param1:int) : void
      {
         var _loc4_:Object = null;
         var _loc2_:Array = _chatEntries[param1];
         if(_loc2_ == null)
         {
            return;
         }
         var _loc5_:String = "";
         if(_loc2_.length > 0)
         {
            _loc5_ = _loc2_[0].messageId;
         }
         var _loc3_:int = getTimer();
         if(param1 in _historyFetchesTimestamps)
         {
            _loc4_ = _historyFetchesTimestamps[param1];
            if(_loc4_.messageId == _loc5_ && _loc4_.time + 4000 > _loc3_)
            {
               return;
            }
         }
         _historyFetchesTimestamps[param1] = {
            "messageId":_loc5_,
            "time":_loc3_
         };
         _messenger.send(new _SafeCls_3478(param1,_loc5_));
      }
      
      private function refreshConversationList() : void
      {
         _SafeStr_5989 = true;
         _SafeStr_4658.destroyListItems();
         _SafeStr_5040 = -1;
         scrollBack(true);
         _SafeStr_4658.arrangeListItems();
         _SafeStr_4658.scrollV = 1;
         _SafeStr_5989 = false;
      }
      
      private function addToConversationAndCombine(param1:ChatEntry, param2:ChatEntry, param3:Boolean = false) : Boolean
      {
         var _loc5_:int = 0;
         var _loc7_:_SafeCls_2270 = null;
         var _loc4_:IIlluminaChatBubbleWidget = null;
         var _loc6_:Boolean = false;
         if(param2 != null && shouldCombineWithPreviousEntry(_SafeStr_4622,param1,param2))
         {
            _loc5_ = param3 ? 0 : _SafeStr_4658.numListItems - 1;
            if(_loc5_ >= 0)
            {
               _loc7_ = _SafeStr_4658.getListItemAt(_loc5_) as _SafeCls_2270;
               if(_loc7_ != null)
               {
                  _loc4_ = _loc7_.widget as IIlluminaChatBubbleWidget;
                  if(_loc4_ != null)
                  {
                     _loc4_.appendMessage(param1.message,param3,param1.awaitConfirmationId);
                     if(!param3)
                     {
                        _loc4_.timeStamp = param1.sentTimeStamp();
                     }
                     _loc6_ = true;
                  }
               }
            }
         }
         if(!_loc6_)
         {
            if(param3)
            {
               _SafeStr_4658.addListItemAt(createChatItem(param1,true),0);
            }
            else
            {
               appendChatEntry(param1);
            }
         }
         return _loc6_;
      }
      
      private function addMissingChatEntries() : void
      {
         if(-_SafeStr_4658.scrollableRegion.y > 150)
         {
            return;
         }
         _SafeStr_5989 = true;
         var _loc1_:Number = Number(_SafeStr_4658.scrollV);
         var _loc2_:int = int(_SafeStr_4658.scrollableRegion.height);
         scrollBack();
         _SafeStr_4658.arrangeListItems();
         _SafeStr_4658.scrollV = _loc2_ <= _SafeStr_4658.height ? 1 : 1 - _loc2_ * (1 - _loc1_) / _SafeStr_4658.scrollableRegion.height;
         _SafeStr_5989 = false;
      }
      
      private function scrollBack(param1:Boolean = false) : void
      {
         var _loc7_:int = 0;
         var _loc4_:ChatEntry = null;
         var _loc2_:Array = _chatEntries[_SafeStr_4622];
         if(_loc2_ == null)
         {
            requestHistory(_SafeStr_4622);
            return;
         }
         var _loc10_:int = int(_SafeStr_5040 == -1 ? _loc2_.length : _SafeStr_5040);
         var _loc3_:int = int(param1 ? 3 : 1);
         var _loc8_:int = 0;
         var _loc9_:Boolean = false;
         var _loc6_:int = 0;
         var _loc5_:ChatEntry = _SafeStr_5040 == -1 ? null : _loc2_[_SafeStr_5040];
         _loc7_ = _loc10_ - 1;
         while(_loc7_ >= 0)
         {
            _loc4_ = _loc2_[_loc7_];
            if(_loc9_ && !shouldCombineWithPreviousEntry(_SafeStr_4622,_loc4_,_loc5_))
            {
               break;
            }
            if(!addToConversationAndCombine(_loc4_,_loc5_,true))
            {
               _loc8_ += 1;
            }
            _loc5_ = _loc4_;
            _loc6_ += 1;
            _SafeStr_5040 = _loc7_;
            if(_loc8_ >= 3 * _loc3_)
            {
               _loc9_ = true;
            }
            if(_loc6_ >= 7 * _loc3_)
            {
               break;
            }
            _loc7_--;
         }
         if(_SafeStr_5040 < 40)
         {
            requestHistory(_SafeStr_4622);
         }
      }
      
      private function refreshAvatarList() : void
      {
         var _loc1_:Boolean = false;
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         _SafeStr_6516 = false;
         for each(var _loc4_ in _SafeStr_5142.iterator)
         {
            _loc1_ = _loc4_.id == _SafeStr_4622;
            if(!_loc1_ && _loc4_.name.length > 0)
            {
               _loc1_ = Number(_loc4_.name) == _SafeStr_4622;
            }
            if(_loc1_)
            {
               setAvatarVisibilityTag(_loc4_,true);
            }
            _loc2_ = avatarVisible(_loc4_);
            if(_loc5_ < _SafeStr_5335 || !_loc2_ || _SafeStr_6516)
            {
               _loc4_.visible = false;
            }
            else if(_loc3_ + _loc4_.width > _SafeStr_5142.width)
            {
               _loc4_.visible = false;
               _SafeStr_6516 = true;
            }
            else
            {
               _loc4_.visible = true;
               _loc4_.blend = _loc1_ ? 1 : 0;
               _loc4_.x = _loc3_;
               _loc3_ += _loc4_.width;
            }
            if(_loc2_)
            {
               _loc5_++;
            }
         }
         _frame.findChildByName("avatars_scroll_left").visible = _SafeStr_5335 > 0;
         _frame.findChildByName("avatars_scroll_right").visible = _SafeStr_6516;
      }
      
      private function get visibleAvatarCount() : int
      {
         var _loc1_:int = 0;
         for each(var _loc2_ in _SafeStr_5142.iterator)
         {
            if(avatarVisible(_loc2_))
            {
               _loc1_++;
            }
         }
         return _loc1_;
      }
      
      private function get hasUnreadChat() : Boolean
      {
         var _loc1_:_SafeCls_1828 = null;
         for each(var _loc2_ in _SafeStr_5142.iterator)
         {
            if(avatarVisible(_loc2_))
            {
               _loc1_ = _SafeCls_1828(_loc2_);
               if(_loc1_ != null)
               {
                  if(_loc1_.findChildByName("chat_indicator").visible)
                  {
                     return true;
                  }
               }
            }
         }
         return false;
      }
      
      private function messengerWindowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:Boolean = false;
         switch(param1.type)
         {
            case "WE_RESIZE":
               if(param2 == _frame)
               {
                  adjustListItemWidths();
                  refreshAvatarList();
                  if(_SafeStr_4825 != null && _SafeStr_4825.visible)
                  {
                     positionHabbiconPicker();
                  }
               }
               break;
            case "WE_RELOCATED":
               if(param2.name == "_CONTAINER" && !_SafeStr_5989)
               {
                  addMissingChatEntries();
               }
               break;
            case "WME_CLICK":
               _loc3_ = true;
               switch(param2.name)
               {
                  case "avatar_click_region":
                     selectConversation(param2.parent.id);
                     break;
                  case "avatars_scroll_left":
                     if(_SafeStr_5335 > 0)
                     {
                        _SafeStr_5335 = _SafeStr_5335 - 1;
                        refreshAvatarList();
                     }
                     break;
                  case "avatars_scroll_right":
                     if(_SafeStr_6516)
                     {
                        _SafeStr_5335 = _SafeStr_5335 + 1;
                        refreshAvatarList();
                     }
                     break;
                  case "close_conversation_button":
                     hideConversation(_SafeStr_4622);
                     break;
                  case "follow_button":
                     if(_SafeStr_4622 > 0)
                     {
                        _messenger.send(new _SafeCls_3196(_SafeStr_4622));
                        _messenger.send(new _SafeCls_2175("Navigation","IM","go.im"));
                        break;
                     }
                     _messenger.followingToGroupRoom = true;
                     _messenger.send(new _SafeCls_1949(Math.abs(_SafeStr_4622),false));
                     break;
                  case "profile_button":
                     if(_SafeStr_4622 > 0)
                     {
                        _messenger.send(new _SafeCls_2154(_SafeStr_4622));
                        _messenger.trackGoogle("extendedProfile","messenger_conversation");
                        break;
                     }
                     _messenger.send(new _SafeCls_1949(Math.abs(_SafeStr_4622),true));
                     _messenger.trackGoogle("extendedProfile","messenger_conversation");
                     break;
                  case "report_button":
                     _messenger.reportUser(_SafeStr_4622);
                     break;
                  case "habbicon_button":
                     toggleHabbiconPicker();
                     _loc3_ = false;
                     break;
                  case "header_button_close":
                     hide();
               }
               if(_loc3_)
               {
                  hideHabbiconPickerIfOutside(param2);
               }
               break;
            case "WME_CLICK_AWAY":
               hideHabbiconPickerIfOutside(param1.related);
         }
      }
      
      public function onInput(param1:_SafeCls_2270, param2:String) : void
      {
         if(param2 == "")
         {
            return;
         }
         var _loc5_:int = _SafeStr_6222;
         _SafeStr_6222 += 1;
         _messenger.send(new _SafeCls_2497(_SafeStr_4622,param2,_loc5_));
         IIlluminaInputWidget(param1.widget).message = "";
         var _loc3_:Array = _chatEntries[_SafeStr_4622];
         if(_loc3_.length == 0 || _loc3_.length == 1 && ChatEntry(_loc3_[0]).type == 3)
         {
            _messenger.playSendSound();
         }
         var _loc4_:String = _messenger.sessionDataManager.figure;
         var _loc6_:String = _messenger.sessionDataManager.userName;
         var _loc7_:int = _messenger.sessionDataManager.userId;
         recordChatMessage(_SafeStr_4622,_SafeCls_2676.text(escapeExternalKeys(param2)),false,0,_loc7_,_loc6_,_loc4_,"",_loc5_);
      }
      
      private function toggleHabbiconPicker() : void
      {
         ensureHabbiconPicker();
         if(_SafeStr_4825.visible)
         {
            _SafeStr_4825.hide();
            return;
         }
         _SafeStr_4825.show();
         positionHabbiconPicker();
      }
      
      private function ensureHabbiconPicker() : void
      {
         if(_SafeStr_4825 != null)
         {
            return;
         }
         var _loc1_:_SafeCls_1828 = _messenger.getXmlWindow("messenger_habbicon_picker") as _SafeCls_1828;
         _SafeStr_5010.addChild(_loc1_);
         _SafeStr_4825 = new MessengerHabbiconPicker(_loc1_,_messenger.habbiconController,_messenger.localization,_messenger.windowManager,onHabbiconSelected);
      }
      
      private function positionHabbiconPicker() : void
      {
         var _loc3_:Rectangle = new Rectangle();
         var _loc2_:Rectangle = new Rectangle();
         var _loc1_:Point = new Point();
         habbiconButton.getGlobalRectangle(_loc3_);
         inputWidget.getGlobalRectangle(_loc2_);
         _SafeStr_5010.getGlobalPosition(_loc1_);
         _SafeStr_4825.setPosition(_loc3_.x - _loc1_.x,_loc2_.y - _loc1_.y - _SafeStr_4825.window.height - 4);
      }
      
      private function hideHabbiconPicker() : void
      {
         if(_SafeStr_4825 != null)
         {
            _SafeStr_4825.hide();
         }
      }
      
      private function hideHabbiconPickerIfOutside(param1:_SafeCls_1728) : void
      {
         if(_SafeStr_4825 != null && _SafeStr_4825.visible && !isWindowInTree(param1,habbiconButton) && !_SafeStr_4825.containsWindow(param1))
         {
            _SafeStr_4825.hide();
         }
      }
      
      private function onHabbiconSelected(param1:int, param2:Boolean) : void
      {
         if(_SafeStr_4622 == -1 || param1 <= 0)
         {
            return;
         }
         var _loc5_:int = _SafeStr_6222;
         _SafeStr_6222 += 1;
         _messenger.send(new _SafeCls_2591(_SafeStr_4622,param1,_loc5_));
         var _loc3_:Array = _chatEntries[_SafeStr_4622];
         if(_loc3_.length == 0 || _loc3_.length == 1 && ChatEntry(_loc3_[0]).type == 3)
         {
            _messenger.playSendSound();
         }
         var _loc4_:String = _messenger.sessionDataManager.figure;
         var _loc6_:String = _messenger.sessionDataManager.userName;
         var _loc7_:int = _messenger.sessionDataManager.userId;
         recordChatMessage(_SafeStr_4622,_SafeCls_2676.habbicon(param1),false,0,_loc7_,_loc6_,_loc4_,"",_loc5_);
         if(_messenger.habbiconController != null)
         {
            _messenger.habbiconController.noteHabbiconUsed(param1);
         }
      }
      
      private function get habbiconButton() : _SafeCls_1728
      {
         return _frame.findChildByName("habbicon_button");
      }
      
      private function get inputWidget() : _SafeCls_1728
      {
         return _frame.findChildByName("input_widget");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1760 = "_-f1M"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1949 = "_-1S"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2497 = "_-P21"
 * @identifier _SafeCls_2591 = "_-S3"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2676 = "_-4r"
 * @identifier _SafeCls_3196 = "_-41Z"
 * @identifier _SafeCls_3273 = "_-36"
 * @identifier _SafeCls_3478 = "_-51N"
 * @identifier _SafeCls_3789 = "_-S2v"
 * @identifier _SafePkg_1727 = "_-Q"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4622 = "_-iP"
 * @identifier _SafeStr_4658 = "_-228"
 * @identifier _SafeStr_4825 = "_-mo"
 * @identifier _SafeStr_5010 = "_-H1W"
 * @identifier _SafeStr_5040 = "_-yL"
 * @identifier _SafeStr_5142 = "_-by"
 * @identifier _SafeStr_5335 = "_-Ql"
 * @identifier _SafeStr_5989 = "_-a24"
 * @identifier _SafeStr_6222 = "_-12R"
 * @identifier _SafeStr_6230 = "_-C2F"
 * @identifier _SafeStr_6394 = "_-i1w"
 * @identifier _SafeStr_6401 = "_-mw"
 * @identifier _SafeStr_6476 = "_-m1n"
 * @identifier _SafeStr_6516 = "_-91l"
 * @identifier _SafeStr_6680 = "_-M1N"
 * @identifier _SafeStr_6736 = "_-2E"
 * @identifier _SafeStr_9566 = "_-u15"
 * @identifier _SafeStr_10477 = "_-6r"
 * @identifier _SafeStr_10805 = "_-tL"
 * @identifier _SafeStr_10982 = "_-Y1w"
 */
