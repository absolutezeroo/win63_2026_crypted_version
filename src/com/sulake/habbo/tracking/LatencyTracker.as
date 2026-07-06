package com.sulake.habbo.tracking
{
   import _SafePkg_2059._SafeCls_2058;
   import _SafePkg_3774._SafeCls_3773;
   import _SafePkg_2176._SafeCls_2653;
   import _SafePkg_2176._SafeCls_3505;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import flash.utils.getTimer;
   
   public class LatencyTracker implements _SafeCls_47
   {
      
      private var _SafeStr_4597:Boolean = false;
      
      private var _SafeStr_8202:int = 0;
      
      private var _SafeStr_8438:int = 0;
      
      private var _SafeStr_8421:int = 0;
      
      private var _SafeStr_8980:int = 0;
      
      private var _lastTestTime:int = 0;
      
      private var _SafeStr_8465:int = 0;
      
      private var _SafeStr_9926:int = -1;
      
      private var _latencyValues:Array;
      
      private var _SafeStr_5678:_SafeCls_481;
      
      private var _habboTracking:HabboTracking;
      
      public function LatencyTracker(param1:HabboTracking)
      {
         super();
         _habboTracking = param1;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_4597 = false;
         if(_SafeStr_5678 != null)
         {
            _SafeStr_5678.dispose();
            _SafeStr_5678 = null;
         }
         _latencyValues = null;
         _habboTracking = null;
      }
      
      public function init() : void
      {
         _SafeStr_8438 = _habboTracking.getInteger("latencytest.interval",20000);
         _SafeStr_8421 = _habboTracking.getInteger("latencytest.report.index",100);
         _SafeStr_8980 = _habboTracking.getInteger("latencytest.report.delta",3);
         if(_SafeStr_8438 < 1)
         {
            return;
         }
         _SafeStr_5678 = new _SafeCls_481();
         _latencyValues = [];
         _SafeStr_4597 = true;
      }
      
      public function update(param1:uint, param2:int) : void
      {
         if(!_SafeStr_4597)
         {
            return;
         }
         if(param2 - _lastTestTime > _SafeStr_8438)
         {
            testLatency();
         }
      }
      
      private function testLatency() : void
      {
         _lastTestTime = getTimer();
         _SafeStr_5678.add(_SafeStr_8202,_lastTestTime);
         _habboTracking.send(new _SafeCls_2653(_SafeStr_8202));
         _SafeStr_8202 = _SafeStr_8202 + 1;
      }
      
      public function onPingResponse(param1:_SafeCls_2058) : void
      {
         var _loc7_:int = 0;
         var _loc2_:int = 0;
         var _loc10_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc11_:_SafeCls_3505 = null;
         if(_SafeStr_5678 == null || _latencyValues == null)
         {
            return;
         }
         var _loc4_:_SafeCls_3773 = param1.getParser();
         var _loc9_:int = _SafeStr_5678.getValue(_loc4_.requestId);
         _SafeStr_5678.remove(_loc4_.requestId);
         _latencyValues.push(_SafeStr_9926 = getTimer() - _loc9_);
         if(_latencyValues.length == _SafeStr_8421 && _SafeStr_8421 > 0)
         {
            _loc7_ = 0;
            _loc2_ = 0;
            _loc10_ = 0;
            _loc8_ = 0;
            while(_loc8_ < _latencyValues.length)
            {
               _loc7_ += _latencyValues[_loc8_];
               _loc8_++;
            }
            _loc5_ = _loc7_ / _latencyValues.length;
            _loc8_ = 0;
            while(_loc8_ < _latencyValues.length)
            {
               if(_latencyValues[_loc8_] < _loc5_ * 2)
               {
                  _loc2_ += _latencyValues[_loc8_];
                  _loc10_++;
               }
               _loc8_++;
            }
            if(_loc10_ == 0)
            {
               _latencyValues = [];
               return;
            }
            _loc3_ = _loc2_ / _loc10_;
            if(Math.abs(_loc5_ - _SafeStr_8465) > _SafeStr_8980 || _SafeStr_8465 == 0)
            {
               _SafeStr_8465 = _loc5_;
               _loc11_ = new _SafeCls_3505(_loc5_,_loc3_,_latencyValues.length);
               _habboTracking.send(_loc11_);
            }
            _latencyValues = [];
         }
      }
      
      public function get disposed() : Boolean
      {
         return _habboTracking == null;
      }
      
      public function get latestLatency() : int
      {
         return _SafeStr_9926;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2058 = "_-t1j"
 * @identifier _SafeCls_2653 = "_-es"
 * @identifier _SafeCls_3505 = "_-ji"
 * @identifier _SafeCls_3773 = "_-22g"
 * @identifier _SafePkg_2059 = "_-I2T"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafePkg_3774 = "_-L1R"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_5678 = "_-YG"
 * @identifier _SafeStr_8202 = "_-11B"
 * @identifier _SafeStr_8421 = "_-Na"
 * @identifier _SafeStr_8438 = "_-V1a"
 * @identifier _SafeStr_8465 = "_-Ky"
 * @identifier _SafeStr_8980 = "_-L1O"
 * @identifier _SafeStr_9926 = "_-7Z"
 */
