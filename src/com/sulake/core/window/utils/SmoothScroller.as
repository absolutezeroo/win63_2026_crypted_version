package com.sulake.core.window.utils
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class SmoothScroller
   {
      
      public static const DEFAULT_SCROLL_STEP:Number = 25;
      
      private static const DEFAULT_MAX_DURATION_MS:Number = 200;
      
      private static const INVERSE_DELTA_RAMP_START_PX:Number = 120;
      
      private static const INVERSE_DELTA_RAMP_END_PX:Number = 480;
      
      private static const INVERSE_DELTA_MIN_DURATION_SCALE:Number = 0.5;
      
      private static const VELOCITY_BOUND_FUDGE:Number = 2.5;
      
      private static const _SafeStr_10681:Number = 0.01;
      
      private static const CURVE_X1:Number = 0.42;
      
      private static const CURVE_X2:Number = 0.58;
      
      private static const CURVE_Y2:Number = 1;
      
      private static const MAX_SLOPE:Number = 1000;
      
      private static const NEWTON_ITERATIONS:int = 4;
      
      private static const BINARY_SEARCH_ITERATIONS:int = 8;
      
      private var _SafeStr_7717:Function;
      
      private var _SafeStr_7609:Function;
      
      private var _SafeStr_8078:Function;
      
      private var _SafeStr_7326:Function;
      
      private var _SafeStr_8718:Number = 25;
      
      private var _SafeStr_7117:Number = 200;
      
      private var _SafeStr_8378:Number = 100;
      
      private var _SafeStr_7878:Boolean = true;
      
      private var _SafeStr_9952:Boolean = true;
      
      private var _SafeStr_5188:Timer;
      
      private var _SafeStr_9082:Number = 16.666666666666668;
      
      private var _SafeStr_4909:Number = 0;
      
      private var _SafeStr_4752:Number = 0;
      
      private var _SafeStr_4842:Number = 0;
      
      private var _SafeStr_4890:Number = 0;
      
      private var _curveControlY1:Number = 0;
      
      public function SmoothScroller(param1:Function, param2:Function, param3:Function, param4:Number = 200, param5:int = 60, param6:Boolean = true, param7:Function = null, param8:Number = NaN, param9:Boolean = true)
      {
         super();
         if(!isNaN(param8))
         {
            _SafeStr_8718 = param8;
         }
         duration = param4;
         _SafeStr_7878 = param6;
         _SafeStr_9952 = param9;
         _SafeStr_7326 = param7;
         _SafeStr_7717 = param1;
         _SafeStr_7609 = param2;
         _SafeStr_8078 = param3;
         _SafeStr_5188 = new Timer(_SafeStr_9082 = int(1000 / param5));
         _SafeStr_5188.addEventListener("timer",updateScrolling);
      }
      
      private static function getBezierValue(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Number
      {
         param1 = clamp(param1,0,1);
         var _loc6_:Number = solveCurveTForX(param1,param2,param4);
         return sampleCurve(_loc6_,param3,param5);
      }
      
      private static function getBezierSlope(param1:Number, param2:Number, param3:Number, param4:Number, param5:Number) : Number
      {
         param1 = clamp(param1,0,1);
         var _loc6_:Number = solveCurveTForX(param1,param2,param4);
         var _loc7_:Number = sampleCurveDerivative(_loc6_,param2,param4);
         if(Math.abs(_loc7_) < 0.01)
         {
            return 0;
         }
         var _loc8_:Number = sampleCurveDerivative(_loc6_,param3,param5);
         return _loc8_ / _loc7_;
      }
      
      private static function solveCurveTForX(param1:Number, param2:Number, param3:Number) : Number
      {
         var _loc9_:int = 0;
         var _loc6_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:Number = param1;
         _loc9_ = 0;
         while(_loc9_ < 4)
         {
            _loc6_ = sampleCurve(_loc5_,param2,param3) - param1;
            if(Math.abs(_loc6_) < 0.01)
            {
               return _loc5_;
            }
            _loc4_ = sampleCurveDerivative(_loc5_,param2,param3);
            if(Math.abs(_loc4_) < 0.01)
            {
               break;
            }
            _loc5_ -= _loc6_ / _loc4_;
            _loc9_++;
         }
         var _loc7_:Number = 0;
         var _loc8_:Number = 1;
         _loc5_ = param1;
         _loc9_ = 0;
         while(_loc9_ < 8)
         {
            _loc6_ = sampleCurve(_loc5_,param2,param3);
            if(Math.abs(_loc6_ - param1) < 0.01)
            {
               return _loc5_;
            }
            if(_loc6_ > param1)
            {
               _loc8_ = _loc5_;
            }
            else
            {
               _loc7_ = _loc5_;
            }
            _loc5_ = (_loc8_ + _loc7_) * 0.5;
            _loc9_++;
         }
         return _loc5_;
      }
      
      private static function sampleCurve(param1:Number, param2:Number, param3:Number) : Number
      {
         return ((getCurveA(param2,param3) * param1 + getCurveB(param2,param3)) * param1 + getCurveC(param2)) * param1;
      }
      
      private static function sampleCurveDerivative(param1:Number, param2:Number, param3:Number) : Number
      {
         return 3 * getCurveA(param2,param3) * param1 * param1 + 2 * getCurveB(param2,param3) * param1 + getCurveC(param2);
      }
      
      private static function getCurveA(param1:Number, param2:Number) : Number
      {
         return 1 - 3 * param2 + 3 * param1;
      }
      
      private static function getCurveB(param1:Number, param2:Number) : Number
      {
         return 3 * param2 - 6 * param1;
      }
      
      private static function getCurveC(param1:Number) : Number
      {
         return 3 * param1;
      }
      
      private static function clamp(param1:Number, param2:Number, param3:Number) : Number
      {
         if(param1 < param2)
         {
            return param2;
         }
         if(param1 > param3)
         {
            return param3;
         }
         return param1;
      }
      
      public function dispose() : void
      {
         stop();
         if(_SafeStr_5188 != null)
         {
            _SafeStr_5188.removeEventListener("timer",updateScrolling);
            _SafeStr_5188 = null;
         }
         _SafeStr_7717 = null;
         _SafeStr_7609 = null;
         _SafeStr_8078 = null;
         _SafeStr_7326 = null;
      }
      
      public function get duration() : Number
      {
         return _SafeStr_7117;
      }
      
      public function set duration(param1:Number) : void
      {
         if(!isFinite(param1) || param1 <= 0)
         {
            param1 = 200;
         }
         _SafeStr_7117 = param1;
         _SafeStr_8378 = param1 * 0.5;
      }
      
      public function get isScrolling() : Boolean
      {
         return _SafeStr_5188 != null && _SafeStr_5188.running;
      }
      
      public function adjustStartPosition(param1:Number) : void
      {
         if(!isScrolling || !isFinite(param1) || param1 == 0)
         {
            return;
         }
         _SafeStr_4909 = clampPosition(_SafeStr_4909 + param1);
         _SafeStr_4752 = clampPosition(_SafeStr_4752 + param1);
      }
      
      public function scrollWithWheel(param1:Number) : Boolean
      {
         return scrollBySteps(param1);
      }
      
      public function scrollBySteps(param1:Number) : Boolean
      {
         if(!isFinite(param1) || param1 == 0)
         {
            return false;
         }
         var _loc6_:Number = getMaxScroll();
         if(_SafeStr_7878 && (!isFinite(_loc6_) || _loc6_ <= 0))
         {
            stop();
            return false;
         }
         var _loc2_:Number = wheelDeltaToScrollDelta(param1,_loc6_);
         if(!isFinite(_loc2_) || _loc2_ == 0)
         {
            return false;
         }
         var _loc4_:Number = getTimer();
         var _loc3_:Number = getPosition();
         var _loc5_:Number = clampPosition((isScrolling ? _SafeStr_4752 : _loc3_) + _loc2_);
         if(Math.abs(_loc5_ - _loc3_) < 0.01 && (!isScrolling || Math.abs(_loc5_ - _SafeStr_4752) < 0.01))
         {
            if(_loc5_ != _loc3_)
            {
               setPosition(_loc5_);
               stop();
               return true;
            }
            stop();
            return false;
         }
         if(isScrolling)
         {
            updateTarget(_loc4_,_loc5_);
         }
         else
         {
            startAnimation(_loc4_,_loc3_,_loc5_);
         }
         if(_SafeStr_4890 <= _SafeStr_4842)
         {
            complete();
            return false;
         }
         _SafeStr_5188.reset();
         _SafeStr_5188.start();
         applyPositionAt(_loc4_ + _SafeStr_9082);
         return true;
      }
      
      public function stop() : void
      {
         stopInternal(false);
      }
      
      public function complete() : void
      {
         if(_SafeStr_4890 > _SafeStr_4842)
         {
            setPosition(clampPosition(_SafeStr_4752));
         }
         stopInternal(true);
      }
      
      private function stopInternal(param1:Boolean) : void
      {
         if(_SafeStr_5188 == null)
         {
            return;
         }
         var _loc2_:Boolean = _SafeStr_5188.running;
         _SafeStr_5188.reset();
         _SafeStr_4842 = 0;
         _SafeStr_4890 = 0;
         _SafeStr_4909 = 0;
         _SafeStr_4752 = 0;
         _curveControlY1 = 0;
         if(param1 && _loc2_ && _SafeStr_7326 != null)
         {
            _SafeStr_7326();
         }
      }
      
      private function startAnimation(param1:Number, param2:Number, param3:Number) : void
      {
         _SafeStr_4909 = clampPosition(param2);
         _SafeStr_4752 = clampPosition(param3);
         _curveControlY1 = 0;
         _SafeStr_4842 = param1;
         _SafeStr_4890 = param1 + getInverseDeltaDurationMs(_SafeStr_4752 - _SafeStr_4909);
      }
      
      private function updateTarget(param1:Number, param2:Number) : void
      {
         param2 = clampPosition(param2);
         if(Math.abs(_SafeStr_4752 - param2) < 0.01)
         {
            _SafeStr_4752 = param2;
            return;
         }
         var _loc4_:Number = getValueAt(param1);
         var _loc7_:Number = param2 - _loc4_;
         if(Math.abs(_loc7_) < 0.01)
         {
            _SafeStr_4909 = _loc4_;
            _SafeStr_4752 = param2;
            _SafeStr_4842 = param1;
            _SafeStr_4890 = param1;
            return;
         }
         if(_SafeStr_4890 - _SafeStr_4842 <= 0.01)
         {
            startAnimation(param1,_loc4_,param2);
            return;
         }
         var _loc5_:Number = calculateVelocity(param1);
         var _loc3_:Number = getBoundedDurationMs(_loc7_,_loc5_);
         if(!isFinite(_loc3_) || _loc3_ < 0.01)
         {
            _SafeStr_4909 = _loc4_;
            _SafeStr_4752 = param2;
            _SafeStr_4842 = param1;
            _SafeStr_4890 = param1;
            return;
         }
         var _loc6_:Number = _loc5_ * (_loc3_ / _loc7_);
         _loc6_ = clamp(_loc6_,-1000,1000);
         _curveControlY1 = _loc6_ * 0.42;
         _SafeStr_4909 = _loc4_;
         _SafeStr_4752 = param2;
         _SafeStr_4842 = param1;
         _SafeStr_4890 = param1 + _loc3_;
      }
      
      private function updateScrolling(param1:TimerEvent) : void
      {
         applyPositionAt(getTimer());
      }
      
      private function applyPositionAt(param1:Number) : void
      {
         setPosition(getValueAt(param1));
         if(param1 >= _SafeStr_4890 || _SafeStr_4890 - _SafeStr_4842 <= 0.01)
         {
            complete();
         }
      }
      
      private function wheelDeltaToScrollDelta(param1:Number, param2:Number) : Number
      {
         if(_SafeStr_7878)
         {
            return -param1 * _SafeStr_8718 / param2;
         }
         return -param1 * _SafeStr_8718;
      }
      
      private function getInverseDeltaDurationMs(param1:Number) : Number
      {
         var _loc3_:Number = Math.abs(param1);
         var _loc2_:Number = _SafeStr_7117;
         if(_loc3_ > 120)
         {
            _loc2_ += (_loc3_ - 120) * (_SafeStr_8378 - _SafeStr_7117) / (480 - 120);
         }
         return clamp(_loc2_,_SafeStr_8378,_SafeStr_7117);
      }
      
      private function getBoundedDurationMs(param1:Number, param2:Number) : Number
      {
         var _loc3_:Number = getInverseDeltaDurationMs(param1);
         var _loc4_:Number = getVelocityBasedDurationBoundMs(param1,param2);
         return Math.min(_loc3_,_loc4_);
      }
      
      private function getVelocityBasedDurationBoundMs(param1:Number, param2:Number) : Number
      {
         if(Math.abs(param1) < 0.01)
         {
            return 0;
         }
         if(Math.abs(param2) < 0.01)
         {
            return 1.7976931348623157e+308;
         }
         var _loc3_:Number = param1 / param2 * 2.5;
         return _loc3_ < 0 ? 1.7976931348623157e+308 : _loc3_;
      }
      
      private function getValueAt(param1:Number) : Number
      {
         var _loc4_:Number = _SafeStr_4890 - _SafeStr_4842;
         if(_loc4_ <= 0.01 || param1 >= _SafeStr_4890)
         {
            return _SafeStr_4752;
         }
         if(param1 <= _SafeStr_4842)
         {
            return _SafeStr_4909;
         }
         var _loc3_:Number = (param1 - _SafeStr_4842) / _loc4_;
         var _loc2_:Number = getBezierValue(_loc3_,0.42,_curveControlY1,0.58,1);
         return _SafeStr_4909 + (_SafeStr_4752 - _SafeStr_4909) * _loc2_;
      }
      
      private function calculateVelocity(param1:Number) : Number
      {
         var _loc4_:Number = _SafeStr_4890 - _SafeStr_4842;
         if(_loc4_ <= 0.01)
         {
            return 0;
         }
         var _loc2_:Number = clamp((param1 - _SafeStr_4842) / _loc4_,0,1);
         var _loc3_:Number = getBezierSlope(_loc2_,0.42,_curveControlY1,0.58,1);
         return _loc3_ * ((_SafeStr_4752 - _SafeStr_4909) / _loc4_);
      }
      
      private function getPosition() : Number
      {
         return _SafeStr_7717();
      }
      
      private function setPosition(param1:Number) : void
      {
         _SafeStr_7609(param1);
      }
      
      private function getMaxScroll() : Number
      {
         return _SafeStr_8078();
      }
      
      private function clampPosition(param1:Number) : Number
      {
         if(!_SafeStr_9952 || !isFinite(param1))
         {
            return param1;
         }
         var _loc2_:Number = getMaxPosition();
         if(!isFinite(_loc2_))
         {
            return param1;
         }
         return clamp(param1,0,_loc2_);
      }
      
      private function getMaxPosition() : Number
      {
         if(_SafeStr_7878)
         {
            return 1;
         }
         var _loc1_:Number = getMaxScroll();
         if(!isFinite(_loc1_) || _loc1_ < 0)
         {
            return NaN;
         }
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4752 = "_-x6"
 * @identifier _SafeStr_4842 = "_-sb"
 * @identifier _SafeStr_4890 = "_-21N"
 * @identifier _SafeStr_4909 = "_-N1W"
 * @identifier _SafeStr_5188 = "_-aD"
 * @identifier _SafeStr_7117 = "_-lV"
 * @identifier _SafeStr_7326 = "_-C1z"
 * @identifier _SafeStr_7609 = "_-XH"
 * @identifier _SafeStr_7717 = "_-4"
 * @identifier _SafeStr_7878 = "_-p1V"
 * @identifier _SafeStr_8078 = "_-IP"
 * @identifier _SafeStr_8378 = "_-G1T"
 * @identifier _SafeStr_8718 = "_-sB"
 * @identifier _SafeStr_9082 = "_-W2b"
 * @identifier _SafeStr_9952 = "_-C8"
 * @identifier _SafeStr_10681 = "_-9z"
 */
