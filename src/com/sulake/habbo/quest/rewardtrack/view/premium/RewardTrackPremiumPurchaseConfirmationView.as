package com.sulake.habbo.quest.rewardtrack.view.premium
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.quest.rewardtrack.RewardTrackController;
   import com.sulake.habbo.quest.rewardtrack.data.RewardTrack;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class RewardTrackPremiumPurchaseConfirmationView implements _SafeCls_47
   {
      
      private static const RETRY_ENABLE_DELAY_MS:int = 500;
      
      private var _SafeStr_4593:RewardTrackController;
      
      private var _SafeStr_4821:RewardTrack;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5093:Timer;
      
      private var _SafeStr_6547:Boolean;
      
      private var _disposed:Boolean;
      
      public function RewardTrackPremiumPurchaseConfirmationView(param1:RewardTrackController, param2:RewardTrack)
      {
         super();
         _SafeStr_4593 = param1;
         _SafeStr_4821 = param2;
         _window = _SafeStr_4593.windowManager.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("reward_track_premium_purchase_confirmation_xml").content),1) as _SafeCls_1828;
         _window.enableLookupCache();
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         cancelButton.addEventListener("WME_CLICK",onWindowClose);
         confirmButton.addEventListener("WME_CLICK",onConfirmClicked);
         initializeUI();
      }
      
      private function initializeUI() : void
      {
         boostBenefitText.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("reward_track.premium.confirm.benefit.boost","","percent",Math.round((_SafeStr_4821.taskPointsBoost - 1) * 100));
         instantPointsBenefitText.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("reward_track.premium.confirm.benefit.instant_points","","points",_SafeStr_4821.instantPoints);
         boostBenefitRow.visible = _SafeStr_4821.taskPointsBoost > 1;
         rewardsBenefitRow.visible = _SafeStr_4821.hasPremiumPrizes;
         instantPointsBenefitRow.visible = _SafeStr_4821.instantPoints > 0;
         tasksBenefitRow.visible = _SafeStr_4821.hasPremiumTasks;
         levelsBenefitRow.visible = _SafeStr_4821.hasPremiumLevels;
         priceCreditsText.text = String(_SafeStr_4821.costCredits);
         priceDiamondsText.text = String(_SafeStr_4821.costDiamonds);
         priceCreditsText.visible = _SafeStr_4821.costCredits > 0;
         creditsIcon.visible = _SafeStr_4821.costCredits > 0;
         priceDiamondsText.visible = _SafeStr_4821.costDiamonds > 0;
         diamondsIcon.visible = _SafeStr_4821.costDiamonds > 0;
         pricePlusText.visible = _SafeStr_4821.costCredits > 0 && _SafeStr_4821.costDiamonds > 0;
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_window.parent == null)
         {
            _loc1_ = _SafeStr_4593.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
         _window.center();
         _window.activate();
      }
      
      public function purchaseFailed() : void
      {
         if(_SafeStr_5093 != null)
         {
            _SafeStr_5093.stop();
            _SafeStr_5093.removeEventListener("timerComplete",onRetryTimerComplete);
         }
         _SafeStr_5093 = new Timer(500,1);
         _SafeStr_5093.addEventListener("timerComplete",onRetryTimerComplete);
         _SafeStr_5093.start();
      }
      
      private function onConfirmClicked(param1:WindowMouseEvent) : void
      {
         setPending(true);
         _SafeStr_4593.purchasePremium(_SafeStr_4821.id);
      }
      
      private function onRetryTimerComplete(param1:TimerEvent) : void
      {
         _SafeStr_5093.removeEventListener("timerComplete",onRetryTimerComplete);
         _SafeStr_5093 = null;
         setPending(false);
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(_SafeStr_6547)
         {
            return;
         }
         _SafeStr_4593.closePremiumPurchaseConfirmation();
      }
      
      public function setPending(param1:Boolean) : void
      {
         _SafeStr_6547 = param1;
         if(_SafeStr_6547)
         {
            confirmButton.disable();
            cancelButton.disable();
            closeButton.disable();
            return;
         }
         confirmButton.enable();
         cancelButton.enable();
         closeButton.enable();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_5093 != null)
         {
            _SafeStr_5093.stop();
            _SafeStr_5093.removeEventListener("timerComplete",onRetryTimerComplete);
            _SafeStr_5093 = null;
         }
         closeButton.removeEventListener("WME_CLICK",onWindowClose);
         cancelButton.removeEventListener("WME_CLICK",onWindowClose);
         confirmButton.removeEventListener("WME_CLICK",onConfirmClicked);
         if(_window.parent != null)
         {
            _SafeCls_1828(_window.parent).removeChild(_window);
         }
         _window.dispose();
         _window = null;
         _SafeStr_4593 = null;
         _SafeStr_4821 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get benefitsList() : IItemListWindow
      {
         return _window.findChildByName("benefits") as IItemListWindow;
      }
      
      private function get boostBenefitRow() : _SafeCls_1728
      {
         return benefitsList.findChildByName("benefit_boost_row");
      }
      
      private function get boostBenefitText() : ITextWindow
      {
         return benefitsList.findChildByName("benefit_boost_txt") as ITextWindow;
      }
      
      private function get rewardsBenefitRow() : _SafeCls_1728
      {
         return benefitsList.findChildByName("benefit_rewards_row");
      }
      
      private function get rewardsBenefitText() : ITextWindow
      {
         return benefitsList.findChildByName("benefit_rewards_txt") as ITextWindow;
      }
      
      private function get instantPointsBenefitRow() : _SafeCls_1728
      {
         return benefitsList.findChildByName("benefit_instant_points_row");
      }
      
      private function get instantPointsBenefitText() : ITextWindow
      {
         return benefitsList.findChildByName("benefit_instant_points_txt") as ITextWindow;
      }
      
      private function get tasksBenefitRow() : _SafeCls_1728
      {
         return benefitsList.findChildByName("benefit_tasks_row");
      }
      
      private function get tasksBenefitText() : ITextWindow
      {
         return benefitsList.findChildByName("benefit_tasks_txt") as ITextWindow;
      }
      
      private function get levelsBenefitRow() : _SafeCls_1728
      {
         return benefitsList.findChildByName("benefit_levels_row");
      }
      
      private function get levelsBenefitText() : ITextWindow
      {
         return benefitsList.findChildByName("benefit_levels_txt") as ITextWindow;
      }
      
      private function get priceCreditsText() : ITextWindow
      {
         return _window.findChildByName("price_credits") as ITextWindow;
      }
      
      private function get pricePlusText() : ITextWindow
      {
         return _window.findChildByName("plus_txt") as ITextWindow;
      }
      
      private function get priceDiamondsText() : ITextWindow
      {
         return _window.findChildByName("price_diamonds") as ITextWindow;
      }
      
      private function get creditsIcon() : _SafeCls_1728
      {
         return _window.findChildByName("credits_icon");
      }
      
      private function get diamondsIcon() : _SafeCls_1728
      {
         return _window.findChildByName("diamonds_icon");
      }
      
      private function get cancelButton() : _SafeCls_2013
      {
         return _window.findChildByName("cancel_button") as _SafeCls_2013;
      }
      
      private function get confirmButton() : _SafeCls_2013
      {
         return _window.findChildByName("confirm_button") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4821 = "_-R22"
 * @identifier _SafeStr_5093 = "_-k15"
 * @identifier _SafeStr_6547 = "_-p1r"
 */
