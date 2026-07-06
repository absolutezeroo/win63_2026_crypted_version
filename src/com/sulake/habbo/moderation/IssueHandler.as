package com.sulake.habbo.moderation
{
   import _SafePkg_2384._SafeCls_2471;
   import _SafePkg_2384._SafeCls_3647;
   import _SafePkg_2231._SafeCls_3400;
   import _SafePkg_1753._SafeCls_1993;
   import _SafePkg_1753._SafeCls_3685;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.utils.getTimer;
   
   public class IssueHandler implements ITrackedWindow, IIssueHandler, _SafeCls_64
   {
      
      private static const USELESS_REPORTS_TOPIC_ID:int = 27;
      
      private static const AUTO_TOPIC_ID:int = 28;
      
      private static const _SafeStr_10609:int = 1;
      
      private static const AUTO_TRIGGERED_CATEGORY_ID:int = 3;
      
      private var _moderationManager:ModerationManager;
      
      private var _SafeStr_4688:IssueBundle;
      
      private var _SafeStr_5351:_SafeCls_3400;
      
      private var _window:_SafeCls_2110;
      
      private var _cfhCategories:Vector.<_SafeCls_1993>;
      
      private var _SafeStr_7296:Array;
      
      private var _topicDropdown:_SafeCls_2308;
      
      private var _callerUserInfo:UserInfoCtrl;
      
      private var _reportedUserInfo:UserInfoCtrl;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_9452:int;
      
      private var _SafeStr_6181:ChatlogCtrl;
      
      private var _chatFrame:_SafeCls_1828;
      
      private var _SafeStr_6051:IItemListWindow;
      
      private var _SafeStr_7006:int = 0;
      
      private var _SafeStr_5672:int;
      
      private var _SafeStr_5740:int;
      
      private var _lastWindowWidth:int;
      
      private var _SafeStr_6155:int;
      
      private var _SafeStr_8148:uint = getTimer();
      
      private var _SafeStr_6820:_SafeCls_1828;
      
      private var _SafeStr_6506:ITextFieldWindow;
      
      public function IssueHandler(param1:ModerationManager, param2:IssueBundle, param3:Vector.<_SafeCls_1993>, param4:int, param5:int, param6:int, param7:int)
      {
         super();
         _moderationManager = param1;
         _SafeStr_4688 = param2;
         _cfhCategories = param3;
         _SafeStr_5672 = param4;
         _SafeStr_5740 = param5;
         _lastWindowWidth = param6;
         _SafeStr_6155 = param7;
      }
      
      public function getType() : int
      {
         return 8;
      }
      
      public function getId() : String
      {
         return "" + _SafeStr_4688.id;
      }
      
      public function getFrame() : _SafeCls_2110
      {
         return _window;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(this._callerUserInfo != null)
         {
            this._callerUserInfo.dispose();
            this._callerUserInfo = null;
         }
         if(this._reportedUserInfo != null)
         {
            this._reportedUserInfo.dispose();
            this._reportedUserInfo = null;
         }
         if(this._SafeStr_6181 != null)
         {
            this._SafeStr_6181.dispose();
            this._SafeStr_6181 = null;
         }
         if(_SafeStr_6820)
         {
            _SafeStr_6820.dispose();
            _SafeStr_6820 = null;
         }
         if(_SafeStr_6506)
         {
            _SafeStr_6506.dispose();
            _SafeStr_6506 = null;
         }
         _moderationManager.removeUpdateReceiver(this);
         _moderationManager = null;
         _SafeStr_4688 = null;
      }
      
      public function show() : void
      {
         var _loc5_:IItemListWindow = null;
         var _loc6_:_SafeCls_1728 = null;
         if(_window != null)
         {
            return;
         }
         if(_moderationManager.windowManager == null || _moderationManager.assets == null)
         {
            return;
         }
         _window = _moderationManager.getXmlWindow("issue_handler") as _SafeCls_2110;
         if(_window == null)
         {
            return;
         }
         var _loc3_:IItemListWindow = _window.findChildByName("issues_item_list") as IItemListWindow;
         _SafeStr_6820 = _loc3_.getListItemAt(0) as _SafeCls_1828;
         _loc3_.removeListItems();
         var _loc2_:IItemListWindow = _window.findChildByName("msg_item_list") as IItemListWindow;
         _SafeStr_6506 = _loc2_.getListItemAt(0) as ITextFieldWindow;
         _loc2_.removeListItems();
         var _loc7_:_SafeCls_1728 = _window.findChildByTag("close");
         if(_loc7_ != null)
         {
            _loc7_.addEventListener("WME_CLICK",onClose);
         }
         _loc7_ = _window.findChildByName("issue_cont");
         if(_loc7_ != null)
         {
            _loc7_.addEventListener("WE_RELOCATED",onWindowRelocatedOrResized);
            _loc7_.addEventListener("WE_RESIZED",onWindowRelocatedOrResized);
            _moderationManager.registerUpdateReceiver(this,1000);
         }
         _SafeStr_8148 = getTimer();
         setProc("close_useless",onCloseUseless);
         setProc("close_sanction",onCloseSanction);
         setProc("close_resolved",onCloseResolved);
         setProc("release",onRelease);
         _loc7_ = _window.findChildByName("move_to_player_support");
         if(_loc7_ != null)
         {
            _loc7_.disable();
         }
         _moderationManager.issueManager.requestSanctionData(_SafeStr_4688.id,-1);
         initializeTopicDropdown();
         _SafeStr_5351 = _SafeStr_4688.getHighestPriorityIssue();
         _callerUserInfo = new UserInfoCtrl(_window,_moderationManager,_SafeStr_5351,this);
         _reportedUserInfo = new UserInfoCtrl(_window,_moderationManager,_SafeStr_5351,this);
         _callerUserInfo.load(_SafeCls_1828(_window.findChildByName("caller_user_info")),_SafeStr_5351.reporterUserId);
         if(_SafeStr_5351.categoryId == 3 && _SafeStr_5351.reportedCategoryId == 28)
         {
            _topicDropdown.selection = _SafeStr_9452;
            _moderationManager.issueManager.requestSanctionData(_SafeStr_4688.id,1);
         }
         var _loc1_:_SafeCls_1828 = _SafeCls_1828(_window.findChildByName("reported_user_info"));
         if(_SafeStr_4688.reportedUserId > 0)
         {
            _reportedUserInfo.load(_loc1_,_SafeStr_4688.reportedUserId);
         }
         else
         {
            _loc5_ = IItemListWindow(_window.findChildByName("issue_cont"));
            _loc6_ = _window.findChildByName("reported_user_info_caption");
            _loc5_.removeListItem(_loc6_);
            _loc5_.removeListItem(_loc1_);
         }
         var _loc4_:_SafeCls_1857 = _window.findChildByName("handle_next_checkbox") as _SafeCls_1857;
         if(_loc4_ != null)
         {
            _loc4_.select();
         }
         _chatFrame = _SafeCls_1828(_window.findChildByName("chat_cont"));
         _SafeStr_6051 = IItemListWindow(_chatFrame.findChildByName("evidence_list"));
         _SafeStr_6181 = new ChatlogCtrl(new _SafeCls_2471(_SafeStr_5351.issueId),_moderationManager,3,_SafeStr_5351.issueId,_SafeStr_5351,_chatFrame,_SafeStr_6051,true);
         _SafeStr_6181.show();
         _SafeCls_51.log("HARASSER: " + _SafeStr_4688.reportedUserId);
         updateIssueList();
         updateMessages();
      }
      
      private function sendWindowPreferences() : void
      {
         _SafeStr_5672 = _window.x;
         _SafeStr_5740 = _window.y;
         _lastWindowWidth = _window.width;
         _SafeStr_6155 = _window.height;
         _moderationManager.issueManager.setToolPreferences(_SafeStr_5672,_SafeStr_5740,_lastWindowWidth,_SafeStr_6155);
         _moderationManager.connection.send(new _SafeCls_3647(_SafeStr_5672,_SafeStr_5740,_lastWindowWidth,_SafeStr_6155));
      }
      
      private function windowDimensionsChanged() : Boolean
      {
         if(_SafeStr_5672 != _window.x)
         {
            return true;
         }
         if(_SafeStr_5740 != _window.y)
         {
            return true;
         }
         if(_lastWindowWidth != _window.width)
         {
            return true;
         }
         if(_SafeStr_6155 != _window.height)
         {
            return true;
         }
         return false;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:uint = uint(getTimer());
         if(windowDimensionsChanged() && _loc2_ - _SafeStr_8148 > 5000)
         {
            sendWindowPreferences();
         }
      }
      
      private function onWindowRelocatedOrResized(param1:_SafeCls_1884) : void
      {
         var _loc4_:IItemListWindow = param1.window as IItemListWindow;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc5_:IItemListWindow = _loc4_.getListItemByName("issues_item_list") as IItemListWindow;
         var _loc3_:IItemListWindow = _loc4_.getListItemByName("msg_item_list") as IItemListWindow;
         if(_loc5_ == null || _loc3_ == null)
         {
            return;
         }
         var _loc2_:int = (_loc4_.height - _loc4_.scrollableRegion.height + _loc5_.height + _loc3_.height) * 0.5;
         _loc4_.autoArrangeItems = false;
         _loc5_.height = _loc2_;
         _loc3_.height = _loc2_;
         _loc4_.autoArrangeItems = true;
      }
      
      private function updateIssueList() : void
      {
         var _loc1_:_SafeCls_1828 = null;
         var _loc10_:_SafeCls_1828 = null;
         var _loc2_:_SafeCls_1728 = null;
         var _loc4_:* = null;
         var _loc13_:String = null;
         if(_window == null)
         {
            return;
         }
         var _loc6_:IItemListWindow = _window.findChildByName("issues_item_list") as IItemListWindow;
         if(_loc6_ == null)
         {
            return;
         }
         var _loc8_:Array = _SafeStr_4688.issues;
         var _loc7_:int = 0;
         var _loc12_:int = _loc6_.numListItems;
         var _loc3_:int = int(_loc8_.length);
         if(_loc12_ < _loc3_)
         {
            _loc1_ = _SafeStr_6820.clone() as _SafeCls_1828;
            _loc6_.addListItem(_loc1_);
            _loc7_ = 1;
            while(_loc7_ < _loc3_ - _loc12_)
            {
               _loc10_ = _loc1_.clone() as _SafeCls_1828;
               if(_loc10_ == null)
               {
                  return;
               }
               _loc6_.addListItem(_loc10_);
               _loc7_++;
            }
         }
         else if(_loc12_ > _loc3_)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc12_ - _loc3_)
            {
               _loc2_ = _loc6_.removeListItemAt(0);
               _loc2_.dispose();
               _loc7_++;
            }
         }
         var _loc9_:_SafeCls_3400 = _SafeStr_4688.getHighestPriorityIssue();
         var _loc11_:int = int(_loc9_ == null ? 0 : _loc9_.issueId);
         var _loc5_:int = getTimer();
         _loc7_ = 0;
         for each(_loc4_ in _loc8_)
         {
            _loc1_ = _loc6_.getListItemAt(_loc7_) as _SafeCls_1828;
            if(_loc1_ == null)
            {
               return;
            }
            _loc1_.background = _loc7_++ % 2 == 0;
            _loc1_.id = _loc4_.issueId;
            _loc1_.removeEventListener("WME_CLICK",onIssueClicked);
            _loc1_.addEventListener("WME_CLICK",onIssueClicked);
            setCaption(_loc1_.findChildByName("reporter"),_loc4_.reporterUserName);
            setCaption(_loc1_.findChildByName("type"),IssueCategoryNames.getSourceName(_loc4_.categoryId));
            setCaption(_loc1_.findChildByName("category"),IssueCategoryNames.getCategoryName(_loc4_.reportedCategoryId));
            setCaption(_loc1_.findChildByName("time_open"),_loc4_.getOpenTime(_loc5_));
            _loc13_ = _loc4_.issueId == _loc11_ && _loc3_ > 1 ? "Volter Bold" : "Volter";
            (_loc1_.findChildByName("category") as ITextWindow).fontFace = _loc13_;
         }
      }
      
      private function updateMessages() : void
      {
         var _loc1_:ITextFieldWindow = null;
         var _loc6_:ITextWindow = null;
         var _loc2_:_SafeCls_1728 = null;
         var _loc5_:* = null;
         if(_window == null)
         {
            return;
         }
         var _loc4_:IItemListWindow = _window.findChildByName("msg_item_list") as IItemListWindow;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc8_:Array = _SafeStr_4688.issues;
         var _loc7_:int = 0;
         var _loc9_:int = _loc4_.numListItems;
         var _loc3_:int = int(_loc8_.length);
         if(_loc9_ < _loc3_)
         {
            _loc1_ = _SafeStr_6506.clone() as ITextFieldWindow;
            _loc1_.selectable = true;
            _loc1_.editable = false;
            _loc4_.addListItem(_loc1_);
            _loc7_ = 1;
            while(_loc7_ < _loc3_ - _loc9_)
            {
               _loc6_ = _loc1_.clone() as ITextWindow;
               if(_loc6_ == null)
               {
                  return;
               }
               _loc4_.addListItem(_loc6_);
               _loc7_++;
            }
         }
         else if(_loc9_ > _loc3_)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc9_ - _loc3_)
            {
               _loc2_ = _loc4_.removeListItemAt(0);
               _loc2_.dispose();
               _loc7_++;
            }
         }
         _loc7_ = 0;
         for each(_loc5_ in _loc8_)
         {
            _loc1_ = _loc4_.getListItemAt(_loc7_) as ITextFieldWindow;
            if(_loc1_ == null)
            {
               return;
            }
            _loc1_.width = _loc4_.width;
            _loc1_.background = _loc7_++ % 2 == 0;
            _loc1_.caption = _loc5_.reporterUserName + ": " + _loc5_.message;
            _loc1_.height = _loc1_.textHeight + 10;
         }
      }
      
      private function setCaption(param1:_SafeCls_1728, param2:String) : void
      {
         if(param1 != null)
         {
            param1.caption = param2;
         }
      }
      
      private function initializeTopicDropdown() : void
      {
         _topicDropdown = _window.findChildByName("cfh_topics") as _SafeCls_2308;
         var _loc1_:* = -1;
         var _loc6_:int = _SafeStr_4688.getHighestPriorityIssue().reportedCategoryId;
         if(_loc6_ == 27)
         {
            _topicDropdown.disable();
            return;
         }
         _SafeStr_7296 = [];
         var _loc2_:Array = [];
         var _loc3_:int = 0;
         for each(var _loc5_ in _cfhCategories)
         {
            for each(var _loc4_ in _loc5_.topics)
            {
               _loc2_[_loc3_] = "${help.cfh.topic." + _loc4_.id + "}";
               _SafeStr_7296[_loc3_] = _loc4_.id;
               if(_loc4_.id == 1)
               {
                  _SafeStr_9452 = _loc3_;
               }
               if(_loc4_.id == _loc6_)
               {
                  _loc1_ = _loc3_;
               }
               _loc3_++;
            }
         }
         _topicDropdown.populate(_loc2_);
         if(_loc1_ >= 0)
         {
            _topicDropdown.selection = _loc1_;
         }
         _topicDropdown.addEventListener("WE_SELECTED",refreshSanctionDataForSelectedTopic);
      }
      
      private function refreshSanctionDataForSelectedTopic(param1:_SafeCls_1884) : void
      {
         var _loc3_:int = _topicDropdown.selection;
         var _loc2_:int = int(_SafeStr_7296[_loc3_]);
         _moderationManager.issueManager.requestSanctionData(_SafeStr_4688.id,_loc2_);
      }
      
      private function setProc(param1:String, param2:Function) : void
      {
         _window.findChildByName(param1).addEventListener("WME_CLICK",param2);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         if(_moderationManager != null && _moderationManager.issueManager != null && _SafeStr_4688 != null)
         {
            _moderationManager.issueManager.removeHandler(_SafeStr_4688.id);
            trackAction("closeWindow");
         }
         this.dispose();
      }
      
      private function onCloseUseless(param1:WindowMouseEvent) : void
      {
         _SafeCls_51.log("Close useless clicked");
         trackAction("closeUseless");
         _moderationManager.trackGoogle("actionCountUseless",_SafeStr_7006);
         _moderationManager.issueManager.closeBundle(_SafeStr_4688.id,1);
         checkAutoHandling();
         dispose();
      }
      
      private function onCloseResolved(param1:WindowMouseEvent) : void
      {
         _SafeCls_51.log("Close resolved clicked");
         trackAction("closeResolved");
         _moderationManager.trackGoogle("actionCountResolved",_SafeStr_7006);
         _moderationManager.issueManager.closeBundle(_SafeStr_4688.id,3);
         checkAutoHandling();
         dispose();
      }
      
      private function onCloseSanction(param1:WindowMouseEvent) : void
      {
         _SafeCls_51.log("Close with default sanction clicked");
         trackAction("closeSanction");
         _moderationManager.trackGoogle("actionCountSanction",_SafeStr_7006);
         var _loc2_:int = -1;
         var _loc3_:int = _topicDropdown.selection;
         if(_loc3_ >= 0)
         {
            _loc2_ = int(_SafeStr_7296[_loc3_]);
         }
         if(_loc2_ <= 0 && _SafeStr_4688.getHighestPriorityIssue().reportedCategoryId == 28)
         {
            _moderationManager.windowManager.alert("Topic missing","You need to select the topic first.",0,null);
         }
         else
         {
            _moderationManager.issueManager.closeDefaultAction(_SafeStr_4688.id,_loc2_);
            checkAutoHandling();
            dispose();
         }
      }
      
      private function onRelease(param1:WindowMouseEvent) : void
      {
         _SafeCls_51.log("Release clicked");
         trackAction("release");
         _moderationManager.issueManager.releaseBundle(_SafeStr_4688.id);
         checkAutoHandling();
         dispose();
      }
      
      private function onIssueClicked(param1:WindowMouseEvent) : void
      {
         var _loc3_:int = 0;
         for each(var _loc2_ in _SafeStr_4688.issues)
         {
            if(_loc2_.issueId == param1.window.id)
            {
               _SafeStr_5351 = _loc2_;
               _loc3_ = _loc2_.reporterUserId;
               if(_loc3_ != 0)
               {
                  if(_callerUserInfo != null)
                  {
                     _callerUserInfo.dispose();
                  }
                  _callerUserInfo = new UserInfoCtrl(_window,_moderationManager,_loc2_,this);
                  _callerUserInfo.load(_SafeCls_1828(_window.findChildByName("caller_user_info")),_loc3_);
                  _moderationManager.connection.send(new _SafeCls_2471(_loc2_.issueId));
                  _SafeStr_6181.setId(_loc2_.issueId);
                  _moderationManager.messageHandler.addChatlogListener(_SafeStr_6181);
               }
               break;
            }
         }
      }
      
      public function updateIssuesAndMessages() : void
      {
         updateIssueList();
         updateMessages();
      }
      
      public function showDefaultSanction(param1:int, param2:String) : void
      {
         if(_window == null || _moderationManager == null || _moderationManager.issueManager == null || _SafeStr_4688 == null)
         {
            return;
         }
         if(param1 != _SafeStr_4688.reportedUserId)
         {
            return;
         }
         var _loc3_:ITextWindow = _window.findChildByName("sanction_label") as ITextWindow;
         if(_loc3_ != null)
         {
            _loc3_.caption = param2;
         }
      }
      
      private function checkAutoHandling() : void
      {
         if(_window == null || _moderationManager == null || _moderationManager.issueManager == null)
         {
            return;
         }
         var _loc1_:_SafeCls_1857 = _window.findChildByName("handle_next_checkbox") as _SafeCls_1857;
         if(_loc1_ != null && Boolean(_loc1_.isSelected))
         {
            _moderationManager.issueManager.autoPick("issue handler pick next");
         }
      }
      
      internal function get callerUserInfo() : UserInfoCtrl
      {
         return _callerUserInfo;
      }
      
      internal function get reportedUserInfo() : UserInfoCtrl
      {
         return _reportedUserInfo;
      }
      
      internal function trackAction(param1:String) : void
      {
         if(_moderationManager == null || _moderationManager.disposed)
         {
            return;
         }
         _SafeStr_7006 = _SafeStr_7006 + 1;
         _moderationManager.trackGoogle("issueHandler_" + param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1993 = "_-TN"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2471 = "_-Kc"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafeCls_3647 = "_-d1P"
 * @identifier _SafeCls_3685 = "_-g5"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_4688 = "_-N2"
 * @identifier _SafeStr_5351 = "_-M2E"
 * @identifier _SafeStr_5672 = "_-B2T"
 * @identifier _SafeStr_5740 = "_-j1y"
 * @identifier _SafeStr_6051 = "_-g1Q"
 * @identifier _SafeStr_6155 = "_-g1N"
 * @identifier _SafeStr_6181 = "_-wN"
 * @identifier _SafeStr_6506 = "_-721"
 * @identifier _SafeStr_6820 = "_-1s"
 * @identifier _SafeStr_7006 = "_-o1D"
 * @identifier _SafeStr_7296 = "_-X2S"
 * @identifier _SafeStr_8148 = "_-Rp"
 * @identifier _SafeStr_9452 = "_-t7"
 * @identifier _SafeStr_10609 = "_-F1w"
 */
