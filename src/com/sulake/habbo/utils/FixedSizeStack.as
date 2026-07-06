package com.sulake.habbo.utils
{
   public class FixedSizeStack
   {
      
      private var _SafeStr_4556:Array = [];
      
      private var _SafeStr_7341:int = 0;
      
      private var _index:int = 0;
      
      public function FixedSizeStack(param1:int)
      {
         super();
         _SafeStr_7341 = param1;
      }
      
      public function reset() : void
      {
         _SafeStr_4556 = [];
         _index = 0;
      }
      
      public function addValue(param1:int) : void
      {
         if(_SafeStr_4556.length < _SafeStr_7341)
         {
            _SafeStr_4556.push(param1);
         }
         else
         {
            _SafeStr_4556[_index] = param1;
         }
         _index = (_index + 1) % _SafeStr_7341;
      }
      
      public function getMax() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = -2147483648;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_7341)
         {
            if(_SafeStr_4556[_loc1_] > _loc2_)
            {
               _loc2_ = int(_SafeStr_4556[_loc1_]);
            }
            _loc1_++;
         }
         return _loc2_;
      }
      
      public function getMin() : int
      {
         var _loc1_:int = 0;
         var _loc2_:int = 2147483647;
         _loc1_ = 0;
         while(_loc1_ < _SafeStr_7341)
         {
            if(_SafeStr_4556[_loc1_] < _loc2_)
            {
               _loc2_ = int(_SafeStr_4556[_loc1_]);
            }
            _loc1_++;
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_7341 = "_-A1f"
 */
