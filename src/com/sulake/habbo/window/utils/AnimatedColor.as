package com.sulake.habbo.window.utils
{
   public class AnimatedColor
   {
      
      private var _durationMs:Number;
      
      private var _SafeStr_6692:uint;
      
      private var _SafeStr_7190:Number = 0;
      
      private var _SafeStr_4743:uint;
      
      private var _SafeStr_4717:uint;
      
      public function AnimatedColor(param1:Number)
      {
         super();
         _durationMs = Math.max(0,param1);
      }
      
      public function get value() : uint
      {
         return _SafeStr_4717;
      }
      
      public function snapTo(param1:uint, param2:Number) : void
      {
         var _loc3_:uint = normalizeColor(param1);
         _SafeStr_6692 = _loc3_;
         _SafeStr_7190 = param2;
         _SafeStr_4743 = _loc3_;
         _SafeStr_4717 = _loc3_;
      }
      
      public function setTarget(param1:uint, param2:Number) : void
      {
         var _loc3_:uint = normalizeColor(param1);
         if(_loc3_ == _SafeStr_4743)
         {
            return;
         }
         update(param2);
         _SafeStr_6692 = _SafeStr_4717;
         _SafeStr_7190 = param2;
         _SafeStr_4743 = _loc3_;
      }
      
      public function needsUpdate(param1:Number) : Boolean
      {
         return _SafeStr_4717 != _SafeStr_4743;
      }
      
      public function update(param1:Number) : Boolean
      {
         var _loc3_:uint = _SafeStr_4717;
         if(_durationMs == 0 || param1 >= _SafeStr_7190 + _durationMs)
         {
            _SafeStr_4717 = _SafeStr_4743;
            return _loc3_ != _SafeStr_4717;
         }
         var _loc2_:Number = Math.max(0,(param1 - _SafeStr_7190) / _durationMs);
         _SafeStr_4717 = fromRgb(interpolateChannel(_SafeStr_6692 >> 16 & 0xFF,_SafeStr_4743 >> 16 & 0xFF,_loc2_),interpolateChannel(_SafeStr_6692 >> 8 & 0xFF,_SafeStr_4743 >> 8 & 0xFF,_loc2_),interpolateChannel(_SafeStr_6692 & 0xFF,_SafeStr_4743 & 0xFF,_loc2_));
         return _loc3_ != _SafeStr_4717;
      }
      
      private function fromRgb(param1:uint, param2:uint, param3:uint) : uint
      {
         return param1 << 16 | param2 << 8 | param3;
      }
      
      private function interpolateChannel(param1:uint, param2:uint, param3:Number) : uint
      {
         return Math.round(param1 + (param2 - param1) * param3);
      }
      
      private function normalizeColor(param1:uint) : uint
      {
         return param1 & 0xFFFFFF;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_4743 = "_-v1S"
 * @identifier _SafeStr_6692 = "_-b1f"
 * @identifier _SafeStr_7190 = "_-U17"
 */
