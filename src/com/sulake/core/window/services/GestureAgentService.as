package com.sulake.core.window.services
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class GestureAgentService implements _SafeCls_4071, _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      protected var _working:Boolean;
      
      protected var _window:_SafeCls_1728;
      
      protected var _SafeStr_4902:Timer;
      
      protected var _SafeStr_7020:uint = 0;
      
      protected var _callback:Function;
      
      protected var _SafeStr_6789:int;
      
      protected var _SafeStr_6784:int;
      
      public function GestureAgentService()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         end(_window);
         _disposed = true;
      }
      
      public function begin(param1:_SafeCls_1728, param2:Function, param3:uint, param4:int, param5:int) : _SafeCls_1728
      {
         _SafeStr_7020 = param3;
         var _loc6_:_SafeCls_1728 = _window;
         if(_window != null)
         {
            end(_window);
         }
         if(param1 && !param1.disposed)
         {
            _window = param1;
            _window.addEventListener("WE_DESTROYED",clientWindowDestroyed);
            _callback = param2;
            _working = true;
            _SafeStr_6789 = param4;
            _SafeStr_6784 = param5;
            _SafeStr_4902 = new Timer(40,0);
            _SafeStr_4902.addEventListener("timer",operate);
            _SafeStr_4902.start();
         }
         return _loc6_;
      }
      
      protected function operate(param1:TimerEvent) : void
      {
         _SafeStr_6789 *= 0.75;
         _SafeStr_6784 *= 0.75;
         if(Math.abs(_SafeStr_6789) <= 1 && Math.abs(_SafeStr_6784) <= 1)
         {
            end(_window);
         }
         else if(_callback != null)
         {
            _callback(_SafeStr_6789,_SafeStr_6784);
         }
      }
      
      public function end(param1:_SafeCls_1728) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1728 = _window;
         if(_SafeStr_4902)
         {
            _SafeStr_4902.stop();
            _SafeStr_4902.removeEventListener("timer",operate);
            _SafeStr_4902 = null;
         }
         if(_working)
         {
            if(_window == param1)
            {
               if(!_window.disposed)
               {
                  _window.removeEventListener("WE_DESTROYED",clientWindowDestroyed);
               }
               _window = null;
               _working = false;
            }
         }
         return _loc2_;
      }
      
      private function clientWindowDestroyed(param1:_SafeCls_1884) : void
      {
         end(_window);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_4071 = "_-H2c"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_6784 = "_-lR"
 * @identifier _SafeStr_6789 = "_-72X"
 * @identifier _SafeStr_7020 = "_-E2G"
 */
