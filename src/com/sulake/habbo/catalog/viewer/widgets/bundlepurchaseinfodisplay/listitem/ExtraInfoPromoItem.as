package com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.listitem
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.HabboCatalogUtils;
   import com.sulake.habbo.catalog.viewer.widgets.BundlePurchaseExtraInfoWidget;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoItemData;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.UpdateableExtraInfoListItem;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetBundleDisplayExtraInfoEvent;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class ExtraInfoPromoItem extends UpdateableExtraInfoListItem
   {
      
      private static const _SafeStr_11661:String = "catalog.bundlewidget.discount.promo";
      
      private var _window:_SafeCls_1828 = null;
      
      private var _SafeStr_7877:Boolean = true;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_6893:_SafeCls_481;
      
      private var _SafeStr_7370:int = 0;
      
      private var _SafeStr_4549:BundlePurchaseExtraInfoWidget;
      
      private var _SafeStr_5739:Number = 0;
      
      private var _SafeStr_6317:Timer;
      
      public function ExtraInfoPromoItem(param1:BundlePurchaseExtraInfoWidget, param2:int, param3:ExtraInfoItemData, param4:HabboCatalog)
      {
         super(null,param2,param3,0);
         _SafeStr_4549 = param1;
         _catalog = param4;
         createNextDiscountMap();
         resolveNextDiscountLevel();
         _SafeStr_6317 = new Timer(50);
         _SafeStr_6317.addEventListener("timer",onEffectTimer);
         _SafeStr_6317.start();
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            _SafeStr_6317.stop();
            _SafeStr_6317.removeEventListener("timer",onEffectTimer);
            _SafeStr_6317 = null;
            _SafeStr_6893 = null;
            _catalog = null;
            super.dispose();
         }
      }
      
      override public function update(param1:ExtraInfoItemData) : void
      {
         super.update(param1);
         var _loc2_:int = _SafeStr_7370;
         resolveNextDiscountLevel();
         if(_SafeStr_7370 != _loc2_)
         {
            _SafeStr_5739 = 1;
         }
         _SafeStr_7877 = true;
         render();
      }
      
      override public function getRenderedWindow() : _SafeCls_1828
      {
         if(_window == null)
         {
            createWindow();
         }
         if(_SafeStr_7877)
         {
            render();
         }
         return _window;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_1828(_catalog.utils.createWindow("discountPromoItem"));
         _window.procedure = windowProcedure;
         var _loc1_:_SafeCls_2133 = _SafeCls_2133(_window.findChildByName("icon_bitmap"));
         HabboCatalogUtils.replaceCenteredImage(_loc1_,BitmapData(_catalog.assets.getAssetByName("thumb_up").content).clone());
      }
      
      private function render() : void
      {
         _catalog.localization.registerParameter("catalog.bundlewidget.discount.promo","quantity",_SafeStr_7370.toString());
         _catalog.localization.registerParameter("catalog.bundlewidget.discount.promo","discount",_SafeStr_6893.getValue(_SafeStr_7370));
         var _loc1_:String = _catalog.localization.getLocalizationRaw("catalog.bundlewidget.discount.promo").value;
         _window.findChildByName("promo_text").caption = _loc1_;
         _window.findChildByName("promo_text_effect").caption = _loc1_;
         _SafeStr_7877 = false;
      }
      
      private function resolveNextDiscountLevel() : void
      {
         var _loc2_:int = 0;
         var _loc1_:Array = _SafeStr_6893.getKeys();
         _loc2_ = 0;
         while(_loc2_ < _loc1_.length)
         {
            if(int(_loc1_[_loc2_]) > data.quantity)
            {
               _SafeStr_7370 = int(_loc1_[_loc2_]);
               break;
            }
            _loc2_++;
         }
      }
      
      private function createNextDiscountMap() : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:int = 0;
         _SafeStr_6893 = new _SafeCls_481();
         _loc2_ = 1;
         _loc3_ = 0;
         while(_loc2_ <= 100)
         {
            _loc4_ = _catalog.utils.calculateBundlePrice(true,1,_loc2_);
            _loc1_ = _loc2_ - _loc4_;
            if(_loc1_ > _loc3_ && _catalog.utils.bundleDiscountFlatPriceSteps.indexOf(_loc2_) == -1)
            {
               _SafeStr_6893.add(_loc2_,_loc1_);
               _loc3_ = _loc1_;
            }
            _loc2_++;
         }
      }
      
      private function onEffectTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_5739 > 0)
         {
            _SafeStr_5739 -= 0.1;
            if(_SafeStr_5739 < 0)
            {
               _SafeStr_5739 = 0;
            }
            _window.findChildByName("promo_text_effect").blend = _SafeStr_5739;
         }
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param2.name == "click_region")
         {
            switch(param1.type)
            {
               case "WME_CLICK":
                  _SafeStr_4549.events.dispatchEvent(new CatalogWidgetBundleDisplayExtraInfoEvent("CWPPEIE_ITEM_CLICKED",data,id));
                  break;
               case "WME_OVER":
                  ITextWindow(_window.findChildByName("promo_text")).textColor = 12582911;
                  break;
               case "WME_OUT":
                  ITextWindow(_window.findChildByName("promo_text")).textColor = 16777215;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_5739 = "_-rf"
 * @identifier _SafeStr_6317 = "_-p1U"
 * @identifier _SafeStr_6893 = "_-Dz"
 * @identifier _SafeStr_7370 = "_-W1p"
 * @identifier _SafeStr_7877 = "_-VR"
 * @identifier _SafeStr_11661 = "_-iC"
 */
