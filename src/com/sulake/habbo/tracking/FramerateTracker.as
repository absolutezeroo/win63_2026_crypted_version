package com.sulake.habbo.tracking
{
   public class FramerateTracker
   {
      
      private var _lastReport:int;
      
      private var _SafeStr_6889:int;
      
      private var _SafeStr_5359:Number;
      
      private var _SafeStr_8394:int;
      
      private var _habboTracking:HabboTracking;
      
      public function FramerateTracker(param1:HabboTracking)
      {
         super();
         _habboTracking = param1;
      }
      
      public function get frameRate() : int
      {
         return Math.round(1000 / _SafeStr_5359);
      }
      
      public function trackUpdate(param1:uint, param2:int) : void
      {
         var _loc3_:Number = NaN;
         _SafeStr_6889 = _SafeStr_6889 + 1;
         if(_SafeStr_6889 == 1)
         {
            _SafeStr_5359 = param1;
            _lastReport = param2;
         }
         else
         {
            _loc3_ = _SafeStr_6889;
            _SafeStr_5359 = _SafeStr_5359 * (_loc3_ - 1) / _loc3_ + param1 / _loc3_;
         }
         if(param2 - _lastReport >= _habboTracking.getInteger("tracking.framerate.reportInterval.seconds",300) * 1000)
         {
            _SafeStr_6889 = 0;
            if(_SafeStr_8394 < _habboTracking.getInteger("tracking.framerate.maximumEvents",5))
            {
               _habboTracking.trackGoogle("performance","averageFramerate",frameRate);
               _SafeStr_8394 = _SafeStr_8394 + 1;
               _lastReport = param2;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5359 = "_-lz"
 * @identifier _SafeStr_6889 = "_-9D"
 * @identifier _SafeStr_8394 = "_-42r"
 */
