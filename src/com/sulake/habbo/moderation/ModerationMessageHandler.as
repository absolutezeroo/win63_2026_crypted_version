package com.sulake.habbo.moderation
{
   import _SafePkg_1929._SafeCls_1928;
   import _SafePkg_2384._SafeCls_2387;
   import _SafePkg_1992.*;
   import _SafePkg_2231.*;
   import _SafePkg_2102._SafeCls_2134;
   import _SafePkg_3184._SafeCls_3183;
   import _SafePkg_2056._SafeCls_2055;
   import _SafePkg_2056._SafeCls_3909;
   import _SafePkg_2184._SafeCls_2183;
   import _SafePkg_2531._SafeCls_2530;
   import _SafePkg_1753._SafeCls_1993;
   import _SafePkg_1753._SafeCls_1939;
   import _SafePkg_1753._SafeCls_2679;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.userclassification.UserClassificationData;
   import flash.utils.Dictionary;
   
   public class ModerationMessageHandler
   {
      
      private var _moderationManager:ModerationManager;
      
      private var _userInfoListeners:Array = [];
      
      private var _roomVisitsListeners:Array = [];
      
      private var _SafeStr_8278:Array = [];
      
      private var _chatlogListeners:Array = [];
      
      private var _roomInfoListeners:Array = [];
      
      private var _roomEnterListeners:Array = [];
      
      public function ModerationMessageHandler(param1:ModerationManager)
      {
         super();
         _moderationManager = param1;
         var _loc2_:IConnection = param1.connection;
         _loc2_.addMessageEvent(new _SafeCls_3953(onIssueDeleted));
         _loc2_.addMessageEvent(new _SafeCls_2134(onRoomEnter));
         _loc2_.addMessageEvent(new _SafeCls_3045(onModeratorToolPreferences));
         _loc2_.addMessageEvent(new _SafeCls_2907(onRoomChatlog));
         _loc2_.addMessageEvent(new _SafeCls_2530(onRoomUserClassification));
         _loc2_.addMessageEvent(new _SafeCls_3831(onIssueInfo));
         _loc2_.addMessageEvent(new _SafeCls_1928(onRoomExit));
         _loc2_.addMessageEvent(new _SafeCls_3902(onCfhChatlog));
         _loc2_.addMessageEvent(new _SafeCls_2843(onModeratorInit));
         _loc2_.addMessageEvent(new _SafeCls_2635(onUserInfo));
         _loc2_.addMessageEvent(new _SafeCls_3305(onModeratorActionResult));
         _loc2_.addMessageEvent(new _SafeCls_3240(onIssuePickFailed));
         _loc2_.addMessageEvent(new _SafeCls_2831(onRoomInfo));
         _loc2_.addMessageEvent(new _SafeCls_1939(onCfhTopics));
         _loc2_.addMessageEvent(new _SafeCls_3583(onRoomVisits));
         _loc2_.addMessageEvent(new _SafeCls_2679(onSanctions));
         _loc2_.addMessageEvent(new _SafeCls_2461(onUserChatlog));
      }
      
      private function onIssueInfo(param1:_SafeCls_3831) : void
      {
         if(param1 == null || _moderationManager == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3702 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_3400 = _loc2_.issueData;
         _moderationManager.issueManager.playSound(_loc3_);
         _moderationManager.issueManager.updateIssue(_loc3_);
      }
      
      private function onModeratorInit(param1:_SafeCls_2843) : void
      {
         var _loc4_:* = null;
         if(param1 == null || _moderationManager == null)
         {
            return;
         }
         var _loc3_:_SafeCls_3131 = param1.getParser();
         if(_loc3_ == null || _loc3_.data == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2230 = _loc3_.data;
         var _loc6_:Array = _loc2_.issues;
         var _loc5_:Array = _loc2_.messageTemplates;
         for each(_loc4_ in _loc6_)
         {
            _moderationManager.issueManager.updateIssue(_loc4_);
         }
         _moderationManager.issueManager.updateIssueBrowser();
         _moderationManager.initMsg = _loc2_;
         _moderationManager.startPanel.show();
      }
      
      private function onModeratorToolPreferences(param1:_SafeCls_3045) : void
      {
         var _loc2_:_SafeCls_3632 = null;
         if(_moderationManager && _moderationManager.issueManager)
         {
            _loc2_ = param1.getParser();
            _moderationManager.issueManager.setToolPreferences(_loc2_.windowX,_loc2_.windowY,_loc2_.windowHeight,_loc2_.windowWidth);
         }
      }
      
      private function onIssuePickFailed(param1:_SafeCls_3240) : void
      {
         var alert:Boolean;
         var issues:Array;
         var retryEnabled:Boolean;
         var retryCount:int;
         var pickedAlready:Boolean;
         var event:_SafeCls_3240 = param1;
         var parser:_SafeCls_2571 = event.getParser();
         if(parser == null)
         {
            return;
         }
         alert = true;
         issues = parser.issues;
         retryEnabled = parser.retryEnabled;
         retryCount = parser.retryCount;
         pickedAlready = _moderationManager.issueManager.issuePickFailed(issues);
         if(pickedAlready)
         {
            if(retryEnabled)
            {
               if(retryCount < 10)
               {
                  alert = false;
                  _moderationManager.issueManager.autoPick("pick failed retry",retryEnabled,retryCount);
               }
            }
         }
         if(alert)
         {
            _moderationManager.windowManager.alert("Error","Issue picking failed",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
            {
               param1.dispose();
            });
         }
      }
      
      private function onIssueDeleted(param1:_SafeCls_3953) : void
      {
         if(param1 == null || _moderationManager == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2490 = param1.getParser();
         if(_loc2_ == null)
         {
            return;
         }
         _moderationManager.issueManager.removeIssue(_loc2_.issueId);
      }
      
      private function onUserInfo(param1:_SafeCls_2635) : void
      {
         var _loc3_:_SafeCls_3310 = param1.getParser();
         _SafeCls_51.log("GOT USER INFO: " + _loc3_.data.userId + ", " + _loc3_.data.cautionCount);
         for each(var _loc2_ in _userInfoListeners)
         {
            _loc2_.onUserInfo(_loc3_.data);
         }
      }
      
      private function onRoomInfo(param1:_SafeCls_2831) : void
      {
         var _loc2_:* = null;
         var _loc3_:_SafeCls_3140 = param1.getParser();
         for each(_loc2_ in _roomInfoListeners)
         {
            _loc2_.onRoomInfo(_loc3_.data);
         }
      }
      
      private function onCfhChatlog(param1:_SafeCls_3902) : void
      {
         var _loc3_:_SafeCls_2697 = param1.getParser();
         var _loc2_:Array = [];
         _loc2_.push(_loc3_.data.chatRecord);
         var _loc4_:Dictionary = new Dictionary();
         _loc4_[_loc3_.data.callerUserId] = 0;
         _loc4_[_loc3_.data.reportedUserId] = 1;
         onChatlog("Call For Help Evidence #" + _loc3_.data.chatRecordId,3,_loc3_.data.callId,_loc2_,_loc4_);
      }
      
      private function onRoomChatlog(param1:_SafeCls_2907) : void
      {
         var _loc3_:_SafeCls_3715 = param1.getParser();
         var _loc2_:Array = [];
         _loc2_.push(_loc3_.data);
         var _loc4_:Dictionary = new Dictionary();
         onChatlog("Room Chatlog: " + _loc3_.data.roomName,4,_loc3_.data.roomId,_loc2_,_loc4_);
      }
      
      private function onUserChatlog(param1:_SafeCls_2461) : void
      {
         var _loc2_:_SafeCls_2857 = param1.getParser();
         var _loc3_:Dictionary = new Dictionary();
         _loc3_[_loc2_.data.userId] = 0;
         onChatlog("User Chatlog: " + _loc2_.data.userName,5,_loc2_.data.userId,_loc2_.data.rooms,_loc3_);
      }
      
      private function onChatlog(param1:String, param2:int, param3:int, param4:Array, param5:Dictionary) : void
      {
         var _loc6_:Array = _chatlogListeners.concat();
         for each(var _loc7_ in _loc6_)
         {
            _loc7_.onChatlog(param1,param2,param3,param4,param5);
         }
      }
      
      private function onRoomVisits(param1:_SafeCls_3583) : void
      {
         var _loc2_:* = null;
         var _loc4_:_SafeCls_2799 = param1.getParser();
         var _loc3_:Array = _roomVisitsListeners.concat();
         for each(_loc2_ in _loc3_)
         {
            _loc2_.onRoomVisits(_loc4_.data);
         }
      }
      
      private function onRoomUserClassification(param1:_SafeCls_2530) : void
      {
         var _loc9_:* = null;
         var _loc5_:_SafeCls_3183 = (param1 as _SafeCls_2530).getParser();
         var _loc10_:_SafeCls_481 = _loc5_.classifiedUsernameMap;
         var _loc3_:_SafeCls_481 = _loc5_.classifiedUserTypeMap;
         var _loc7_:Array = [];
         for each(var _loc8_ in _loc10_.getKeys())
         {
            _loc7_.push(new UserClassificationData(_loc8_,_loc10_[_loc8_],_loc3_[_loc8_]));
         }
         var _loc2_:UserClassificationCtrl = new UserClassificationCtrl(_moderationManager,1);
         _loc2_.show();
         var _loc4_:Array = _SafeStr_8278.concat();
         for each(_loc9_ in _loc4_)
         {
            _loc9_.onUserClassification(1,_loc7_);
         }
      }
      
      private function onSanctions(param1:_SafeCls_2679) : void
      {
         var _loc2_:_SafeCls_3909 = param1.getParser();
         _SafeCls_51.log("Got sanction data..." + [_loc2_.issueId,_loc2_.accountId,_loc2_.sanctionType]);
         _moderationManager.issueManager.updateSanctionData(_loc2_.issueId,_loc2_.accountId,_loc2_.sanctionType);
      }
      
      private function onCfhTopics(param1:_SafeCls_1939) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:_SafeCls_2055 = param1.getParser();
         _loc2_ = _loc3_.callForHelpCategories;
         _moderationManager.cfhTopics = _loc2_;
      }
      
      private function onRoomEnter(param1:_SafeCls_2134) : void
      {
         var _loc2_:* = null;
         var _loc3_:_SafeCls_2183 = param1.getParser();
         this._moderationManager.currentFlatId = _loc3_.guestRoomId;
         this._moderationManager.startPanel.guestRoomEntered(_loc3_);
         for each(_loc2_ in _roomEnterListeners)
         {
            _loc2_.onRoomChange();
         }
      }
      
      private function onRoomExit(param1:_SafeCls_1928) : void
      {
         var _loc2_:* = null;
         this._moderationManager.currentFlatId = 0;
         this._moderationManager.startPanel.roomExited();
         for each(_loc2_ in _roomEnterListeners)
         {
            _loc2_.onRoomChange();
         }
      }
      
      private function onModeratorActionResult(param1:_SafeCls_3305) : void
      {
         var _loc2_:_SafeCls_3723 = param1.getParser();
         _SafeCls_51.log("GOT MOD ACTION RESULT: " + _loc2_.userId + ", " + _loc2_.success);
         if(_loc2_.success)
         {
            _moderationManager.connection.send(new _SafeCls_2387(_loc2_.userId));
         }
         else
         {
            _moderationManager.windowManager.alert("Alert","Moderation action failed. If you tried to ban a user, please check if the user is already banned.",0,onAlertClose);
         }
      }
      
      public function addUserInfoListener(param1:_SafeCls_3833) : void
      {
         _userInfoListeners.push(param1);
      }
      
      public function removeUserInfoListener(param1:_SafeCls_3833) : void
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in _userInfoListeners)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _userInfoListeners = _loc3_;
      }
      
      public function addRoomInfoListener(param1:RoomToolCtrl) : void
      {
         _roomInfoListeners.push(param1);
      }
      
      public function removeRoomInfoListener(param1:RoomToolCtrl) : void
      {
         var _loc2_:* = null;
         var _loc3_:Array = [];
         for each(_loc2_ in _roomInfoListeners)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _roomInfoListeners = _loc3_;
      }
      
      public function addRoomEnterListener(param1:RoomToolCtrl) : void
      {
         _roomEnterListeners.push(param1);
      }
      
      public function removeRoomEnterListener(param1:RoomToolCtrl) : void
      {
         var _loc2_:* = null;
         var _loc3_:Array = [];
         for each(_loc2_ in _roomEnterListeners)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _roomEnterListeners = _loc3_;
      }
      
      public function addRoomVisitsListener(param1:RoomVisitsCtrl) : void
      {
         _roomVisitsListeners.push(param1);
      }
      
      public function removeRoomVisitsListener(param1:RoomVisitsCtrl) : void
      {
         var _loc2_:* = null;
         var _loc3_:Array = [];
         for each(_loc2_ in _roomVisitsListeners)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _roomVisitsListeners = _loc3_;
      }
      
      public function addChatlogListener(param1:_SafeCls_2732) : void
      {
         _chatlogListeners.push(param1);
      }
      
      public function removeChatlogListener(param1:_SafeCls_2732) : void
      {
         var _loc3_:Array = [];
         for each(var _loc2_ in _chatlogListeners)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _chatlogListeners = _loc3_;
      }
      
      public function addUserClassificationListener(param1:UserClassificationCtrl) : void
      {
         _SafeStr_8278.push(param1);
      }
      
      public function removeUserClassificationListener(param1:UserClassificationCtrl) : void
      {
         var _loc2_:* = null;
         var _loc3_:Array = [];
         for each(_loc2_ in _SafeStr_8278)
         {
            if(_loc2_ != param1)
            {
               _loc3_.push(_loc2_);
            }
         }
         _roomVisitsListeners = _loc3_;
      }
      
      private function onAlertClose(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         param1.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1928 = "_-z1u"
 * @identifier _SafeCls_1939 = "_-s1h"
 * @identifier _SafeCls_1993 = "_-TN"
 * @identifier _SafeCls_2055 = "_-Fm"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2183 = "_-oL"
 * @identifier _SafeCls_2230 = "_-YN"
 * @identifier _SafeCls_2387 = "_-y5"
 * @identifier _SafeCls_2461 = "_-92a"
 * @identifier _SafeCls_2490 = "_-a2c"
 * @identifier _SafeCls_2530 = "_-y17"
 * @identifier _SafeCls_2571 = "_-HV"
 * @identifier _SafeCls_2635 = "_-Y17"
 * @identifier _SafeCls_2679 = "_-w1H"
 * @identifier _SafeCls_2697 = "_-F2F"
 * @identifier _SafeCls_2732 = "_-L16"
 * @identifier _SafeCls_2799 = "_-y4"
 * @identifier _SafeCls_2831 = "_-k1N"
 * @identifier _SafeCls_2843 = "_-pi"
 * @identifier _SafeCls_2857 = "_-mD"
 * @identifier _SafeCls_2907 = "_-I1F"
 * @identifier _SafeCls_3045 = "_-h1U"
 * @identifier _SafeCls_3131 = "_-A1Q"
 * @identifier _SafeCls_3140 = "_-21x"
 * @identifier _SafeCls_3183 = "_-IT"
 * @identifier _SafeCls_3240 = "_-K4"
 * @identifier _SafeCls_3305 = "_-s1f"
 * @identifier _SafeCls_3310 = "_-a2t"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafeCls_3583 = "_-Tk"
 * @identifier _SafeCls_3632 = "_-D1q"
 * @identifier _SafeCls_3702 = "_-AH"
 * @identifier _SafeCls_3715 = "_-J2j"
 * @identifier _SafeCls_3723 = "_-R17"
 * @identifier _SafeCls_3831 = "_-PD"
 * @identifier _SafeCls_3833 = "_-7w"
 * @identifier _SafeCls_3902 = "_-G1x"
 * @identifier _SafeCls_3909 = "_-o1T"
 * @identifier _SafeCls_3953 = "_-51I"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafePkg_2531 = "_-cE"
 * @identifier _SafePkg_3184 = "_-V1D"
 * @identifier _SafeStr_8278 = "_-8n"
 */
