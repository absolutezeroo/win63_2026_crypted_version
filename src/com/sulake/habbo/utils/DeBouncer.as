package com.sulake.habbo.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class DeBouncer implements _SafeCls_47
   {
      
      private var _SafeStr_7985:int = 0;
      
      private var _tolerateImmediateTimeout:int;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4902:Timer;
      
      private var _callback:Function;
      
      public function DeBouncer(param1:int, param2:int, param3:Function)
      {
         super();
         _tolerateImmediateTimeout = param2;
         this._callback = param3;
         _SafeStr_4902 = new Timer(param1,1);
         _SafeStr_4902.addEventListener("timerComplete",onTimerComplete);
      }
      
      public function trigger(param1:Boolean = false) : void
      {
         if(param1 || _SafeStr_7985 < getTimer() - _tolerateImmediateTimeout)
         {
            _SafeStr_4902.reset();
            execute();
            return;
         }
         _SafeStr_4902.reset();
         _SafeStr_4902.start();
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         execute();
      }
      
      private function execute() : void
      {
         _SafeStr_7985 = getTimer();
         _callback();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_4902.stop();
         _SafeStr_4902.removeEventListener("timerComplete",execute);
         _SafeStr_4902 = null;
         _callback = null;
         _tolerateImmediateTimeout = 0;
         _SafeStr_7985 = 0;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_7985 = "_-W2i"
 */
