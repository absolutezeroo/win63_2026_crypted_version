package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.purse._SafeCls_1938;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSpinnerEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import flash.events.Event;
   
   public class TotalPriceWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private static const ELEMENT_TOTAL_PRICE_CONTAINER:String = "totalprice_container";
      
      private static const ELEMENT_PLUS:String = "plus";
      
      private static const _SafeStr_10980:String = "amount_text_left";
      
      private static const ELEMENT_AMOUNT_TEXT_RIGHT:String = "amount_text_right";
      
      private static const _SafeStr_10749:String = "total_left";
      
      private static const ELEMENT_TOTAL_RIGHT:String = "total_right";
      
      private static const _SafeStr_11137:String = "currency_indicator_bitmap_left";
      
      private static const ELEMENT_CURRENCY_INDICATOR_BITMAP_RIGHT:String = "currency_indicator_bitmap_right";
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_7640:int;
      
      private var _SafeStr_7101:int;
      
      private var _SafeStr_6234:int;
      
      private var _SafeStr_9896:int;
      
      private var _SafeStr_5927:_SafeCls_1728;
      
      private var _SafeStr_6124:_SafeCls_1728;
      
      private var _SafeStr_5032:_SafeCls_1828;
      
      private var _SafeStr_4858:_SafeCls_1828;
      
      private var _SafeStr_5777:int = 1;
      
      public function TotalPriceWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _catalog = null;
            events.removeEventListener("CWSE_VALUE_CHANGED",onSpinnerValueChangedEvent);
            events.removeEventListener("SELECT_PRODUCT",onSelectProductEvent);
            clear();
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         if(page.isBuilderPage)
         {
            window.visible = false;
            return true;
         }
         attachWidgetView("totalPriceWidget");
         window.visible = false;
         if(!_catalog.multiplePurchaseEnabled)
         {
            return true;
         }
         events.addEventListener("CWSE_VALUE_CHANGED",onSpinnerValueChangedEvent);
         events.addEventListener("SELECT_PRODUCT",onSelectProductEvent);
         events.dispatchEvent(new Event("TOTAL_PRICE_WIDGET_INITIALIZED"));
         return true;
      }
      
      private function onSpinnerValueChangedEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         _SafeStr_5777 = param1.value;
         updateCurrencyIndicators();
      }
      
      private function onSelectProductEvent(param1:SelectProductEvent) : void
      {
         window.visible = param1.offer.bundlePurchaseAllowed;
         _SafeStr_7640 = param1.offer.priceInCredits;
         _SafeStr_7101 = param1.offer.priceInActivityPoints;
         _SafeStr_6234 = param1.offer.priceInSilver;
         _SafeStr_9896 = param1.offer.activityPointType;
         _SafeStr_5777 = 1;
         clear();
         createCurrencyIndicators();
         updateCurrencyIndicators();
      }
      
      private function clear() : void
      {
         _SafeStr_5927 = null;
         _SafeStr_6124 = null;
         _SafeStr_5032 = null;
         _SafeStr_4858 = null;
         _window.findChildByName("plus").visible = false;
         _window.findChildByName("amount_text_left").visible = false;
         if(_window.findChildByName("total_left"))
         {
            _window.findChildByName("total_left").visible = false;
         }
         if(_window.findChildByName("total_right"))
         {
            _window.findChildByName("total_right").visible = false;
         }
         _window.findChildByName("currency_indicator_bitmap_left").visible = false;
      }
      
      private function updateCurrencyIndicators() : void
      {
         var _loc4_:_SafeCls_1728 = null;
         var _loc8_:_SafeCls_1728 = null;
         _loc8_ = null;
         var _loc3_:int = _SafeStr_5777 * _SafeStr_7640;
         var _loc7_:int = _SafeStr_5777 * _SafeStr_7101;
         var _loc6_:int = _SafeStr_5777 * _SafeStr_6234;
         var _loc1_:int = _loc3_;
         var _loc2_:int = _loc7_;
         var _loc5_:int = _loc6_;
         if(_catalog.bundleDiscountEnabled)
         {
            _loc1_ = _catalog.utils.calculateBundlePrice(true,_SafeStr_7640,_SafeStr_5777);
            _loc2_ = _catalog.utils.calculateBundlePrice(true,_SafeStr_7101,_SafeStr_5777);
            _loc5_ = _catalog.utils.calculateBundlePrice(true,_SafeStr_6234,_SafeStr_5777);
         }
         if(_SafeStr_5927 != null)
         {
            _SafeStr_5927.caption = _catalog.bundleDiscountEnabled ? _loc1_.toString() : _loc3_.toString();
         }
         if(_SafeStr_6124 != null)
         {
            if(_SafeStr_6234 > 0)
            {
               _SafeStr_6124.caption = _catalog.bundleDiscountEnabled ? _loc5_.toString() : _loc6_.toString();
            }
            else
            {
               _SafeStr_6124.caption = _catalog.bundleDiscountEnabled ? _loc2_.toString() : _loc7_.toString();
            }
         }
         if(_SafeStr_5032)
         {
            _SafeStr_5032.visible = _loc3_ != _loc1_;
            _loc4_ = _SafeStr_5032.findChildByName("text");
            _loc4_.caption = _SafeStr_5032.visible ? _loc3_.toString() : "0";
            _SafeStr_5032.findChildByName("strike").width = _loc4_.width;
         }
         if(_SafeStr_4858)
         {
            if(_SafeStr_6234 > 0)
            {
               _SafeStr_4858.visible = _loc6_ != _loc5_;
               _loc8_ = _SafeStr_4858.findChildByName("text");
               _loc8_.caption = _SafeStr_4858.visible ? _loc6_.toString() : "0";
               _SafeStr_4858.findChildByName("strike").width = _loc8_.width;
            }
            else
            {
               _SafeStr_4858.visible = _loc7_ != _loc2_;
               _loc8_ = _SafeStr_4858.findChildByName("text");
               _loc8_.caption = _SafeStr_4858.visible ? _loc7_.toString() : "0";
               _SafeStr_4858.findChildByName("strike").width = _loc8_.width;
            }
         }
      }
      
      private function createCurrencyIndicators() : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc3_:_SafeCls_1728 = null;
         var _loc1_:_SafeCls_1728 = null;
         if(_SafeStr_7640 > 0)
         {
            if(_SafeStr_7101 > 0 || _SafeStr_6234 > 0)
            {
               _SafeStr_5927 = _window.findChildByName("amount_text_left");
               _SafeStr_5927.visible = true;
               _SafeStr_5032 = _window.findChildByName("total_left") as _SafeCls_1828;
               if(_SafeStr_5032)
               {
                  _SafeStr_5032.visible = false;
               }
               _loc2_ = _window.findChildByName("currency_indicator_bitmap_left");
               _loc2_.visible = true;
               _window.findChildByName("plus").visible = true;
            }
            else
            {
               _SafeStr_5927 = _window.findChildByName("amount_text_right");
               _SafeStr_5032 = _window.findChildByName("total_right") as _SafeCls_1828;
               if(_SafeStr_5032)
               {
                  _SafeStr_5032.visible = false;
               }
               _loc2_ = _window.findChildByName("currency_indicator_bitmap_right");
            }
            if(page.acceptSeasonCurrencyAsCredits)
            {
               _loc2_.style = _SafeCls_1938.getIconStyleFor(_catalog.getSeasonalCurrencyActivityPointType(),_catalog,true,true);
               _loc2_.width = 53;
            }
            else
            {
               _loc2_.style = _SafeCls_1938.getIconStyleFor(-1,_catalog,true);
               _loc2_.width = 22;
            }
         }
         if(_SafeStr_7101 > 0)
         {
            _SafeStr_6124 = ITextWindow(_window.findChildByName("amount_text_right"));
            _SafeStr_4858 = _window.findChildByName("total_left") as _SafeCls_1828;
            if(_SafeStr_4858)
            {
               _SafeStr_4858.visible = false;
            }
            _loc3_ = _window.findChildByName("currency_indicator_bitmap_right");
            _loc3_.style = _SafeCls_1938.getIconStyleFor(_SafeStr_9896,_catalog,true);
         }
         else if(_SafeStr_6234 > 0)
         {
            _SafeStr_6124 = ITextWindow(_window.findChildByName("amount_text_right"));
            _SafeStr_4858 = _window.findChildByName("total_left") as _SafeCls_1828;
            if(_SafeStr_4858)
            {
               _SafeStr_4858.visible = false;
            }
            _loc1_ = _window.findChildByName("currency_indicator_bitmap_right");
            _loc1_.style = _SafeCls_1938.getIconStyleFor(1000,_catalog,true);
         }
         IItemListWindow(_window.findChildByName("totalprice_container")).arrangeListItems();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1938 = "_-O17"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_4858 = "_-K2R"
 * @identifier _SafeStr_5032 = "_-t1U"
 * @identifier _SafeStr_5777 = "_-K2"
 * @identifier _SafeStr_5927 = "_-61n"
 * @identifier _SafeStr_6124 = "_-z1o"
 * @identifier _SafeStr_6234 = "_-G2a"
 * @identifier _SafeStr_7101 = "_-IB"
 * @identifier _SafeStr_7640 = "_-414"
 * @identifier _SafeStr_9896 = "_-Qq"
 * @identifier _SafeStr_10749 = "_-R1a"
 * @identifier _SafeStr_10980 = "_-71D"
 * @identifier _SafeStr_11137 = "_-PY"
 */
