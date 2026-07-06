package com.sulake.room.utils
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class RoomRotatingEffect
   {
      
      public static const STATE_NOT_INITIALIZED:int = 0;
      
      public static const STATE_START_DELAY:int = 1;
      
      public static const STATE_RUNNING:int = 2;
      
      public static const STATE_OVER:int = 3;
      
      private static var _SafeStr_4597:int = 0;
      
      private static var _SafeStr_7564:Boolean = false;
      
      private static var _SafeStr_8020:Number;
      
      private static var _SafeStr_9464:int = 0;
      
      private static var _SafeStr_7383:int = 20000;
      
      private static var _SafeStr_8014:int = 5000;
      
      private static var _SafeStr_5723:Timer;
      
      public function RoomRotatingEffect()
      {
         super();
      }
      
      public static function init(param1:int, param2:int) : void
      {
         _SafeStr_8020 = 0;
         _SafeStr_7383 = param1;
         _SafeStr_8014 = param2;
         _SafeStr_9464 = getTimer();
         _SafeStr_4597 = 1;
      }
      
      public static function turnVisualizationOn() : void
      {
         if(_SafeStr_4597 == 0 || _SafeStr_4597 == 3)
         {
            return;
         }
         if(_SafeStr_5723 == null || !_SafeStr_5723.running)
         {
            _SafeStr_5723 = new Timer(_SafeStr_8014,1);
            _SafeStr_5723.addEventListener("timerComplete",turnVisualizationOff);
            _SafeStr_5723.start();
         }
         var _loc1_:int = getTimer() - _SafeStr_9464;
         if(_loc1_ > _SafeStr_7383 + _SafeStr_8014)
         {
            _SafeStr_4597 = 3;
            return;
         }
         _SafeStr_7564 = true;
         if(_loc1_ < _SafeStr_7383)
         {
            _SafeStr_4597 = 1;
            return;
         }
         _SafeStr_4597 = 2;
         _SafeStr_8020 = (_loc1_ - _SafeStr_7383) / _SafeStr_8014;
      }
      
      public static function turnVisualizationOff(param1:TimerEvent) : void
      {
         _SafeStr_7564 = false;
         _SafeStr_5723.stop();
         _SafeStr_5723.removeEventListener("timerComplete",turnVisualizationOff);
         _SafeStr_5723 = null;
      }
      
      public static function isVisualizationOn() : Boolean
      {
         return _SafeStr_7564 && isRunning();
      }
      
      private static function isRunning() : Boolean
      {
         if(_SafeStr_4597 == 1 || _SafeStr_4597 == 2)
         {
            return true;
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_5723 = "_-V21"
 * @identifier _SafeStr_7383 = "_-V2W"
 * @identifier _SafeStr_7564 = "_-A2d"
 * @identifier _SafeStr_8014 = "_-wY"
 * @identifier _SafeStr_8020 = "_-er"
 * @identifier _SafeStr_9464 = "_-I2m"
 */
