package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_1728;
   import flash.utils.getTimer;
   
   use namespace friend;
   
   public class Interval extends Motion
   {
      
      private var _SafeStr_7190:int;
      
      private var _SafeStr_7633:int;
      
      public function Interval(param1:_SafeCls_1728, param2:int)
      {
         super(param1);
         _SafeStr_4819 = false;
         _SafeStr_7633 = param2;
      }
      
      public function get duration() : int
      {
         return _SafeStr_7633;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_4819 = false;
         _SafeStr_7190 = getTimer();
      }
      
      final override friend function tick(param1:int) : void
      {
         var _loc2_:Number = (param1 - _SafeStr_7190) / _SafeStr_7633;
         if(_loc2_ < 1)
         {
            update(_loc2_);
         }
         else
         {
            update(1);
            _SafeStr_4819 = true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4819 = "_-T1C"
 * @identifier _SafeStr_7190 = "_-U17"
 * @identifier _SafeStr_7633 = "_-K19"
 */
