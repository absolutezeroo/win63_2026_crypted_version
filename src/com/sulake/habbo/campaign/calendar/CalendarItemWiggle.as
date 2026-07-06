package com.sulake.habbo.campaign.calendar
{
   import com.sulake.core.window._SafeCls_1728;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class CalendarItemWiggle
   {
      
      private static const TIMER_INTERVAL:int = 80;
      
      private static const _SafeStr_11069:int = 10;
      
      private static const _SafeStr_11560:int = 40;
      
      private static const _SafeStr_11464:int = 7;
      
      private var _window:_SafeCls_1728;
      
      private var _SafeStr_4902:Timer;
      
      private var _SafeStr_4615:int;
      
      private var _SafeStr_5069:int;
      
      private var _SafeStr_6458:int;
      
      public function CalendarItemWiggle(param1:_SafeCls_1728)
      {
         super();
         if(!param1)
         {
            return;
         }
         _window = param1;
         _SafeStr_6458 = param1.y;
         param1.y -= 10;
         _SafeStr_4615 = 1;
         _SafeStr_4902 = new Timer(80);
         _SafeStr_4902.addEventListener("timer",onTimerEvent);
         _SafeStr_4902.start();
      }
      
      private function onTimerEvent(param1:TimerEvent) : void
      {
         if(!_window)
         {
            dispose();
         }
         var _loc3_:Number = 10 * ((7 - _SafeStr_5069) / 7);
         var _loc4_:Number = Math.abs(_window.y - _SafeStr_6458) / _loc3_;
         var _loc2_:Number = Math.max(2,Math.sin(_loc4_) * 40) * _SafeStr_4615;
         _window.y += _loc2_;
         if(_SafeStr_4615 > 0)
         {
            if(_window.y > _SafeStr_6458)
            {
               _SafeStr_4615 *= -1;
               _window.y = _SafeStr_6458;
               _SafeStr_5069 = _SafeStr_5069 + 1;
            }
         }
         else if(_window.y <= _SafeStr_6458 - _loc3_)
         {
            _SafeStr_4615 *= -1;
            _window.y = _SafeStr_6458 - _loc3_;
            _SafeStr_5069 = _SafeStr_5069 + 1;
         }
         if(_SafeStr_5069 >= 7)
         {
            dispose();
         }
      }
      
      private function dispose() : void
      {
         _window.y = _SafeStr_6458;
         _window = null;
         _SafeStr_4902.reset();
         _SafeStr_4902 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_5069 = "_-bp"
 * @identifier _SafeStr_6458 = "_-aO"
 * @identifier _SafeStr_11069 = "_-U11"
 * @identifier _SafeStr_11464 = "_-Gl"
 * @identifier _SafeStr_11560 = "_-y1u"
 */
