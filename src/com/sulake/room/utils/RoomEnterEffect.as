package com.sulake.room.utils
{
   import flash.utils.getTimer;
   
   public class RoomEnterEffect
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
      
      private static var _SafeStr_8014:int = 2000;
      
      public function RoomEnterEffect()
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
      
      public static function turnVisualizationOff() : void
      {
         _SafeStr_7564 = false;
      }
      
      public static function isVisualizationOn() : Boolean
      {
         return _SafeStr_7564 && isRunning();
      }
      
      public static function isRunning() : Boolean
      {
         if(_SafeStr_4597 == 1 || _SafeStr_4597 == 2)
         {
            return true;
         }
         return false;
      }
      
      public static function getDelta(param1:Number = 0, param2:Number = 1) : Number
      {
         return Math.min(Math.max(_SafeStr_8020,param1),param2);
      }
      
      public static function get totalRunningTime() : int
      {
         return _SafeStr_7383 + _SafeStr_8014;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_7383 = "_-V2W"
 * @identifier _SafeStr_7564 = "_-A2d"
 * @identifier _SafeStr_8014 = "_-wY"
 * @identifier _SafeStr_8020 = "_-er"
 * @identifier _SafeStr_9464 = "_-I2m"
 */
