package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSpinnerEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class SpinnerCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private static const SPIN_BUTTONDOWN_HOLD_VALUE_STEP_DELAY_MS:int = 75;
      
      private static const _SafeStr_11611:int = 35;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_4717:int = 1;
      
      private var _SafeStr_6132:int = 1;
      
      private var _SafeStr_6583:int = 100;
      
      private var _SafeStr_5505:Timer;
      
      private var _SafeStr_8034:Boolean = false;
      
      private var _SafeStr_7836:Boolean = false;
      
      private var _SafeStr_6460:Boolean = false;
      
      private var _SafeStr_7329:int = 1;
      
      private var _SafeStr_7288:Array = new Array(0);
      
      private var _promoInfo:_SafeCls_1728;
      
      public function SpinnerCatalogWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_5505 != null)
            {
               _SafeStr_5505.stop();
               _SafeStr_5505 = null;
            }
            events.removeEventListener("CWSE_RESET",onRequestResetEvent);
            events.removeEventListener("CWSE_SHOW",onShowEvent);
            events.removeEventListener("CWSE_HIDE",onHideEvent);
            events.removeEventListener("CWSE_SET_MAX",onSetMaxEvent);
            events.removeEventListener("CWSE_SET_MIN",onSetMinEvent);
            super.dispose();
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
         attachWidgetView("spinnerWidget");
         window.visible = false;
         if(!_catalog.multiplePurchaseEnabled)
         {
            return true;
         }
         window.procedure = spinnerWindowProcedure;
         var _loc1_:ITextFieldWindow = window.findChildByName("text_value") as ITextFieldWindow;
         if(_loc1_)
         {
            _loc1_.addEventListener("WKE_KEY_UP",onInputEvent);
         }
         events.addEventListener("CWSE_RESET",onRequestResetEvent);
         events.addEventListener("CWSE_SHOW",onShowEvent);
         events.addEventListener("CWSE_HIDE",onHideEvent);
         events.addEventListener("CWSE_SET_MAX",onSetMaxEvent);
         events.addEventListener("CWSE_SET_MIN",onSetMinEvent);
         _SafeStr_5505 = new Timer(75);
         _SafeStr_5505.addEventListener("timer",onSpinnerTimerEvent);
         _promoInfo = window.findChildByName("promo.info");
         return true;
      }
      
      private function refresh() : void
      {
         var _loc1_:int = 0;
         _SafeStr_4717 = Math.max(_SafeStr_4717,_SafeStr_6132);
         _SafeStr_4717 = Math.min(_SafeStr_4717,_SafeStr_6583);
         events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_VALUE_CHANGED",_SafeStr_4717));
         setValueText(_SafeStr_4717.toString());
         if(_promoInfo && _catalog.bundleDiscountEnabled)
         {
            _loc1_ = _catalog.utils.getDiscountItemsCount(_SafeStr_4717);
            window.findChildByName("discountContainer").visible = _loc1_ > 0;
            _catalog.localization.registerParameter("shop.bonus.items.count","amount",_loc1_.toString());
         }
      }
      
      private function onRequestResetEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         _SafeStr_4717 = param1.value;
         if(param1.skipSteps != null)
         {
            _SafeStr_7288 = param1.skipSteps;
         }
         refresh();
      }
      
      private function onShowEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         window.visible = true;
      }
      
      private function onHideEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         window.visible = false;
      }
      
      private function onSetMaxEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         _SafeStr_6583 = param1.value;
      }
      
      private function onSetMinEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         _SafeStr_6132 = param1.value;
      }
      
      private function onSpinnerTimerEvent(param1:TimerEvent) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_6460 = true;
         if(_SafeStr_8034)
         {
            increaseValue();
            if(_SafeStr_4717 - _SafeStr_7329 > 35)
            {
               increaseValue();
            }
         }
         if(_SafeStr_7836)
         {
            decreaseValue();
            if(_SafeStr_7329 - _SafeStr_4717 > 35)
            {
               decreaseValue();
            }
         }
         refresh();
      }
      
      private function increaseValue() : void
      {
         var _loc1_:int = _SafeStr_4717 + 1;
         while(_SafeStr_7288.indexOf(_loc1_) != -1)
         {
            _loc1_++;
         }
         _SafeStr_4717 = _loc1_;
      }
      
      private function decreaseValue() : void
      {
         var _loc1_:int = _SafeStr_4717 - 1;
         while(_SafeStr_7288.indexOf(_loc1_) != -1)
         {
            _loc1_--;
         }
         _SafeStr_4717 = _loc1_;
      }
      
      private function setValueText(param1:String) : void
      {
         if(_window == null)
         {
            return;
         }
         if(_window.findChildByName("text_value") is ITextFieldWindow)
         {
            if(_window.findChildByName("text_value").caption.length > 0)
            {
               _window.findChildByName("text_value").caption = param1;
            }
         }
         else
         {
            _window.findChildByName("text_value").caption = param1;
         }
      }
      
      private function spinnerWindowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728 = null) : void
      {
         if(!param1)
         {
            return;
         }
         if(param1.type != "WME_CLICK" && param1.type != "WME_DOWN" && param1.type != "WME_UP" && param1.type != "WME_UP_OUTSIDE")
         {
            return;
         }
         switch(param1.target.name)
         {
            case "button_less":
               switch(param1.type)
               {
                  case "WME_DOWN":
                     _SafeStr_7836 = true;
                     _SafeStr_7329 = _SafeStr_4717;
                     _SafeStr_5505.start();
                     break;
                  case "WME_UP":
                  case "WME_UP_OUTSIDE":
                     _SafeStr_7836 = false;
                     _SafeStr_5505.stop();
                     break;
                  case "WME_CLICK":
                     if(!_SafeStr_6460)
                     {
                        decreaseValue();
                     }
                     refresh();
                     _SafeStr_6460 = false;
               }
               break;
            case "button_more":
               switch(param1.type)
               {
                  case "WME_DOWN":
                     _SafeStr_8034 = true;
                     _SafeStr_7329 = _SafeStr_4717;
                     _SafeStr_5505.start();
                     break;
                  case "WME_UP":
                  case "WME_UP_OUTSIDE":
                     _SafeStr_8034 = false;
                     _SafeStr_5505.stop();
                     break;
                  case "WME_CLICK":
                     if(!_SafeStr_6460)
                     {
                        increaseValue();
                     }
                     refresh();
                     _SafeStr_6460 = false;
               }
         }
      }
      
      private function onInputEvent(param1:WindowKeyboardEvent) : void
      {
         _SafeStr_4717 = parseInt(param1.target.caption);
         refresh();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_5505 = "_-31c"
 * @identifier _SafeStr_6132 = "_-SY"
 * @identifier _SafeStr_6460 = "_-Ax"
 * @identifier _SafeStr_6583 = "_-22T"
 * @identifier _SafeStr_7288 = "_-g1z"
 * @identifier _SafeStr_7329 = "_-S5"
 * @identifier _SafeStr_7836 = "_-6S"
 * @identifier _SafeStr_8034 = "_-mu"
 * @identifier _SafeStr_11611 = "_-v1N"
 */
