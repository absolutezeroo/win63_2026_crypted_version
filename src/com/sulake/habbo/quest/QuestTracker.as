package com.sulake.habbo.quest
{
   import _SafePkg_1976._SafeCls_1975;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_3460;
   import com.sulake.habbo.communication.messages.outgoing.quest._SafeCls_3041;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import flash.utils.clearTimeout;
   import flash.utils.setTimeout;
   
   public class QuestTracker implements _SafeCls_47
   {
      
      private static const TRACKER_ANIMATION_STATUS_NONE:int = 0;
      
      private static const TRACKER_ANIMATION_STATUS_SLIDE_IN:int = 1;
      
      private static const TRACKER_ANIMATION_STATUS_SLIDE_OUT:int = 2;
      
      private static const TRACKER_ANIMATION_STATUS_COMPLETED_ANIMATION:int = 3;
      
      private static const TRACKER_ANIMATION_STATUS_PROGRESS_NUDGE:int = 4;
      
      private static const TRACKER_ANIMATION_STATUS_CLOSE_WAIT:int = 5;
      
      private static const TRACKER_ANIMATION_STATUS_PROMPT_ANIMATION:int = 6;
      
      private static const MAX_SUCCESS_FRAME:int = 6;
      
      private static const PROMPT_SEQUENCE_REPEATS:int = 4;
      
      private static const PROMPT_SEQUENCE_REPEATS_QUEST_OPEN:int = 2;
      
      private static const PROMPT_FRAME_LENGTH_IN_MSECS:int = 200;
      
      private static const PROMPT_DELAY_IN_MSECS:int = 10000;
      
      private static const PROMPT_DELAY_ON_QUEST_OPEN_IN_MSECS:int = 0;
      
      private static const NO_PROMPT_DELAY:int = -1;
      
      private static const PROGRESS_BAR_WIDTH:int = 162;
      
      private static const TRACKER_SLIDE_IN_SPEED:Number = 0.01;
      
      private static const TRACKER_SLIDE_OUT_SPEED:Number = 100;
      
      private static const COMPLETION_CLOSE_DELAY_IN_MSECS:int = 1000;
      
      private static const TOOLBAR_EXTENSION_ID_PREFIX:String = "quest_tracker_";
      
      private static const _SafeStr_10526:int = 10;
      
      private static var _SafeStr_8731:int = 0;
      
      private static const NUDGE_OFFSETS:Array = [-2,-3,-2,0,2,3,2,0,2,1,0,1];
      
      private static const _SafeStr_8468:Array = [1,1,2,2,3,3,4,4,5,5,6,6,4];
      
      private static const PROMPT_FRAMES:Array = ["a","b","c","d"];
      
      private static const PROGRESS_BAR_LOC:Point = new Point(10,87);
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_4764:_SafeCls_1975;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5331:Timer;
      
      private var _SafeStr_5984:ProgressBar;
      
      private var _trackerAnimationStatus:int = 0;
      
      private var _SafeStr_5942:int = 0;
      
      private var _remainingWait:int = 0;
      
      private var _successFrame:int = -1;
      
      private var _msecsUntilPrompt:int = -1;
      
      private var _promptFrame:int = -1;
      
      private var _msecsUntilNextPromptFrame:int;
      
      private var _SafeStr_7441:int;
      
      private var _SafeStr_9681:Boolean;
      
      private var _getNextQuestWhenCompletionAnimationFinishes:Boolean;
      
      private var _SafeStr_6022:Boolean = false;
      
      private var _SafeStr_7120:uint = 4294967295;
      
      private var _SafeStr_8224:int;
      
      public function QuestTracker(param1:HabboQuestEngine)
      {
         super();
         _questEngine = param1;
         _SafeStr_8224 = _SafeStr_8731;
         _SafeStr_8731 += 1;
      }
      
      public function dispose() : void
      {
         if(_questEngine)
         {
            _questEngine.toolbar.extensionView.detachExtension("quest_tracker_" + _SafeStr_8224);
         }
         _questEngine = null;
         _SafeStr_4764 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5331)
         {
            _SafeStr_5331.stop();
            _SafeStr_5331 = null;
         }
         if(_SafeStr_5984)
         {
            _SafeStr_5984.dispose();
            _SafeStr_5984 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _questEngine == null;
      }
      
      public function onQuestCompleted(param1:_SafeCls_1975, param2:Boolean) : void
      {
         if(_window)
         {
            clearPrompt();
            _SafeStr_4764 = param1;
            _SafeStr_5942 = 0;
            refreshTrackerDetails();
            _successFrame = 0;
            _trackerAnimationStatus = 3;
            _getNextQuestWhenCompletionAnimationFinishes = !param2;
         }
      }
      
      public function onQuestCancelled() : void
      {
         _SafeStr_4764 = null;
         if(_window)
         {
            clearPrompt();
            _SafeStr_5984.refresh(0,100,-1,0);
            _trackerAnimationStatus = 2;
         }
      }
      
      public function startDefaultCampaign(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Boolean = _questEngine.getInteger("new.identity",0) > 0;
         if(!_loc3_)
         {
            return;
         }
         if(_SafeStr_5331 == null && _loc3_ && param1 != "")
         {
            _loc2_ = _questEngine.getInteger("questing.startQuestDelayInSeconds",30);
            _SafeStr_5331 = new Timer(_loc2_ * 1000,1);
            _SafeStr_5331.addEventListener("timer",onStartQuestTimer);
            _SafeStr_5331.start();
            _SafeCls_51.log("Initialized start quest timer with period: " + _loc2_);
         }
      }
      
      public function onRoomExit() : void
      {
         if(_window != null && Boolean(_window.visible))
         {
            _window.findChildByName("more_info_txt").visible = false;
            _window.findChildByName("more_info_region").visible = false;
         }
      }
      
      public function onQuest(param1:_SafeCls_1975) : void
      {
         if(_SafeStr_5331 != null)
         {
            _SafeStr_5331.stop();
         }
         if(_SafeStr_7120 != 4294967295)
         {
            clearTimeout(_SafeStr_7120);
            _SafeStr_7120 = 4294967295;
         }
         var _loc2_:Boolean = _window && _window.visible;
         if(param1.waitPeriodSeconds > 0)
         {
            if(_loc2_)
            {
               setWindowVisible(false);
            }
            return;
         }
         _SafeStr_4764 = param1;
         prepareTrackerWindow();
         refreshTrackerDetails();
         refreshPromptFrames();
         setWindowVisible(true);
         hideSuccessFrames();
         if(_loc2_)
         {
            if(this._trackerAnimationStatus == 2)
            {
               this._trackerAnimationStatus = 1;
            }
            setupPrompt(_msecsUntilPrompt,4,false);
         }
         else
         {
            this._window.x = getOutScreenLocationX();
            this._trackerAnimationStatus = 1;
            setupPrompt(0,2,false);
         }
      }
      
      private function refreshPromptFrames() : void
      {
         var _loc1_:int = 0;
         if(!_questEngine.isQuestWithPrompts(_SafeStr_4764))
         {
            return;
         }
         _loc1_ = 0;
         while(_loc1_ < PROMPT_FRAMES.length)
         {
            _questEngine.setupPromptFrameImage(_window,_SafeStr_4764,PROMPT_FRAMES[_loc1_]);
            _loc1_++;
         }
      }
      
      private function prepareTrackerWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_1828(_questEngine.getXmlWindow("QuestTracker"));
         _window.findChildByName("more_info_region").procedure = onMoreInfo;
         hideSuccessFrames();
         _SafeStr_5984 = new ProgressBar(_questEngine,_SafeCls_1828(_window.findChildByName("content_cont")),162,"quests.tracker.progress",false,PROGRESS_BAR_LOC);
      }
      
      private function hideSuccessFrames() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 1;
         while(_loc1_ <= 6)
         {
            getSuccessFrame(_loc1_).visible = false;
            _loc1_++;
         }
      }
      
      private function hidePromptFrames() : void
      {
         var _loc1_:int = 0;
         _loc1_ = 0;
         while(_loc1_ < PROMPT_FRAMES.length)
         {
            getPromptFrame(PROMPT_FRAMES[_loc1_]).visible = false;
            _loc1_++;
         }
      }
      
      private function getSuccessFrame(param1:int) : _SafeCls_1728
      {
         return _window.findChildByName("success_pic_" + param1);
      }
      
      private function getPromptFrame(param1:String) : _SafeCls_1728
      {
         return _window.findChildByName("prompt_pic_" + param1);
      }
      
      private function refreshTrackerDetails() : void
      {
         _window.findChildByName("quest_header_txt").caption = _questEngine.localization.getLocalizationWithParams("quests.tracker.caption","","quest_name",_questEngine.getQuestName(_SafeStr_4764));
         _window.findChildByName("desc_txt").caption = _questEngine.getQuestDesc(_SafeStr_4764);
         _window.findChildByName("more_info_txt").visible = _questEngine.currentlyInRoom;
         _window.findChildByName("more_info_region").visible = _questEngine.currentlyInRoom;
         var _loc1_:int = Math.ceil(100 * _SafeStr_4764.completedSteps / _SafeStr_4764.totalSteps);
         _SafeStr_5984.refresh(_loc1_,100,_SafeStr_4764.id,0);
         _questEngine.setupQuestImage(_window,_SafeStr_4764);
      }
      
      private function onMoreInfo(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _questEngine.questController.questDetails.showDetails(_SafeStr_4764);
         }
      }
      
      public function forceWindowCloseAfterAnimationsFinished() : void
      {
         if(_trackerAnimationStatus == 0)
         {
            setWindowVisible(false);
            _SafeStr_6022 = false;
         }
         else
         {
            _SafeStr_6022 = true;
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(_window == null)
         {
            return;
         }
         _SafeStr_5984.updateView(param1);
         switch(_trackerAnimationStatus)
         {
            case 0:
               if(_msecsUntilPrompt != -1)
               {
                  _msecsUntilPrompt -= param1;
                  if(_msecsUntilPrompt < 0)
                  {
                     _msecsUntilPrompt = -1;
                     if(_SafeStr_4764 != null && _questEngine.isQuestWithPrompts(_SafeStr_4764))
                     {
                        if(_SafeStr_9681)
                        {
                           startNudge();
                           break;
                        }
                        _trackerAnimationStatus = 6;
                        _promptFrame = 0;
                        _msecsUntilNextPromptFrame = 200;
                     }
                  }
               }
               break;
            case 1:
               _loc4_ = getDefaultLocationX();
               _loc2_ = _window.x - _loc4_;
               if(_loc2_ > 0)
               {
                  _loc3_ = Math.max(1,Math.round(_loc2_ * param1 * 0.01));
                  _window.x -= _loc3_;
                  break;
               }
               _trackerAnimationStatus = 0;
               _window.x = _loc4_;
               break;
            case 2:
               _loc4_ = getOutScreenLocationX();
               _loc2_ = _window.width - _window.x;
               if(_loc2_ > 0)
               {
                  _loc3_ = Math.max(1,Math.round(param1 * 100 / _loc2_));
                  _window.x += _loc3_;
                  break;
               }
               _trackerAnimationStatus = 0;
               _window.x = _loc4_;
               setWindowVisible(false);
               break;
            case 3:
               hideSuccessFrames();
               getSuccessFrame(_SafeStr_8468[_successFrame]).visible = true;
               _successFrame = _successFrame + 1;
               if(_successFrame >= _SafeStr_8468.length)
               {
                  _trackerAnimationStatus = 5;
                  _remainingWait = 1000;
               }
               break;
            case 4:
               if(_SafeStr_5942 >= NUDGE_OFFSETS.length - 1)
               {
                  _window.x = getDefaultLocationX();
                  _trackerAnimationStatus = 0;
                  setupPrompt(10000,2,false);
                  break;
               }
               _window.x = getDefaultLocationX() + NUDGE_OFFSETS[_SafeStr_5942];
               _SafeStr_5942 = _SafeStr_5942 + 1;
               break;
            case 5:
               _remainingWait -= param1;
               if(_remainingWait < 0)
               {
                  _trackerAnimationStatus = 0;
                  if(_getNextQuestWhenCompletionAnimationFinishes && !_SafeStr_6022)
                  {
                     _SafeStr_7120 = setTimeout(onNewQuestNotReceived,600);
                     _questEngine.send(new _SafeCls_3460());
                     break;
                  }
                  setWindowVisible(false);
                  _SafeStr_6022 = false;
               }
               break;
            case 6:
               setQuestImageVisible(false);
               hidePromptFrames();
               _msecsUntilNextPromptFrame -= param1;
               getPromptFrame(PROMPT_FRAMES[_promptFrame]).visible = true;
               if(_msecsUntilNextPromptFrame < 0)
               {
                  _msecsUntilNextPromptFrame = 200;
                  _promptFrame = _promptFrame + 1;
                  if(_promptFrame >= PROMPT_FRAMES.length)
                  {
                     _promptFrame = 0;
                     _SafeStr_7441 = _SafeStr_7441 - 1;
                     if(_SafeStr_7441 < 1)
                     {
                        setupPrompt(10000,2,true);
                        _trackerAnimationStatus = 0;
                     }
                  }
               }
         }
      }
      
      private function onNewQuestNotReceived() : void
      {
         setWindowVisible(false);
         _SafeStr_6022 = false;
      }
      
      private function getDefaultLocationX() : int
      {
         return 0;
      }
      
      private function getOutScreenLocationX() : int
      {
         return _window.width + 10;
      }
      
      private function onStartQuestTimer(param1:TimerEvent) : void
      {
         if(this.hasBlockingWindow())
         {
            _SafeCls_51.log("Quest start blocked. Waiting some more");
            _SafeStr_5331.reset();
            _SafeStr_5331.start();
         }
         else
         {
            _questEngine.questController.questDetails.openForNextQuest = _questEngine.getBoolean("questing.showDetailsForNextQuest");
            _questEngine.send(new _SafeCls_3041(_questEngine.questController.getDefaultCampaign()));
         }
      }
      
      private function hasBlockingWindow() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_1829 = null;
         _loc2_ = 0;
         while(_loc2_ <= 2)
         {
            _loc1_ = _questEngine.windowManager.getDesktop(_loc2_);
            if(_loc1_ != null && hasBlockingWindowInLayer(_loc1_))
            {
               return true;
            }
            _loc2_++;
         }
         return false;
      }
      
      private function hasBlockingWindowInLayer(param1:_SafeCls_1828) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_1728 = null;
         while(_loc3_ < param1.numChildren)
         {
            _loc2_ = param1.getChildAt(_loc3_);
            if(_loc2_ != null && _loc2_.visible)
            {
               if(_loc2_ as _SafeCls_2110 != null)
               {
                  if(_loc2_.name != "mod_start_panel" && _loc2_.name != "_frame")
                  {
                     return true;
                  }
               }
               else if(_loc2_.name == "welcome_screen")
               {
                  return true;
               }
            }
            _loc3_++;
         }
         return false;
      }
      
      private function setQuestImageVisible(param1:Boolean) : void
      {
         _window.findChildByName("quest_pic_bitmap").visible = param1;
      }
      
      private function clearPrompt() : void
      {
         setupPrompt(-1,0,false);
      }
      
      private function setupPrompt(param1:int, param2:int, param3:Boolean) : void
      {
         setQuestImageVisible(true);
         hidePromptFrames();
         _msecsUntilPrompt = param1;
         _SafeStr_7441 = param2;
         _SafeStr_9681 = param3;
      }
      
      private function startNudge() : void
      {
         _SafeStr_5942 = 0;
         _trackerAnimationStatus = 4;
      }
      
      private function setWindowVisible(param1:Boolean) : void
      {
         _window.visible = param1;
         if(!param1)
         {
            _questEngine.toolbar.extensionView.detachExtension("quest_tracker_" + _SafeStr_8224);
         }
         else
         {
            _questEngine.toolbar.extensionView.attachExtension("quest_tracker_" + _SafeStr_8224,_window);
         }
      }
      
      public function get campaignChainCode() : String
      {
         if(_SafeStr_4764 == null)
         {
            return null;
         }
         return _SafeStr_4764.campaignChainCode;
      }
      
      public function get canBeDisposed() : Boolean
      {
         if(_SafeStr_4764 == null)
         {
            return true;
         }
         if(_window && !_window.visible && _trackerAnimationStatus == 0)
         {
            return true;
         }
         return false;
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
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3041 = "_-n1o"
 * @identifier _SafeCls_3460 = "_-B1Q"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4764 = "_-52v"
 * @identifier _SafeStr_5331 = "_-oX"
 * @identifier _SafeStr_5942 = "_-01M"
 * @identifier _SafeStr_5984 = "_-TF"
 * @identifier _SafeStr_6022 = "_-b24"
 * @identifier _SafeStr_7120 = "_-E9"
 * @identifier _SafeStr_7441 = "_-rm"
 * @identifier _SafeStr_8224 = "_-Gr"
 * @identifier _SafeStr_8468 = "_-71W"
 * @identifier _SafeStr_8731 = "_-61S"
 * @identifier _SafeStr_9681 = "_-t1k"
 * @identifier _SafeStr_10526 = "_-Z1h"
 */
