package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoItemData;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoViewManager;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.UpdateableExtraInfoListItem;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetBundleDisplayExtraInfoEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSpinnerEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class BundlePurchaseExtraInfoWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private static const PROMO_ITEM_DROP_DELAY_MS:uint = 4000;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_5210:ExtraInfoViewManager;
      
      private var _SafeStr_7261:int = 1;
      
      private var _SafeStr_7640:int;
      
      private var _SafeStr_7101:int;
      
      private var _SafeStr_9896:int;
      
      private var _itemBadgeCode:String;
      
      private var _SafeStr_5496:int = -1;
      
      private var _SafeStr_5623:int = -1;
      
      private var _SafeStr_6462:int = -1;
      
      private var _SafeStr_8321:Boolean = false;
      
      private var _SafeStr_6195:Timer;
      
      public function BundlePurchaseExtraInfoWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _SafeStr_5210.dispose();
            _SafeStr_5210 = null;
            _catalog = null;
            _SafeStr_6195.stop();
            _SafeStr_6195.removeEventListener("timerComplete",onPromoItemDropDownTimerEvent);
            _SafeStr_6195 = null;
            events.removeEventListener("CWPPEIE_RESET",onResetEvent);
            events.removeEventListener("CWPPEIE_HIDE",onHideEvent);
            events.removeEventListener("CWSE_VALUE_CHANGED",onSpinnerEvent);
            events.removeEventListener("CWPPEIE_ITEM_CLICKED",onExtraInfoItemClickedEvent);
            super.dispose();
         }
      }
      
      override public function init() : Boolean
      {
         if(page.isBuilderPage)
         {
            _window.visible = false;
            return true;
         }
         if(!_catalog.multiplePurchaseEnabled)
         {
            return true;
         }
         _SafeStr_5210 = new ExtraInfoViewManager(this,_catalog);
         events.addEventListener("CWPPEIE_RESET",onResetEvent);
         events.addEventListener("CWPPEIE_HIDE",onHideEvent);
         events.addEventListener("CWSE_VALUE_CHANGED",onSpinnerEvent);
         events.addEventListener("CWPPEIE_ITEM_CLICKED",onExtraInfoItemClickedEvent);
         _SafeStr_6195 = new Timer(4000,1);
         _SafeStr_6195.addEventListener("timerComplete",onPromoItemDropDownTimerEvent);
         return true;
      }
      
      private function createPromoItem() : void
      {
         var _loc1_:ExtraInfoItemData = new ExtraInfoItemData(0);
         _loc1_.quantity = _SafeStr_7261;
         _SafeStr_5496 = _SafeStr_5210.addItem(_loc1_);
      }
      
      private function updatePromoItem(param1:int) : void
      {
         var _loc3_:UpdateableExtraInfoListItem = null;
         var _loc2_:ExtraInfoItemData = null;
         if(_SafeStr_5496 != -1)
         {
            _loc3_ = UpdateableExtraInfoListItem(_SafeStr_5210.getItem(_SafeStr_5496));
            _loc2_ = _loc3_.data;
            _loc2_.quantity = param1;
            _loc3_.update(_loc2_);
         }
      }
      
      private function removePromoItem() : void
      {
         if(_SafeStr_5496 != -1)
         {
            _SafeStr_5210.removeItem(_SafeStr_5496);
            _SafeStr_5496 = -1;
         }
      }
      
      private function createDiscountValueItem() : void
      {
         var _loc1_:ExtraInfoItemData = new ExtraInfoItemData(2);
         _loc1_.quantity = _SafeStr_7261;
         _loc1_.priceActivityPoints = _SafeStr_7101;
         _loc1_.activityPointType = _SafeStr_9896;
         _loc1_.priceCredits = _SafeStr_7640;
         _SafeStr_5623 = _SafeStr_5210.addItem(_loc1_);
         _catalog.utils.discountShownEventTrack();
      }
      
      private function updateDiscountValueItem(param1:int) : void
      {
         var _loc2_:UpdateableExtraInfoListItem = null;
         var _loc3_:ExtraInfoItemData = null;
         if(_SafeStr_5623 != -1)
         {
            _loc2_ = UpdateableExtraInfoListItem(_SafeStr_5210.getItem(_SafeStr_5623));
            _loc3_ = _loc2_.data;
            _loc3_.quantity = param1;
            _loc3_.discountPriceCredits = _catalog.utils.calculateBundlePrice(true,_SafeStr_7640,param1);
            _loc3_.discountPriceActivityPoints = _catalog.utils.calculateBundlePrice(true,_SafeStr_7101,param1);
            _loc2_.update(_loc3_);
         }
      }
      
      private function removeDiscountValueItem() : void
      {
         if(_SafeStr_5623 != -1)
         {
            _SafeStr_5210.removeItem(_SafeStr_5623);
            _SafeStr_5623 = -1;
         }
      }
      
      private function createBundleInfoItem() : void
      {
         var _loc1_:ExtraInfoItemData = new ExtraInfoItemData(1);
         _SafeStr_6462 = _SafeStr_5210.addItem(_loc1_);
         _catalog.utils.bundlesInfoShownEventTrack();
      }
      
      private function removeBundleInfoItem() : void
      {
         if(_SafeStr_6462 != -1)
         {
            _SafeStr_5210.removeItem(_SafeStr_6462);
            _SafeStr_6462 = -1;
         }
      }
      
      private function onResetEvent(param1:CatalogWidgetBundleDisplayExtraInfoEvent) : void
      {
         if(disposed)
         {
            return;
         }
         window.visible = true;
         _SafeStr_7640 = param1.data.priceCredits;
         _SafeStr_7101 = param1.data.priceActivityPoints;
         _SafeStr_9896 = param1.data.activityPointType;
         _itemBadgeCode = param1.data.badgeCode;
         _SafeStr_5210.clear();
         _SafeStr_5623 = -1;
         _SafeStr_5496 = -1;
         _SafeStr_6195.start();
      }
      
      private function onSpinnerEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         if(disposed)
         {
            return;
         }
         if(!_catalog.bundleDiscountEnabled)
         {
            return;
         }
         if(param1.type == "CWSE_VALUE_CHANGED")
         {
            if(param1.value != _SafeStr_7261)
            {
               if(param1.value >= _catalog.bundleDiscountRuleset.bundleSize && _SafeStr_5623 == -1)
               {
                  createDiscountValueItem();
               }
               else if(param1.value < _catalog.bundleDiscountRuleset.bundleSize)
               {
                  removeDiscountValueItem();
               }
               updatePromoItem(param1.value);
               updateDiscountValueItem(param1.value);
               _SafeStr_7261 = param1.value;
               removeBundleInfoItem();
               if(_SafeStr_7261 >= _catalog.utils.bundleDiscountHighestFlatPriceStep)
               {
                  removePromoItem();
                  _SafeStr_8321 = true;
               }
               else if(_SafeStr_8321)
               {
                  createPromoItem();
                  _SafeStr_8321 = false;
               }
               _catalog.utils.spinnerValueChangedEventTrack();
            }
         }
      }
      
      private function onHideEvent(param1:CatalogWidgetBundleDisplayExtraInfoEvent) : void
      {
         window.visible = false;
      }
      
      private function onExtraInfoItemClickedEvent(param1:CatalogWidgetBundleDisplayExtraInfoEvent) : void
      {
         switch(param1.id)
         {
            case _SafeStr_5496:
               if(_SafeStr_6462 == -1)
               {
                  createBundleInfoItem();
               }
               break;
            case _SafeStr_6462:
               removeBundleInfoItem();
         }
      }
      
      private function onPromoItemDropDownTimerEvent(param1:TimerEvent) : void
      {
         createPromoItem();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_5210 = "_-oF"
 * @identifier _SafeStr_5496 = "_-j1z"
 * @identifier _SafeStr_5623 = "_-ZS"
 * @identifier _SafeStr_6195 = "_-z1D"
 * @identifier _SafeStr_6462 = "_-I1Q"
 * @identifier _SafeStr_7101 = "_-IB"
 * @identifier _SafeStr_7261 = "_-A2p"
 * @identifier _SafeStr_7640 = "_-414"
 * @identifier _SafeStr_8321 = "_-bD"
 * @identifier _SafeStr_9896 = "_-Qq"
 */
