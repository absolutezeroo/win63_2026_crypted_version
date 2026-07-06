package com.sulake.habbo.toolbar.extensions.purse
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.utils._SafeCls_2916;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.IEventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CurrencyIndicatorBase implements _SafeCls_2042
   {
      
      protected static const _SafeStr_11734:int = 0;
      
      protected static const _SafeStr_11740:int = 1;
      
      private static const _SafeStr_11585:Number = 0.025;
      
      protected var _window:_SafeCls_1828;
      
      protected var _windowManager:_SafeCls_63;
      
      protected var _assets:_SafeCls_76;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_7453:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_10125:uint;
      
      private var _SafeStr_9182:uint;
      
      private var _textElementName:String;
      
      private var _SafeStr_5095:Vector.<String> = new Vector.<String>();
      
      private var _SafeStr_9516:uint;
      
      private var _SafeStr_9277:String = null;
      
      private var _SafeStr_8407:uint = 0;
      
      private var _SafeStr_4844:int;
      
      private var _SafeStr_5592:Timer;
      
      private var _overlayTimer:Timer;
      
      private var _overlayPhase:Number;
      
      private var _overlayStartValue:int;
      
      private var _overlayEndValue:int;
      
      public function CurrencyIndicatorBase(param1:_SafeCls_63, param2:_SafeCls_76)
      {
         super();
         _window = null;
         _windowManager = param1;
         _assets = param2;
         _SafeStr_5592 = null;
         _overlayTimer = new Timer(40);
         _overlayTimer.addEventListener("timer",onOverlayTimer);
      }
      
      protected function set bgColorLight(param1:uint) : void
      {
         _SafeStr_10125 = param1;
      }
      
      protected function set bgColorDark(param1:uint) : void
      {
         _SafeStr_9182 = param1;
      }
      
      protected function set textElementName(param1:String) : void
      {
         _textElementName = param1;
      }
      
      protected function set iconAnimationDelay(param1:uint) : void
      {
         _SafeStr_9516 = param1;
      }
      
      protected function set amountZeroText(param1:String) : void
      {
         _SafeStr_9277 = param1;
      }
      
      protected function get amountZeroText() : String
      {
         return _SafeStr_9277;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_overlayTimer != null)
         {
            _overlayTimer.stop();
            _overlayTimer = null;
         }
         if(_SafeStr_5592)
         {
            _SafeStr_5592.stop();
            _SafeStr_5592 = null;
         }
         if(_SafeStr_5095)
         {
            _SafeStr_5095 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _disposed = true;
      }
      
      public function registerUpdateEvents(param1:IEventDispatcher) : void
      {
      }
      
      public function unregisterUpdateEvents(param1:IEventDispatcher) : void
      {
      }
      
      protected function onContainerClick(param1:WindowMouseEvent) : void
      {
      }
      
      protected function createWindow(param1:String, param2:String) : void
      {
         var _loc4_:Array = null;
         var _loc3_:XmlAsset = _assets.getAssetByName(param1) as XmlAsset;
         if(_loc3_)
         {
            _window = _windowManager.buildFromXML(_loc3_.content as XML,1) as _SafeCls_1828;
            if(_window)
            {
               _window.addEventListener("WME_CLICK",onContainerClick);
               _window.addEventListener("WME_OVER",onContainerMouseOver);
               _window.addEventListener("WME_OUT",onContainerMouseOut);
               _loc4_ = [];
               if(_window.groupChildrenWithTag("ICON",_loc4_,-1) == 1)
               {
                  _SafeStr_7453 = _loc4_[0] as IStaticBitmapWrapperWindow;
                  setIconBitmap(param2);
               }
            }
         }
      }
      
      protected function animateIcon(param1:int) : void
      {
         _SafeStr_8407 = param1;
         if(_SafeStr_7453 && _SafeStr_5095.length > 0)
         {
            if(_SafeStr_8407 == 0)
            {
               _SafeStr_4844 = 0;
            }
            else
            {
               _SafeStr_4844 = _SafeStr_5095.length - 1;
            }
            _SafeStr_5592 = new Timer(_SafeStr_9516,_SafeStr_5095.length);
            _SafeStr_5592.addEventListener("timer",onAnimationTimer);
            _SafeStr_5592.addEventListener("timerComplete",onAnimationTimerComplete);
            _SafeStr_5592.start();
            onAnimationTimer(null);
         }
      }
      
      protected function setAmount(param1:int, param2:int = -1) : void
      {
         setText(param1.toString());
      }
      
      protected function setText(param1:String) : void
      {
         if(_window)
         {
            _window.findChildByName(_textElementName).caption = param1;
         }
      }
      
      protected function setTextUnderline(param1:Boolean) : void
      {
         if(_window)
         {
            ITextWindow(_window.findChildByName(_textElementName)).underline = param1;
         }
      }
      
      protected function set iconAnimationSequence(param1:Array) : void
      {
         var _loc2_:* = null;
         for each(_loc2_ in param1)
         {
            _SafeStr_5095.push(_loc2_);
         }
      }
      
      private function onAnimationTimer(param1:TimerEvent) : void
      {
         if(_SafeStr_7453 && _SafeStr_5095.length > 0)
         {
            setIconBitmap(_SafeStr_5095[_SafeStr_4844]);
            if(_SafeStr_8407 == 0)
            {
               _SafeStr_4844 = _SafeStr_4844 + 1;
               _SafeStr_4844 = _SafeStr_4844 < _SafeStr_5095.length ? _SafeStr_4844 : _SafeStr_5095.length - 1;
            }
            else
            {
               _SafeStr_4844 = _SafeStr_4844 - 1;
               _SafeStr_4844 = _SafeStr_4844 >= 0 ? _SafeStr_4844 : 0;
            }
         }
      }
      
      private function onAnimationTimerComplete(param1:TimerEvent) : void
      {
         if(_SafeStr_5095.length > 0)
         {
            setIconBitmap(_SafeStr_5095[0]);
         }
      }
      
      private function setIconBitmap(param1:String) : void
      {
         if(_SafeStr_7453)
         {
            _SafeStr_7453.assetUri = param1;
         }
      }
      
      private function onContainerMouseOver(param1:WindowMouseEvent) : void
      {
         _window.findChildByTag("BGCOLOR").color = _SafeStr_10125;
      }
      
      private function onContainerMouseOut(param1:WindowMouseEvent) : void
      {
         _window.findChildByTag("BGCOLOR").color = _SafeStr_9182;
      }
      
      protected function animateChange(param1:int, param2:int) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         _overlayPhase = 0;
         _overlayStartValue = param1;
         _overlayEndValue = param2;
         if(_window != null)
         {
            _loc3_ = _window.findChildByName("change");
            if(_loc3_ != null)
            {
               _loc3_.caption = (param2 > param1 ? "+" : "") + (param2 - param1).toString();
            }
         }
         _overlayTimer.start();
         onOverlayTimer(null);
      }
      
      private function onOverlayTimer(param1:TimerEvent) : void
      {
         var _loc3_:Number = Math.pow(_overlayPhase - 0.5,3) * 4 + 0.5;
         setAmount(int(_SafeCls_2916.lerp(Math.max(0,_overlayPhase * 2 - 1),_overlayStartValue,_overlayEndValue)));
         var _loc2_:_SafeCls_1828 = _window.findChildByName("change_overlay") as _SafeCls_1828;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.visible = true;
         _loc2_.blend = 1 - Math.abs(0.5 - _loc3_) * 2;
         _loc2_.x = _SafeCls_2916.lerp(_loc3_,0,_window.width - _loc2_.width);
         _overlayPhase += 0.025;
         if(_overlayPhase >= 1)
         {
            _loc2_.visible = false;
            _overlayTimer.stop();
            setAmount(_overlayEndValue);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2042 = "_-92L"
 * @identifier _SafeCls_2916 = "_-Y1A"
 * @identifier _SafeStr_4844 = "_-h1O"
 * @identifier _SafeStr_5095 = "_-mY"
 * @identifier _SafeStr_5592 = "_-qC"
 * @identifier _SafeStr_7453 = "_-T2J"
 * @identifier _SafeStr_8407 = "_-T1X"
 * @identifier _SafeStr_9182 = "_-5W"
 * @identifier _SafeStr_9277 = "_-iN"
 * @identifier _SafeStr_9516 = "_-D16"
 * @identifier _SafeStr_10125 = "_-w1Y"
 * @identifier _SafeStr_11585 = "_-v1M"
 * @identifier _SafeStr_11734 = "_-Y14"
 * @identifier _SafeStr_11740 = "_-T10"
 */
