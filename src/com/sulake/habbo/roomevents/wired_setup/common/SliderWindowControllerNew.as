package com.sulake.habbo.roomevents.wired_setup.common
{
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.events.Event;
   
   public class SliderWindowControllerNew extends EventDispatcherWrapper
   {
      
      private var _SafeStr_6357:Number = 0;
      
      private var _SafeStr_5368:_SafeCls_1828;
      
      private var _SafeStr_5727:Boolean = false;
      
      private var _SafeStr_6132:Number = 0;
      
      private var _SafeStr_6583:Number = 1;
      
      private var _SafeStr_5947:Number = 0;
      
      public function SliderWindowControllerNew(param1:_SafeCls_1828, param2:Number = 0, param3:Number = 1, param4:Number = 0)
      {
         super();
         _SafeStr_5368 = param1;
         _SafeStr_6132 = param2;
         _SafeStr_6583 = param3;
         _SafeStr_5947 = param4;
         _SafeStr_6357 = 0;
         sliderButton.procedure = sliderProcedure;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_5368.dispose();
         _SafeStr_5368 = null;
      }
      
      public function setValue(param1:Number, param2:Boolean = true, param3:Boolean = true) : void
      {
         param1 = Math.max(_SafeStr_6132,param1);
         param1 = Math.min(_SafeStr_6583,param1);
         _SafeStr_6357 = param1;
         if(param2)
         {
            updateSliderPosition();
         }
         if(param3)
         {
            dispatchEvent(new Event("change"));
         }
      }
      
      public function getValue() : Number
      {
         return _SafeStr_6357;
      }
      
      public function set min(param1:Number) : void
      {
         _SafeStr_6132 = param1;
      }
      
      public function set max(param1:Number) : void
      {
         _SafeStr_6583 = param1;
      }
      
      private function updateSliderPosition() : void
      {
         if(_SafeStr_5368 == null)
         {
            return;
         }
         var _loc1_:_SafeCls_1728 = _SafeStr_5368.findChildByName("slider_button");
         if(_loc1_ != null)
         {
            _loc1_.x = getSliderPosition(_SafeStr_6357);
         }
         _loc1_.parent.invalidate();
      }
      
      private function getSliderPosition(param1:Number) : int
      {
         return int(referenceWidth * ((param1 - _SafeStr_6132) / (_SafeStr_6583 - _SafeStr_6132)));
      }
      
      private function getValueAtPosition(param1:Number) : Number
      {
         return param1 / referenceWidth * (_SafeStr_6583 - _SafeStr_6132) + _SafeStr_6132;
      }
      
      private function sliderProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:Number = NaN;
         var _loc3_:Number = NaN;
         if(param1.type == "WME_DOWN")
         {
            _SafeStr_5727 = true;
         }
         if(_SafeStr_5727)
         {
            if(param1.type == "WME_UP" || param1.type == "WME_UP_OUTSIDE")
            {
               _SafeStr_5727 = false;
            }
         }
         if(!_SafeStr_5727 || param1.type != "WE_RELOCATED")
         {
            return;
         }
         if(_SafeStr_5947 != 0)
         {
            _loc4_ = getValueAtPosition(param2.x);
            _loc3_ = Math.round(_loc4_ / _SafeStr_5947) * _SafeStr_5947;
            setValue(_loc3_,false);
         }
      }
      
      public function moveSliderToRight() : void
      {
         var _loc1_:Number = NaN;
         _SafeStr_5727 = false;
         if(_SafeStr_5947 != 0)
         {
            _loc1_ = _SafeStr_6357 + _SafeStr_5947;
            setValue(_loc1_);
         }
      }
      
      public function moveSliderToLeft() : void
      {
         var _loc1_:Number = NaN;
         _SafeStr_5727 = false;
         if(_SafeStr_5947 != 0)
         {
            _loc1_ = _SafeStr_6357 - _SafeStr_5947;
            setValue(_loc1_);
         }
      }
      
      private function get referenceWidth() : int
      {
         return sliderMovementArea.width - sliderButton.width;
      }
      
      private function get sliderBase() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_5368.findChildByName("slider_base") as IStaticBitmapWrapperWindow;
      }
      
      private function get sliderMovementArea() : _SafeCls_1828
      {
         return _SafeStr_5368.findChildByName("slider_movement_area") as _SafeCls_1828;
      }
      
      private function get sliderButton() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_5368.findChildByName("slider_button") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_5368 = "_-512"
 * @identifier _SafeStr_5727 = "_-u1h"
 * @identifier _SafeStr_5947 = "_-T2N"
 * @identifier _SafeStr_6132 = "_-SY"
 * @identifier _SafeStr_6357 = "_-e1h"
 * @identifier _SafeStr_6583 = "_-22T"
 */
