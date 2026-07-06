package com.sulake.habbo.catalog.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.utils.WindowUtils;
   import com.sulake.habbo.catalog.purse._SafeCls_1938;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import flash.display.BitmapData;
   
   public class HabbiconRewardPanelView implements _SafeCls_47
   {
      
      private var _SafeStr_4593:HabbiconController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4833:HabbiconSetModel;
      
      private var _SafeStr_6652:Function;
      
      private var _SafeStr_6934:_SafeCls_1728;
      
      private var _disposed:Boolean;
      
      public function HabbiconRewardPanelView(param1:HabbiconController, param2:_SafeCls_1828, param3:Function)
      {
         super();
         _SafeStr_4593 = param1;
         _window = param2;
         _SafeStr_6652 = param3;
         rewardHabbicon.disposesBitmap = true;
         rewardActionButton.addEventListener("WME_CLICK",onClaimClicked);
         if(rewardBuyButton != null)
         {
            rewardBuyButton.addEventListener("WME_CLICK",onBuyClicked);
         }
         if(_SafeStr_6652 != null && rewardTile != null)
         {
            _SafeStr_6934 = rewardHabbiconFrame ?? rewardHabbicon;
            _SafeStr_6934.addEventListener("WME_CLICK",onRewardTileClick);
         }
      }
      
      public function refresh(param1:HabbiconSetModel, param2:Boolean) : void
      {
         _SafeStr_4833 = param1;
         if(_SafeStr_4833 == null || _SafeStr_4833.rewardHabbicon == null)
         {
            rewardPanel.visible = false;
            if(rewardBuyContainer != null)
            {
               rewardBuyContainer.visible = false;
            }
            rewardActionButton.visible = false;
            rewardActionButton.caption = "${habbicon_reward.claim}";
            WindowUtils.disableSection(rewardActionButton,true);
            clearRewardBitmap();
            return;
         }
         var _loc3_:HabbiconEntryModel = _SafeStr_4833.rewardHabbicon;
         var _loc6_:Boolean = isRewardOwned(_loc3_);
         var _loc4_:Boolean = isRewardClaimable(_loc3_);
         var _loc7_:Boolean = isRewardBuyable(_SafeStr_4833,_loc3_);
         var _loc5_:String = _loc4_ ? _SafeStr_4593.localizationManager.getLocalization("habbicon_book.reward.claimable","Reward ready to claim.") : (_loc6_ ? _SafeStr_4593.localizationManager.getLocalization("habbicon_book.reward.claimed","Reward claimed.") : _SafeStr_4593.localizationManager.getLocalization("habbicon_book.reward.locked","Complete this set to unlock the reward."));
         rewardPanel.visible = true;
         updateRewardBitmap(_loc3_);
         rewardTitle.text = "${habbicon_book.reward.title}";
         rewardDescription.text = _loc5_;
         rewardActionButton.visible = true;
         rewardActionButton.caption = _loc6_ ? "${habbicon_reward.claimed}" : "${habbicon_reward.claim}";
         WindowUtils.disableSection(rewardActionButton,!_loc4_);
         if(rewardBuyContainer != null)
         {
            rewardBuyContainer.visible = _loc7_;
         }
         if(_loc7_)
         {
            rewardBuyPrice.text = formatPrice(_SafeStr_4833.priceCredits,_SafeStr_4833.priceActivityPoints);
            rewardBuyCurrencyIcon.style = getPriceIconStyle(_SafeStr_4833.priceCredits,_SafeStr_4833.priceActivityPoints,_SafeStr_4833.activityPointType);
            rewardBuyCurrencyIcon.fitToSize();
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         rewardActionButton.removeEventListener("WME_CLICK",onClaimClicked);
         if(rewardBuyButton != null)
         {
            rewardBuyButton.removeEventListener("WME_CLICK",onBuyClicked);
         }
         if(_SafeStr_6934 != null)
         {
            _SafeStr_6934.removeEventListener("WME_CLICK",onRewardTileClick);
            _SafeStr_6934 = null;
         }
         clearRewardBitmap();
         _SafeStr_4593 = null;
         _window = null;
         _SafeStr_4833 = null;
         _SafeStr_6652 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get rewardTile() : HabbiconTileView
      {
         return null;
      }
      
      public function update(param1:uint) : void
      {
      }
      
      private function updateRewardBitmap(param1:HabbiconEntryModel) : void
      {
         var _loc2_:BitmapData = HabbiconAssetManager.getPreviewBitmap(param1.habbiconId,false);
         clearRewardBitmap();
         rewardHabbicon.bitmap = _loc2_ != null ? _loc2_.clone() : new BitmapData(40,40,false,9408399);
         rewardHabbicon.visible = true;
         rewardHabbicon.invalidate();
      }
      
      private function clearRewardBitmap() : void
      {
         if(rewardHabbicon.bitmap != null)
         {
            rewardHabbicon.bitmap = null;
            rewardHabbicon.invalidate();
         }
      }
      
      private function isRewardOwned(param1:HabbiconEntryModel) : Boolean
      {
         return param1 != null && (param1.owned || param1.favorite);
      }
      
      private function isRewardClaimable(param1:HabbiconEntryModel) : Boolean
      {
         return param1 != null && param1.claimable && !isRewardOwned(param1);
      }
      
      private function isRewardBuyable(param1:HabbiconSetModel, param2:HabbiconEntryModel) : Boolean
      {
         return param1 != null && param1.canBuy && param2 != null && !param2.owned && !param2.favorite && !param2.claimable;
      }
      
      private function formatPrice(param1:int, param2:int) : String
      {
         if(param1 > 0 && param2 > 0)
         {
            return param1 + "c + " + param2;
         }
         if(param1 > 0)
         {
            return param1.toString();
         }
         return Math.max(0,param2).toString();
      }
      
      private function getPriceIconStyle(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:int = param2 > 0 ? param3 : 7;
         return _SafeCls_1938.getIconStyleFor(_loc4_,_SafeStr_4593.configuration,false);
      }
      
      private function onClaimClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:HabbiconEntryModel = _SafeStr_4833 != null ? _SafeStr_4833.rewardHabbicon : null;
         if(isRewardClaimable(_loc2_))
         {
            _SafeStr_4593.claimHabbicon(_loc2_.habbiconId);
         }
      }
      
      private function onBuyClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:HabbiconEntryModel = _SafeStr_4833 != null ? _SafeStr_4833.rewardHabbicon : null;
         if(isRewardBuyable(_SafeStr_4833,_loc2_))
         {
            _SafeStr_4593.openHabbiconSetPurchaseConfirmation(_SafeStr_4833);
         }
      }
      
      private function onRewardTileClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6652 != null && rewardTile != null)
         {
            _SafeStr_6652(rewardTile);
         }
      }
      
      private function get rewardPanel() : _SafeCls_1828
      {
         return _window.findChildByName("reward_panel") as _SafeCls_1828;
      }
      
      private function get rewardTitle() : ITextWindow
      {
         return _window.findChildByName("reward_title") as ITextWindow;
      }
      
      private function get rewardHabbiconFrame() : _SafeCls_1728
      {
         return _window.findChildByName("reward_habbicon_frame");
      }
      
      private function get rewardHabbicon() : _SafeCls_2133
      {
         return _window.findChildByName("reward_habbicon") as _SafeCls_2133;
      }
      
      private function get rewardDescription() : ITextWindow
      {
         return _window.findChildByName("reward_description") as ITextWindow;
      }
      
      private function get rewardActionButton() : _SafeCls_2013
      {
         return _window.findChildByName("reward_action_button") as _SafeCls_2013;
      }
      
      private function get rewardBuyContainer() : _SafeCls_1828
      {
         return _window.findChildByName("reward_buy_container") as _SafeCls_1828;
      }
      
      private function get rewardBuyPrice() : ITextWindow
      {
         return _window.findChildByName("reward_buy_price") as ITextWindow;
      }
      
      private function get rewardBuyCurrencyIcon() : IIconWindow
      {
         return _window.findChildByName("reward_buy_currency_icon") as IIconWindow;
      }
      
      private function get rewardBuyButton() : _SafeCls_2013
      {
         return _window.findChildByName("reward_buy_button") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1938 = "_-O17"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4833 = "_-Ep"
 * @identifier _SafeStr_6652 = "_-PO"
 * @identifier _SafeStr_6934 = "_-52n"
 */
