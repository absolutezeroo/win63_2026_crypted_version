package com.sulake.habbo.quest.rewardtrack.view.header
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.quest.rewardtrack.RewardTrackController;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrack;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class RewardTrackHeaderView implements _SafeCls_47
   {
      
      private var _SafeStr_4593:RewardTrackController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4821:RewardTrack;
      
      private var _disposed:Boolean;
      
      public function RewardTrackHeaderView(param1:RewardTrackController, param2:_SafeCls_1828, param3:RewardTrack)
      {
         super();
         _SafeStr_4593 = param1;
         _window = param2;
         _SafeStr_4821 = param3;
         initialize();
      }
      
      private function initialize() : void
      {
         refreshOwnAvatar();
         trackTitleText.text = localize("reward_track." + _SafeStr_4821.id + ".name");
         trackDescText.text = localize("reward_track." + _SafeStr_4821.id + ".desc");
         trackInstructionsText.text = localize("reward_track." + _SafeStr_4821.id + ".info");
         initializeStaffActions();
         refresh();
      }
      
      private function initializeStaffActions() : void
      {
         trackTitleRegion.interactiveCursorDisabled = !_SafeStr_4593.canCopyDebugIds;
         if(_SafeStr_4593.canCopyDebugIds)
         {
            trackTitleRegion.addEventListener("WME_CLICK",onTrackTitleClicked);
         }
      }
      
      public function refresh() : void
      {
         refreshPoints();
         refreshRewardsCollected();
      }
      
      public function refreshOwnAvatar() : void
      {
         ownAvatar.figure = _SafeStr_4593.questEngine.sessionDataManager.figure;
      }
      
      public function refreshPoints() : void
      {
         pointsTotalCollectedText.text = String(_SafeStr_4821.points);
      }
      
      public function refreshRewardsCollected() : void
      {
         rewardsCollectedText.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("reward_track.profile.rewards_collected","","progress",_SafeStr_4821.claimedPrizeCount,"total",_SafeStr_4821.totalPrizeCount);
      }
      
      private function localize(param1:String) : String
      {
         return _SafeStr_4593.localizationManager.getLocalization(param1,param1);
      }
      
      private function onTrackTitleClicked(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.copyTrackId(_SafeStr_4821.id);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         trackTitleRegion.removeEventListener("WME_CLICK",onTrackTitleClicked);
         _SafeStr_4593 = null;
         _window = null;
         _SafeStr_4821 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get ownAvatar() : _SafeCls_2592
      {
         return ownAvatarWidget.widget as _SafeCls_2592;
      }
      
      private function get ownAvatarWidget() : _SafeCls_2270
      {
         return _window.findChildByName("own_avatar") as _SafeCls_2270;
      }
      
      private function get trackTitleText() : ITextWindow
      {
         return _window.findChildByName("track_title_txt") as ITextWindow;
      }
      
      private function get trackTitleRegion() : IRegionWindow
      {
         return _window.findChildByName("track_title_region") as IRegionWindow;
      }
      
      private function get trackDescText() : ITextWindow
      {
         return _window.findChildByName("track_desc_txt") as ITextWindow;
      }
      
      private function get trackInstructionsText() : ITextWindow
      {
         return _window.findChildByName("track_instructions_txt") as ITextWindow;
      }
      
      private function get pointsTotalCollectedText() : ITextWindow
      {
         return _window.findChildByName("points_total_collected_txt") as ITextWindow;
      }
      
      private function get rewardsCollectedText() : ITextWindow
      {
         return _window.findChildByName("rewards_collected_txt") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4821 = "_-R22"
 */
