package com.sulake.habbo.window.utils
{
   public class AnimatedScalar
   {
      
      private static const MAX_INTEGRATION_STEP_MS:Number = 8;
      
      private var _SafeStr_6545:Number;
      
      private var _SafeStr_6461:Number;
      
      private var _SafeStr_6144:Number;
      
      private var _lastUpdateTimeMs:Number = 0;
      
      private var _SafeStr_4926:Number = 0;
      
      private var _SafeStr_4743:Number = 0;
      
      private var _SafeStr_4717:Number = 0;
      
      public function AnimatedScalar(param1:Number, param2:Number, param3:Number)
      {
         super();
         _SafeStr_6545 = Math.max(0,param1);
         _SafeStr_6461 = Math.max(0,param2);
         _SafeStr_6144 = Math.max(0,param3);
      }
      
      public function get value() : Number
      {
         return _SafeStr_4717;
      }
      
      public function snapTo(param1:Number, param2:Number) : void
      {
         _lastUpdateTimeMs = param2;
         _SafeStr_4926 = 0;
         _SafeStr_4743 = param1;
         _SafeStr_4717 = param1;
      }
      
      public function setTarget(param1:Number, param2:Number) : void
      {
         update(param2);
         _SafeStr_4743 = param1;
         _lastUpdateTimeMs = param2;
         var _loc3_:Number = resolveDirectionToTarget();
         if(_loc3_ == 0)
         {
            settle();
            return;
         }
         _SafeStr_4926 = _loc3_ * Math.min(Math.abs(_SafeStr_4926),_SafeStr_6461);
      }
      
      public function needsUpdate(param1:Number, param2:Number = 1) : Boolean
      {
         if(param2 > 0 && int(_SafeStr_4743 * param2) != int(_SafeStr_4717 * param2))
         {
            return true;
         }
         return Math.abs(_SafeStr_4743 - _SafeStr_4717) > _SafeStr_6144 || Math.abs(_SafeStr_4926) > _SafeStr_6144;
      }
      
      public function update(param1:Number) : Boolean
      {
         var _loc4_:Number = NaN;
         var _loc2_:Number = Math.max(0,param1 - _lastUpdateTimeMs);
         if(_loc2_ <= 0 || isSettled())
         {
            _lastUpdateTimeMs = param1;
            return false;
         }
         var _loc3_:Number = _SafeStr_4717;
         while(_loc2_ > 0 && !isSettled())
         {
            _loc4_ = Math.min(_loc2_,8);
            integrateStep(_loc4_);
            _loc2_ -= _loc4_;
         }
         _lastUpdateTimeMs = param1;
         return _SafeStr_4717 != _loc3_;
      }
      
      private function settle() : Boolean
      {
         var _loc1_:Boolean = _SafeStr_4717 != _SafeStr_4743 || _SafeStr_4926 != 0;
         _SafeStr_4717 = _SafeStr_4743;
         _SafeStr_4926 = 0;
         return _loc1_;
      }
      
      private function integrateStep(param1:Number) : void
      {
         var _loc3_:Number = _SafeStr_4743 - _SafeStr_4717;
         var _loc6_:Number = sign(_loc3_);
         if(_loc6_ == 0 || Math.abs(_loc3_) <= _SafeStr_6144)
         {
            settle();
            return;
         }
         var _loc2_:Number = resolveAcceleration(_loc6_);
         var _loc5_:Number = _SafeStr_4717 + _SafeStr_4926 * param1 + 0.5 * _loc2_ * param1 * param1;
         var _loc4_:Number = _SafeStr_4926 + _loc2_ * param1;
         if(sign(_SafeStr_4743 - _loc5_) != _loc6_ || Math.abs(_SafeStr_4743 - _loc5_) <= _SafeStr_6144)
         {
            settle();
            return;
         }
         if(_SafeStr_6461 > 0 && Math.abs(_loc4_) > _SafeStr_6461)
         {
            _loc4_ = sign(_loc4_) * _SafeStr_6461;
         }
         if(_SafeStr_4926 != 0 && sign(_loc4_) != sign(_SafeStr_4926) && sign(_loc2_) != _loc6_)
         {
            _loc4_ = 0;
         }
         _SafeStr_4717 = _loc5_;
         _SafeStr_4926 = _loc4_;
      }
      
      private function resolveAcceleration(param1:Number) : Number
      {
         if(_SafeStr_6545 <= 0)
         {
            return 0;
         }
         var _loc3_:Number = _SafeStr_4926 * param1;
         if(_loc3_ < 0)
         {
            return param1 * _SafeStr_6545;
         }
         var _loc2_:Number = _loc3_ * _loc3_ / (2 * _SafeStr_6545);
         if(_loc2_ >= Math.abs(_SafeStr_4743 - _SafeStr_4717))
         {
            return -param1 * _SafeStr_6545;
         }
         if(_SafeStr_6461 > 0 && _loc3_ >= _SafeStr_6461)
         {
            return 0;
         }
         return param1 * _SafeStr_6545;
      }
      
      private function resolveDirectionToTarget() : Number
      {
         var _loc1_:Number = _SafeStr_4743 - _SafeStr_4717;
         return Math.abs(_loc1_) <= _SafeStr_6144 ? 0 : sign(_loc1_);
      }
      
      private function isSettled() : Boolean
      {
         return Math.abs(_SafeStr_4743 - _SafeStr_4717) <= _SafeStr_6144 && Math.abs(_SafeStr_4926) <= _SafeStr_6144;
      }
      
      private function sign(param1:Number) : Number
      {
         if(param1 > 0)
         {
            return 1;
         }
         if(param1 < 0)
         {
            return -1;
         }
         return 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_4743 = "_-v1S"
 * @identifier _SafeStr_4926 = "_-pI"
 * @identifier _SafeStr_6144 = "_-T1F"
 * @identifier _SafeStr_6461 = "_-22O"
 * @identifier _SafeStr_6545 = "_-A1w"
 */
