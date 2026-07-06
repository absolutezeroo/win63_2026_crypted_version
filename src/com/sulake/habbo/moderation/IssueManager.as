package com.sulake.habbo.moderation
{
   import _SafePkg_2384._SafeCls_3017;
   import _SafePkg_2384._SafeCls_3274;
   import _SafePkg_2384._SafeCls_3571;
   import _SafePkg_2384._SafeCls_3255;
   import _SafePkg_2384._SafeCls_2402;
   import _SafePkg_2231._SafeCls_3400;
   import _SafePkg_1753._SafeCls_1993;
   import _SafePkg_1753._SafeCls_3512;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.utils.StringUtil;
   import flash.events.Event;
   import flash.utils.Timer;
   
   public class IssueManager
   {
      
      public static const _SafeStr_11255:String = "issue_bundle_open";
      
      public static const BUNDLE_MY:String = "issue_bundle_my";
      
      public static const _SafeStr_11406:String = "issue_bundle_picked";
      
      public static const PRIORITY_UPDATE_INTERVAL_MS:int = 15000;
      
      public static const RESOLUTION_USELESS:int = 1;
      
      public static const RESOLUTION_RESOLVED:int = 3;
      
      private var _moderationManager:ModerationManager;
      
      private var _SafeStr_6139:IssueBrowser;
      
      private var _issues:_SafeCls_481;
      
      private var _bundles:_SafeCls_481;
      
      private var _SafeStr_6912:_SafeCls_481;
      
      private var _SafeStr_6009:Array;
      
      private var _SafeStr_6552:Array;
      
      private var _issueHandlers:_SafeCls_481;
      
      private var _SafeStr_8195:_SafeCls_481;
      
      private var _SafeStr_10172:int = 1;
      
      private var _SafeStr_10208:int;
      
      private var _SafeStr_8562:Timer;
      
      private var _issueListLimit:int;
      
      private var _SafeStr_7538:int;
      
      private var _SafeStr_7899:int;
      
      private var _windowWidth:int;
      
      private var _SafeStr_7884:int;
      
      private var _SafeStr_9094:Vector.<_SafeCls_1993>;
      
      public function IssueManager(param1:ModerationManager)
      {
         super();
         _moderationManager = param1;
         _issues = new _SafeCls_481();
         _bundles = new _SafeCls_481();
         _SafeStr_6912 = new _SafeCls_481();
         _SafeStr_6139 = new IssueBrowser(this,_moderationManager.windowManager,_moderationManager.assets);
         _SafeStr_6009 = [];
         _SafeStr_6552 = [];
         _issueHandlers = new _SafeCls_481();
         _SafeStr_8195 = new _SafeCls_481();
         _SafeStr_10208 = _moderationManager.getInteger("chf.score.updatefactor",60);
         _issueListLimit = _moderationManager.getInteger("max.call_for_help.results",200);
         _SafeStr_8562 = new Timer(15000,0);
         _SafeStr_8562.addEventListener("timer",updateIssueBrowser);
         _SafeStr_8562.start();
      }
      
      public function get issueListLimit() : int
      {
         return _issueListLimit;
      }
      
      public function init() : void
      {
         _SafeStr_6139.show();
      }
      
      public function pickBundle(param1:int, param2:String, param3:Boolean = false, param4:int = 0) : void
      {
         var _loc5_:IssueBundle = _bundles.getValue(param1) as IssueBundle;
         if(_loc5_ == null)
         {
            return;
         }
         sendPick(_loc5_.getIssueIds(),param3,param4,param2);
         _SafeStr_6009 = _SafeStr_6009.concat(_loc5_.getIssueIds());
      }
      
      public function autoPick(param1:String, param2:Boolean = false, param3:int = 0) : void
      {
         var _loc4_:IssueBundle = null;
         var _loc6_:* = null;
         var _loc5_:Array = _bundles.getValues();
         for each(_loc6_ in _loc5_)
         {
            if(_loc6_.state == 1 && (_loc4_ == null || isBundleHigherPriorityOrOlder(_loc6_,_loc4_)))
            {
               _loc4_ = _loc6_;
            }
         }
         if(_loc4_ == null)
         {
            return;
         }
         pickBundle(_loc4_.id,param1,param2,param3);
      }
      
      private function isBundleHigherPriorityOrOlder(param1:IssueBundle, param2:IssueBundle) : Boolean
      {
         if(param1.highestPriority < param2.highestPriority)
         {
            return true;
         }
         return param1.highestPriority == param2.highestPriority && param1.issueAgeInMilliseconds < param2.issueAgeInMilliseconds;
      }
      
      public function releaseAll() : void
      {
         var _loc3_:* = null;
         if(_bundles == null)
         {
            return;
         }
         var _loc1_:int = _moderationManager.sessionDataManager.userId;
         var _loc2_:Array = [];
         for each(_loc3_ in _bundles)
         {
            if(_loc3_.state == 2 && _loc3_.pickerUserId == _loc1_)
            {
               _loc2_ = _loc2_.concat(_loc3_.getIssueIds());
            }
         }
         sendRelease(_loc2_);
      }
      
      public function releaseBundle(param1:int) : void
      {
         if(_bundles == null)
         {
            return;
         }
         var _loc2_:IssueBundle = _bundles.getValue(param1) as IssueBundle;
         if(_loc2_ == null)
         {
            return;
         }
         sendRelease(_loc2_.getIssueIds());
      }
      
      private function sendRelease(param1:Array) : void
      {
         if(param1 == null || param1.length == 0 || _moderationManager == null || _moderationManager.connection == null)
         {
            return;
         }
         _moderationManager.connection.send(new _SafeCls_3017(param1));
         _SafeStr_6552 = _SafeStr_6552.concat(param1);
      }
      
      public function playSound(param1:_SafeCls_3400) : void
      {
         if(_issues[param1.issueId] != null)
         {
            return;
         }
         if(_SafeStr_6139 == null || !_SafeStr_6139.isOpen())
         {
            _moderationManager.soundManager.playSound("HBST_call_for_help");
         }
      }
      
      public function updateIssue(param1:_SafeCls_3400) : void
      {
         var _loc9_:IssueBundle = null;
         var _loc3_:* = null;
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:Boolean = false;
         var _loc7_:* = null;
         var _loc8_:int = 0;
         if(param1 == null)
         {
            return;
         }
         _issues.remove(param1.issueId);
         _issues.add(param1.issueId,param1);
         var _loc6_:int = _SafeStr_6912.getValue(param1.issueId);
         if(_loc6_ != 0)
         {
            _loc9_ = _bundles.getValue(_loc6_) as IssueBundle;
            if(_loc9_ != null)
            {
               if(_loc9_.matches(param1))
               {
                  _loc9_.updateIssue(param1);
               }
               else
               {
                  _loc9_.removeIssue(param1.issueId);
                  if(_loc9_.getIssueCount() == 0)
                  {
                     _bundles.remove(_loc9_.id);
                     removeHandler(_loc9_.id);
                  }
                  _SafeStr_6912.remove(param1.issueId);
                  _loc9_ = null;
               }
            }
         }
         if(param1.state == 3)
         {
            _issues.remove(param1.issueId);
            return;
         }
         if(_loc9_ == null)
         {
            for each(_loc3_ in _bundles)
            {
               if(_loc3_.matches(param1))
               {
                  _loc9_ = _loc3_;
                  _loc9_.updateIssue(param1);
                  _SafeStr_6912.add(param1.issueId,_loc9_.id);
                  break;
               }
            }
         }
         if(_loc9_ == null)
         {
            _loc6_ = _SafeStr_10172++;
            _loc9_ = new IssueBundle(_loc6_,param1);
            _SafeStr_6912.add(param1.issueId,_loc6_);
            _bundles.add(_loc6_,_loc9_);
         }
         if(_loc9_ == null)
         {
            return;
         }
         if(_SafeStr_6009.indexOf(param1.issueId) != -1)
         {
            handleBundle(_loc9_.id);
            _loc2_ = _moderationManager.sessionDataManager.userId;
            if(_loc2_ != param1.pickerUserId)
            {
               if(param1.state == 2)
               {
                  unhandleBundle(_loc9_.id);
               }
            }
         }
         if(param1.state == 1)
         {
            _loc4_ = getBundles("issue_bundle_my");
            _loc5_ = false;
            for each(_loc7_ in _loc4_)
            {
               if(_loc7_.matches(param1,true))
               {
                  _loc5_ = true;
                  break;
               }
            }
            _loc8_ = _SafeStr_6552.indexOf(param1.issueId);
            if(_loc8_ == -1 && _loc5_)
            {
               sendPick([param1.issueId],false,0,"matches bundle with issue: " + _loc7_.getHighestPriorityIssue().issueId);
            }
            else
            {
               _SafeStr_6552.splice(_loc8_,1);
            }
         }
         updateHandler(_loc9_.id);
         _SafeStr_6139.update();
      }
      
      public function updateIssueBrowser(param1:Event = null) : void
      {
         if(_moderationManager == null)
         {
            return;
         }
         if(_SafeStr_6139 != null)
         {
            _SafeStr_6139.update();
         }
      }
      
      private function updateHandler(param1:int) : void
      {
         var _loc2_:IIssueHandler = _issueHandlers.getValue(param1);
         if(_loc2_ != null)
         {
            _loc2_.updateIssuesAndMessages();
         }
      }
      
      public function removeHandler(param1:int) : void
      {
         var _loc2_:IIssueHandler = _issueHandlers.remove(param1);
         if(_loc2_ != null)
         {
            _loc2_.dispose();
            _loc2_ = null;
         }
      }
      
      public function addModActionView(param1:int, param2:ModActionCtrl) : void
      {
         _SafeStr_8195.add(param1,param2);
      }
      
      public function removeModActionView(param1:int) : void
      {
         _SafeStr_8195.remove(param1);
      }
      
      public function removeIssue(param1:int) : void
      {
         var _loc3_:IssueBundle = null;
         if(_issues == null)
         {
            return;
         }
         var _loc2_:int = _SafeStr_6912.getValue(param1);
         if(_loc2_ != 0)
         {
            _loc3_ = _bundles.getValue(_loc2_) as IssueBundle;
            if(_loc3_ != null)
            {
               _loc3_.removeIssue(param1);
               if(_loc3_.getIssueCount() == 0)
               {
                  _bundles.remove(_loc3_.id);
               }
            }
         }
         _issues.remove(param1);
         _SafeStr_6139.update();
      }
      
      public function getBundles(param1:String) : Array
      {
         var _loc4_:* = null;
         if(_bundles == null)
         {
            return [];
         }
         var _loc3_:Array = [];
         var _loc2_:int = _moderationManager.sessionDataManager.userId;
         for each(_loc4_ in _bundles)
         {
            switch(param1)
            {
               case "issue_bundle_open":
                  if(_loc4_.state == 1)
                  {
                     _loc3_.push(_loc4_);
                  }
                  break;
               case "issue_bundle_my":
                  if(_loc4_.state == 2 && _loc4_.pickerUserId == _loc2_)
                  {
                     _loc3_.push(_loc4_);
                  }
                  break;
               case "issue_bundle_picked":
                  if(_loc4_.state == 2 && _loc4_.pickerUserId != _loc2_)
                  {
                     _loc3_.push(_loc4_);
                  }
            }
         }
         return _loc3_;
      }
      
      public function handleBundle(param1:int) : void
      {
         var _loc5_:IssueBundle = _bundles.getValue(param1) as IssueBundle;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc4_:IIssueHandler = new IssueHandler(_moderationManager,_loc5_,_SafeStr_9094,_SafeStr_7538,_SafeStr_7899,_windowWidth,_SafeStr_7884);
         _moderationManager.windowTracker.show(_loc4_ as ITrackedWindow,null,false,false,false,true,_SafeStr_7538,_SafeStr_7899,_windowWidth,_SafeStr_7884);
         removeHandler(param1);
         _issueHandlers.add(param1,_loc4_);
         var _loc2_:Array = [];
         for each(var _loc3_ in _SafeStr_6009)
         {
            if(!_loc5_.contains(_loc3_))
            {
               _loc2_ = _loc2_.concat(_loc3_);
            }
         }
         _SafeStr_6009 = _loc2_;
      }
      
      public function unhandleBundle(param1:int) : void
      {
         var _loc3_:IssueBundle = _bundles.getValue(param1) as IssueBundle;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:ITrackedWindow = _issueHandlers.remove(param1);
         if(_loc2_ != null)
         {
            _loc2_.dispose();
         }
      }
      
      public function closeBundle(param1:int, param2:int) : void
      {
         var _loc3_:IssueBundle = _bundles.getValue(param1) as IssueBundle;
         if(_loc3_ == null)
         {
            return;
         }
         sendClose(_loc3_.getIssueIds(),param2);
      }
      
      public function closeDefaultAction(param1:int, param2:int) : void
      {
         var _loc6_:IssueBundle = _bundles.getValue(param1) as IssueBundle;
         if(_loc6_ == null)
         {
            return;
         }
         var _loc5_:int = _loc6_.getHighestPriorityIssue().issueId;
         var _loc4_:Array = [];
         for each(var _loc3_ in _loc6_.getIssueIds())
         {
            if(_loc3_ != _loc5_)
            {
               _loc4_.push(_loc3_);
            }
         }
         sendCloseDefaultAction(_loc5_,_loc4_,param2);
      }
      
      public function requestSanctionData(param1:int, param2:int) : void
      {
         var _loc3_:IssueBundle = _bundles.getValue(param1) as IssueBundle;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.getHighestPriorityIssue() != null)
         {
            _moderationManager.connection.send(new _SafeCls_3255(_loc3_.getHighestPriorityIssue().issueId,-1,param2));
         }
      }
      
      public function requestSanctionDataForAccount(param1:int, param2:int) : void
      {
         _moderationManager.connection.send(new _SafeCls_3255(-1,param1,param2));
      }
      
      public function updateSanctionData(param1:int, param2:int, param3:_SafeCls_3512) : void
      {
         var _loc4_:IIssueHandler = null;
         var _loc5_:ModActionCtrl = null;
         var _loc6_:String = param3.name + (param3.avatarOnly ? " (avatar) " : " ");
         if(param3.sanctionLengthInHours > 24)
         {
            _loc6_ += param3.sanctionLengthInHours / 24 + " days";
         }
         else
         {
            _loc6_ += param3.sanctionLengthInHours + "h";
         }
         if(!StringUtil.isEmpty(param3.tradeLockInfo))
         {
            _loc6_ += " & " + param3.tradeLockInfo;
         }
         if(!StringUtil.isEmpty(param3.machineBanInfo))
         {
            _loc6_ += " & " + param3.machineBanInfo;
         }
         if(param1 > 0)
         {
            for each(var _loc7_ in _bundles)
            {
               if(_loc7_.contains(param1))
               {
                  _loc4_ = _issueHandlers.getValue(_loc7_.id);
                  if(_loc4_ != null)
                  {
                     _loc4_.showDefaultSanction(param2,_loc6_);
                  }
               }
            }
         }
         else
         {
            _loc5_ = _SafeStr_8195.getValue(param2);
            if(_loc5_ != null)
            {
               _loc5_.showDefaultSanction(param2,_loc6_);
            }
         }
      }
      
      private function sendClose(param1:Array, param2:int) : void
      {
         if(param1 == null || _moderationManager == null || _moderationManager.connection == null)
         {
            return;
         }
         _moderationManager.connection.send(new _SafeCls_3571(param1,param2));
      }
      
      private function sendPick(param1:Array, param2:Boolean, param3:int, param4:String) : void
      {
         if(param1 == null || _moderationManager == null || _moderationManager.connection == null)
         {
            return;
         }
         _moderationManager.connection.send(new _SafeCls_3274(param1,param2,param3,param4));
      }
      
      private function sendCloseDefaultAction(param1:int, param2:Array, param3:int) : void
      {
         _moderationManager.connection.send(new _SafeCls_2402(param1,param2,param3));
      }
      
      public function autoHandle(param1:int) : void
      {
         var _loc3_:IssueBundle = null;
         var _loc5_:* = null;
         var _loc4_:Array = _bundles.getValues();
         var _loc2_:int = _moderationManager.sessionDataManager.userId;
         for each(_loc5_ in _loc4_)
         {
            if(_loc5_.state == 2 && _loc5_.pickerUserId == _loc2_ && _loc5_.id != param1 && (_loc3_ == null || _loc5_.highestPriority < _loc3_.highestPriority))
            {
               _loc3_ = _loc5_;
            }
         }
         if(_loc3_ == null)
         {
            autoPick("issue manager pick next");
            return;
         }
         handleBundle(_loc3_.id);
      }
      
      public function issuePickFailed(param1:Array) : Boolean
      {
         var _loc6_:* = null;
         var _loc4_:int = 0;
         var _loc10_:String = null;
         var _loc2_:int = 0;
         var _loc13_:IssueBundle = null;
         var _loc5_:* = null;
         var _loc11_:Array = null;
         var _loc12_:int = 0;
         var _loc8_:int = 0;
         var _loc3_:IIssueHandler = null;
         if(!param1)
         {
            return false;
         }
         var _loc7_:Boolean = false;
         var _loc9_:int = _moderationManager.sessionDataManager.userId;
         for each(_loc6_ in param1)
         {
            _loc4_ = _loc6_.issueId;
            _loc10_ = _loc6_.pickerUserName;
            _loc2_ = _loc6_.pickerUserId;
            if(_loc2_ != -1 && _loc2_ != _loc9_)
            {
               _loc7_ = true;
            }
            _loc13_ = null;
            for each(_loc5_ in _bundles)
            {
               _loc11_ = _loc5_.getIssueIds();
               if(_loc11_ != null)
               {
                  for each(_loc12_ in _loc11_)
                  {
                     if(_loc4_ == _loc12_)
                     {
                        _loc13_ = _loc5_;
                        break;
                     }
                  }
               }
            }
            if(_loc13_ != null)
            {
               _loc8_ = _loc13_.id;
               _loc3_ = _issueHandlers.getValue(_loc8_);
               if(_loc3_ != null)
               {
                  _loc3_.dispose();
               }
               releaseBundle(_loc8_);
            }
         }
         return _loc7_;
      }
      
      public function setToolPreferences(param1:int, param2:int, param3:int, param4:int) : void
      {
         _SafeStr_7538 = param1;
         _SafeStr_7899 = param2;
         _SafeStr_7884 = param3;
         _windowWidth = param4;
      }
      
      public function setCfhTopics(param1:Vector.<_SafeCls_1993>) : void
      {
         this._SafeStr_9094 = param1;
      }
      
      public function getCfhTopics() : Vector.<_SafeCls_1993>
      {
         return _SafeStr_9094;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1993 = "_-TN"
 * @identifier _SafeCls_2402 = "_-z18"
 * @identifier _SafeCls_3017 = "_-01q"
 * @identifier _SafeCls_3255 = "_-a10"
 * @identifier _SafeCls_3274 = "_-527"
 * @identifier _SafeCls_3400 = "_-71T"
 * @identifier _SafeCls_3512 = "_-VD"
 * @identifier _SafeCls_3571 = "_-A1E"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafePkg_2384 = "_-81L"
 * @identifier _SafeStr_6009 = "_-812"
 * @identifier _SafeStr_6139 = "_-h1h"
 * @identifier _SafeStr_6552 = "_-Q1u"
 * @identifier _SafeStr_6912 = "_-wL"
 * @identifier _SafeStr_7538 = "_-6K"
 * @identifier _SafeStr_7884 = "_-Cm"
 * @identifier _SafeStr_7899 = "_-Bl"
 * @identifier _SafeStr_8195 = "_-E1E"
 * @identifier _SafeStr_8562 = "_-f15"
 * @identifier _SafeStr_9094 = "_-I12"
 * @identifier _SafeStr_10172 = "_-9N"
 * @identifier _SafeStr_10208 = "_-g1R"
 * @identifier _SafeStr_11255 = "_-aq"
 * @identifier _SafeStr_11406 = "_-N10"
 */
