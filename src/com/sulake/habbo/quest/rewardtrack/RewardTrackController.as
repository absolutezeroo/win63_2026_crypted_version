package com.sulake.habbo.quest.rewardtrack
{
   import _SafePkg_2623._SafeCls_3538;
   import _SafePkg_2623._SafeCls_2641;
   import _SafePkg_2623._SafeCls_2628;
   import _SafePkg_2623._SafeCls_3769;
   import _SafePkg_2623._SafeCls_2622;
   import _SafePkg_2744._SafeCls_3829;
   import _SafePkg_2744._SafeCls_3753;
   import _SafePkg_2744._SafeCls_3381;
   import _SafePkg_2744._SafeCls_2743;
   import _SafePkg_2795._SafeCls_2794;
   import _SafePkg_2795._SafeCls_3341;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.quest.HabboQuestEngine;
   import com.sulake.habbo.quest.events.UnseenRewardTrackRewardsCountUpdateEvent;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrack;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackPrize;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackTask;
   import com.sulake.habbo.quest.rewardtrack.view.RewardTrackView;
   import com.sulake.habbo.quest.rewardtrack.view.premium.RewardTrackPremiumPurchaseConfirmationView;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import flash.desktop.Clipboard;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   
   public class RewardTrackController extends _SafeCls_50 implements ILinkEventTracker, IRewardTrackController, _SafeCls_47, _SafeCls_64
   {
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private static const FREE_CLAIM_NOTIFICATION_ICON:String = "reward_track_free_track";
      
      private static const PREMIUM_CLAIM_NOTIFICATION_ICON:String = "reward_track_premium_track";
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _windowManager:_SafeCls_63;
      
      private var _questEngine:HabboQuestEngine;
      
      private var _SafeStr_5633:Vector.<RewardTrack>;
      
      private var _SafeStr_5978:Dictionary;
      
      private var _SafeStr_5578:RewardTrackView;
      
      private var _SafeStr_5804:RewardTrackPremiumPurchaseConfirmationView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_9239:int = -1;
      
      private var _disposed:Boolean;
      
      public function RewardTrackController(param1:HabboQuestEngine, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _questEngine = param1;
         _SafeStr_5633 = new Vector.<RewardTrack>();
         _SafeStr_5978 = new Dictionary();
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_2743(onRewardTracks));
         _messageEvents.push(new _SafeCls_3381(onRewardTrackClaimResult));
         _messageEvents.push(new _SafeCls_3829(onRewardTrackProgress));
         _messageEvents.push(new _SafeCls_3753(onRewardTrackPremiumPurchaseResult));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
      }
      
      public function get linkPattern() : String
      {
         return "reward_track/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length >= 3 && _loc2_[1] == "open")
         {
            openRewardTrack(_loc2_[2]);
         }
      }
      
      public function openRewardTrack(param1:String) : void
      {
         var _loc4_:RewardTrack = getTrackById(param1);
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:Point = null;
         if(_SafeStr_5578 != null && !_SafeStr_5578.disposed)
         {
            _loc3_ = _SafeStr_5578.location;
            _SafeStr_5578.hide();
         }
         var _loc2_:RewardTrackView = _SafeStr_5978[param1] as RewardTrackView;
         if(_loc2_ == null || _loc2_.disposed)
         {
            _loc2_ = new RewardTrackView(this,_loc4_);
            _SafeStr_5978[param1] = _loc2_;
            _loc2_.initialize();
            _loc2_.center();
         }
         if(_loc3_ != null)
         {
            _loc2_.setLocation(_loc3_);
         }
         _loc2_.show();
         _loc2_.activate();
         _SafeStr_5578 = _loc2_;
      }
      
      public function claimPrize(param1:String, param2:String) : void
      {
         send(new _SafeCls_2794(param1,param2));
      }
      
      public function purchasePremium(param1:String) : void
      {
         send(new _SafeCls_3341(param1));
      }
      
      public function get canCopyDebugIds() : Boolean
      {
         return _questEngine.sessionDataManager.hasSecurity(4) || _questEngine.sessionDataManager.hasSecurity(5);
      }
      
      public function copyTrackId(param1:String) : void
      {
         copyDebugId(param1,"${reward_track.debug.copy_track_id.success}");
      }
      
      public function copyTaskId(param1:String) : void
      {
         copyDebugId(param1,"${reward_track.debug.copy_task_id.success}");
      }
      
      public function openPremiumPurchaseConfirmation(param1:RewardTrack) : void
      {
         closePremiumPurchaseConfirmation();
         _SafeStr_5804 = new RewardTrackPremiumPurchaseConfirmationView(this,param1);
         _SafeStr_5804.show();
      }
      
      public function closePremiumPurchaseConfirmation() : void
      {
         if(_SafeStr_5804 != null)
         {
            _SafeStr_5804.dispose();
            _SafeStr_5804 = null;
         }
      }
      
      private function onRewardTracks(param1:_SafeCls_2743) : void
      {
         var _loc2_:_SafeCls_2622 = param1.getParser();
         var _loc3_:Boolean = _SafeStr_5578 != null && !_SafeStr_5578.disposed && _SafeStr_5578.isShowing();
         var _loc4_:Boolean = _SafeStr_5633.length > 0;
         if(_loc2_.reload || _loc2_.disabled || _loc4_)
         {
            disposeCachedViews();
            closePremiumPurchaseConfirmation();
         }
         _SafeStr_5633 = new Vector.<RewardTrack>();
         if(!_loc2_.disabled)
         {
            for each(var _loc5_ in _loc2_.tracks)
            {
               _SafeStr_5633.push(new RewardTrack(_loc5_));
            }
         }
         if(_loc2_.reload && _loc3_)
         {
            _windowManager.alert(_localizationManager.getLocalization("reward_track.reload.title","reward_track.reload.title"),_localizationManager.getLocalization("reward_track.reload.desc","reward_track.reload.desc"),0,null);
         }
         broadcastClaimableRewardsCount();
      }
      
      private function onRewardTrackProgress(param1:_SafeCls_3829) : void
      {
         var _loc4_:_SafeCls_3769 = param1.getParser();
         var _loc5_:RewardTrack = getTrackById(_loc4_.trackId);
         if(_loc5_ == null)
         {
            return;
         }
         var _loc3_:RewardTrackTask = _loc5_.getTaskById(_loc4_.taskId);
         var _loc6_:Boolean = _loc3_ != null && _loc3_.hasProgress;
         var _loc2_:Boolean = _loc3_ != null && _loc3_.isComplete;
         _loc3_ = _loc5_.updateProgress(_loc4_.taskId,_loc4_.progressCount,_loc4_.points);
         updateProgressViews(_loc5_,_loc3_,_loc6_,_loc2_);
         broadcastClaimableRewardsCount(false);
      }
      
      private function onRewardTrackClaimResult(param1:_SafeCls_3381) : void
      {
         var _loc2_:_SafeCls_2641 = param1.getParser();
         if(_loc2_.resultCode != 0)
         {
            showNotification(localizeResult("reward_track.claim.notification.fail.",_loc2_.resultCode));
            return;
         }
         var _loc3_:RewardTrack = getTrackById(_loc2_.trackId);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:RewardTrackPrize = _loc3_.markPrizeClaimed(_loc2_.rewardId);
         updatePrizeClaimViews(_loc3_,_loc4_);
         broadcastClaimableRewardsCount();
         showClaimSuccessNotification(_loc4_);
      }
      
      private function onRewardTrackPremiumPurchaseResult(param1:_SafeCls_3753) : void
      {
         var _loc2_:_SafeCls_3538 = param1.getParser();
         if(_loc2_.resultCode != 0)
         {
            showNotification(localizeResult("reward_track.premium.notification.fail.",_loc2_.resultCode));
            if(_SafeStr_5804 != null && !_SafeStr_5804.disposed)
            {
               _SafeStr_5804.purchaseFailed();
            }
            return;
         }
         var _loc3_:RewardTrack = getTrackById(_loc2_.trackId);
         if(_loc3_ == null)
         {
            closePremiumPurchaseConfirmation();
            return;
         }
         _loc3_.markPremiumPurchased(_loc2_.points);
         updatePremiumPurchaseViews(_loc3_);
         broadcastClaimableRewardsCount();
         closePremiumPurchaseConfirmation();
         showNotification("${reward_track.premium.notification.success}");
      }
      
      private function broadcastClaimableRewardsCount(param1:Boolean = true) : void
      {
         var _loc2_:int = 0;
         for each(var _loc3_ in _SafeStr_5633)
         {
            for each(var _loc4_ in _loc3_.prizes)
            {
               if(_loc4_.isClaimable(_loc3_))
               {
                  _loc2_ += 1;
               }
            }
         }
         if(!param1 && _loc2_ == _SafeStr_9239)
         {
            return;
         }
         _SafeStr_9239 = _loc2_;
         _questEngine.events.dispatchEvent(new UnseenRewardTrackRewardsCountUpdateEvent(_loc2_));
      }
      
      private function localizeResult(param1:String, param2:int) : String
      {
         var _loc3_:String = param1 + param2;
         return _localizationManager.getLocalization(_loc3_,_loc3_);
      }
      
      private function showClaimSuccessNotification(param1:RewardTrackPrize) : void
      {
         showNotification("${reward_track.claim.notification.success}",param1 != null && param1.premium ? "reward_track_premium_track" : "reward_track_free_track");
      }
      
      private function showNotification(param1:String, param2:String = null) : void
      {
         var _loc3_:BitmapData = null;
         if(_questEngine.notifications != null)
         {
            if(param2 == null)
            {
               _questEngine.notifications.addItem(param1,"info");
            }
            else
            {
               _loc3_ = (_windowManager.assets.getAssetByName(param2).content as BitmapData).clone();
               _questEngine.notifications.addItemWithBitmap(param1,"info",_loc3_);
            }
         }
      }
      
      private function copyDebugId(param1:String, param2:String) : void
      {
         if(!canCopyDebugIds)
         {
            return;
         }
         Clipboard.generalClipboard.clear();
         Clipboard.generalClipboard.setData("air:text",param1);
         showNotification(param2);
      }
      
      private function updateProgressViews(param1:RewardTrack, param2:RewardTrackTask, param3:Boolean, param4:Boolean) : void
      {
         var _loc5_:RewardTrackView = getTrackView(param1);
         if(_loc5_ != null)
         {
            _loc5_.taskProgressUpdated(param2,param3,param4);
         }
      }
      
      private function updatePrizeClaimViews(param1:RewardTrack, param2:RewardTrackPrize) : void
      {
         var _loc3_:RewardTrackView = getTrackView(param1);
         if(_loc3_ != null)
         {
            _loc3_.prizeClaimed(param2);
         }
      }
      
      private function updatePremiumPurchaseViews(param1:RewardTrack) : void
      {
         var _loc2_:RewardTrackView = getTrackView(param1);
         if(_loc2_ != null)
         {
            _loc2_.premiumPurchased();
         }
      }
      
      private function getTrackView(param1:RewardTrack) : RewardTrackView
      {
         var _loc2_:RewardTrackView = _SafeStr_5978[param1.id] as RewardTrackView;
         if(_loc2_ != null && !_loc2_.disposed && _loc2_.track == param1)
         {
            return _loc2_;
         }
         return null;
      }
      
      private function disposeCachedViews() : void
      {
         for each(var _loc1_ in _SafeStr_5978)
         {
            if(_loc1_ != null && !_loc1_.disposed)
            {
               _loc1_.dispose();
            }
         }
         _SafeStr_5978 = new Dictionary();
         _SafeStr_5578 = null;
      }
      
      public function update(param1:uint) : void
      {
         for each(var _loc2_ in _SafeStr_5978)
         {
            if(_loc2_ != null && !_loc2_.disposed)
            {
               _loc2_.update(param1);
            }
         }
      }
      
      public function getTrackById(param1:String) : RewardTrack
      {
         for each(var _loc2_ in _SafeStr_5633)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function isRewardTrackComplete(param1:String) : Boolean
      {
         var _loc2_:RewardTrack = getTrackById(param1);
         return _loc2_ != null && _loc2_.complete;
      }
      
      public function hasRewardTrack(param1:String) : Boolean
      {
         return getTrackById(param1) != null;
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communicationManager.connection.send(param1);
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.addHabboConnectionMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.removeHabboConnectionMessageEvent(param1);
      }
      
      override public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         context.removeLinkEventTracker(this);
         closePremiumPurchaseConfirmation();
         disposeCachedViews();
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _SafeStr_5633 = null;
         _communicationManager = null;
         _windowManager = null;
         _localizationManager = null;
         _questEngine = null;
         super.dispose();
      }
      
      override public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get tracks() : Vector.<RewardTrack>
      {
         return _SafeStr_5633;
      }
      
      public function get localizationManager() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get questEngine() : HabboQuestEngine
      {
         return _questEngine;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2622 = "_-le"
 * @identifier _SafeCls_2628 = "_-A1g"
 * @identifier _SafeCls_2641 = "_-91X"
 * @identifier _SafeCls_2743 = "_-u1P"
 * @identifier _SafeCls_2794 = "_-S1q"
 * @identifier _SafeCls_3341 = "_-nV"
 * @identifier _SafeCls_3381 = "_-o10"
 * @identifier _SafeCls_3538 = "_-42M"
 * @identifier _SafeCls_3753 = "_-a29"
 * @identifier _SafeCls_3769 = "_-P1r"
 * @identifier _SafeCls_3829 = "_-R2e"
 * @identifier _SafePkg_2623 = "_-Mx"
 * @identifier _SafePkg_2744 = "_-iv"
 * @identifier _SafePkg_2795 = "_-lJ"
 * @identifier _SafeStr_5578 = "_-612"
 * @identifier _SafeStr_5633 = "_-T2o"
 * @identifier _SafeStr_5804 = "_-R2B"
 * @identifier _SafeStr_5978 = "_-8t"
 * @identifier _SafeStr_9239 = "_-L2x"
 */
