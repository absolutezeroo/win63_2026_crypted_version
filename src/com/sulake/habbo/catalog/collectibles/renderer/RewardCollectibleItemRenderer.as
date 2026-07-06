package com.sulake.habbo.catalog.collectibles.renderer
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.renderer.model.BaseItemWrapper;
   import com.sulake.habbo.catalog.collectibles.tabs.RewardClaimsTab;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2582;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4483;
   import com.sulake.habbo.localization._SafeCls_85;
   
   public class RewardCollectibleItemRenderer extends AbstractCollectibleItemRenderer
   {
      
      protected var _SafeStr_10299:RewardClaimsTab;
      
      protected var _rewardClaim:_SafeCls_4483;
      
      private var _SafeStr_8370:BaseItemWrapper;
      
      public function RewardCollectibleItemRenderer(param1:CollectiblesController, param2:_SafeCls_4483, param3:_SafeCls_1828, param4:RewardClaimsTab)
      {
         _SafeStr_10299 = param4;
         _rewardClaim = param2;
         _SafeStr_8370 = new BaseItemWrapper(param2.claimItem);
         super(param1,_SafeStr_8370,param3);
      }
      
      override protected function onClick(param1:WindowMouseEvent) : void
      {
      }
      
      override public function updateVisuals() : void
      {
         nameText.caption = _SafeStr_4593.getProductName(_SafeStr_8370);
         amountText.caption = "x" + (_rewardClaim.claimLimit - _rewardClaim.claimedAmount);
         collectionText.caption = "<b>" + localization.getLocalization("collectibles.claim.collection") + "</b> " + collectionName;
         walletText.caption = _rewardClaim.wallet;
      }
      
      public function updateExpiresText(param1:String) : void
      {
         expiresText.caption = "<b>" + localization.getLocalization("collectibles.claim.expiration") + "</b> " + param1;
      }
      
      public function get item() : _SafeCls_2582
      {
         return (renderableItem as BaseItemWrapper).baseItem;
      }
      
      public function get rewardClaim() : _SafeCls_4483
      {
         return _rewardClaim;
      }
      
      override protected function get borderOutline() : _SafeCls_2254
      {
         return container.findChildByName("border_outline") as _SafeCls_2254;
      }
      
      override protected function get borderBackground() : _SafeCls_2254
      {
         return container.findChildByName("border_background") as _SafeCls_2254;
      }
      
      override protected function get amountText() : ITextWindow
      {
         return container.findChildByTag("AMOUNT_TITLE") as ITextWindow;
      }
      
      override protected function get amountTextBorder() : _SafeCls_2254
      {
         return container.findChildByName("text_border") as _SafeCls_2254;
      }
      
      override protected function get bitmapWindow() : _SafeCls_2133
      {
         return container.findChildByTag("BITMAP") as _SafeCls_2133;
      }
      
      override protected function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return container.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
      }
      
      override protected function get badgeImageWindow() : _SafeCls_2270
      {
         return container.findChildByName("badge_image_widget") as _SafeCls_2270;
      }
      
      override protected function get petImageWindow() : _SafeCls_2270
      {
         return container.findChildByName("pet_image_widget") as _SafeCls_2270;
      }
      
      private function get nameText() : ITextWindow
      {
         return container.findChildByTag("NAME_TITLE") as ITextWindow;
      }
      
      private function get walletText() : ITextWindow
      {
         return container.findChildByName("wallet_text") as ITextWindow;
      }
      
      private function get collectionText() : ITextWindow
      {
         return container.findChildByName("collection_text") as ITextWindow;
      }
      
      private function get expiresText() : ITextWindow
      {
         return container.findChildByName("expires_text") as ITextWindow;
      }
      
      private function get localization() : _SafeCls_85
      {
         return _SafeStr_4593.localizationManager;
      }
      
      private function get collectionName() : String
      {
         var _loc1_:String = localization.getLocalization("collectibles.set." + _rewardClaim.claimItem.setId);
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2582 = "_-82s"
 * @identifier _SafeCls_4483 = "_-wl"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_8370 = "_-2"
 * @identifier _SafeStr_10299 = "_-82x"
 */
