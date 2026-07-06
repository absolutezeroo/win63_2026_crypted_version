package com.sulake.habbo.quest.rewardtrack.view.prizes
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.utils.WindowUtils;
   import com.sulake.habbo.quest.rewardtrack.RewardTrackController;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrack;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackPrize;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrackRewardDisplayWrapper;
   import com.sulake.habbo.window.widgets._SafeCls_3194;
   
   public class RewardTrackPrizeView implements _SafeCls_47
   {
      
      private static const _SafeStr_10533:int = 3;
      
      private var _SafeStr_4593:RewardTrackController;
      
      private var _SafeStr_4821:RewardTrack;
      
      private var _SafeStr_4765:RewardTrackPrize;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_8418:int;
      
      private var _disposed:Boolean;
      
      public function RewardTrackPrizeView(param1:_SafeCls_1828)
      {
         super();
         _window = param1.clone() as _SafeCls_1828;
         _SafeStr_8418 = productIcon.y;
         clickRegion.addEventListener("WME_CLICK",onClick);
      }
      
      public function initialize(param1:RewardTrackController, param2:RewardTrack, param3:RewardTrackPrize) : void
      {
         _SafeStr_4593 = param1;
         _SafeStr_4821 = param2;
         _SafeStr_4765 = param3;
         refresh();
      }
      
      public function refresh() : void
      {
         (productIcon.widget as _SafeCls_3194).productInfo = new RewardTrackRewardDisplayWrapper(_SafeStr_4765);
         quantityContainer.visible = _SafeStr_4765.rewardAmount > 1;
         quantityText.text = String(_SafeStr_4765.rewardAmount);
         productIcon.y = _SafeStr_4765.rewardAmount > 1 ? _SafeStr_8418 - 3 : _SafeStr_8418;
         refreshState();
      }
      
      public function refreshState() : void
      {
         claimedIcon.visible = _SafeStr_4765.claimed;
         lockedIcon.visible = _SafeStr_4765.isPremiumLocked(_SafeStr_4821);
         if(_SafeStr_4765.claimed)
         {
            clickRegion.toolTipCaption = "${reward_track.rewards.reward_tooltip.claimed}";
         }
         else if(_SafeStr_4765.isPremiumLocked(_SafeStr_4821))
         {
            clickRegion.toolTipCaption = "${reward_track.rewards.reward_tooltip.premium}";
         }
         else if(!_SafeStr_4765.isAvailable(_SafeStr_4821))
         {
            clickRegion.toolTipCaption = "${reward_track.rewards.reward_tooltip.not_enough_points}";
         }
         else
         {
            clickRegion.toolTipCaption = "${reward_track.rewards.reward_tooltip.claim}";
         }
         WindowUtils.disableSection(_window,!_SafeStr_4765.hasEnoughPoints(_SafeStr_4821),0.75);
      }
      
      public function clear() : void
      {
         _SafeStr_4593 = null;
         _SafeStr_4821 = null;
         _SafeStr_4765 = null;
         _window.visible = false;
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4765 == null)
         {
            return;
         }
         if(_SafeStr_4765.claimed)
         {
            return;
         }
         if(_SafeStr_4765.isPremiumLocked(_SafeStr_4821))
         {
            _SafeStr_4593.openPremiumPurchaseConfirmation(_SafeStr_4821);
            return;
         }
         if(_SafeStr_4765.isClaimable(_SafeStr_4821))
         {
            _SafeStr_4593.claimPrize(_SafeStr_4821.id,_SafeStr_4765.id);
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_window.parent != null)
         {
            _SafeCls_1828(_window.parent).removeChild(_window);
         }
         clickRegion.removeEventListener("WME_CLICK",onClick);
         _window.dispose();
         _window = null;
         _SafeStr_4593 = null;
         _SafeStr_4821 = null;
         _SafeStr_4765 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get prize() : RewardTrackPrize
      {
         return _SafeStr_4765;
      }
      
      private function get clickRegion() : IRegionWindow
      {
         return _window.findChildByName("click_region") as IRegionWindow;
      }
      
      private function get productIcon() : _SafeCls_2270
      {
         return _window.findChildByName("product_icon") as _SafeCls_2270;
      }
      
      private function get quantityContainer() : _SafeCls_1828
      {
         return _window.findChildByName("quantity_container") as _SafeCls_1828;
      }
      
      private function get quantityText() : ITextWindow
      {
         return quantityContainer.getChildAt(0) as ITextWindow;
      }
      
      private function get lockedIcon() : _SafeCls_1728
      {
         return _window.findChildByName("locked_icon");
      }
      
      private function get claimedIcon() : _SafeCls_1728
      {
         return _window.findChildByName("claimed_icon");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3194 = "_-12K"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4765 = "_-I1m"
 * @identifier _SafeStr_4821 = "_-R22"
 * @identifier _SafeStr_8418 = "_-i11"
 * @identifier _SafeStr_10533 = "_-DS"
 */
