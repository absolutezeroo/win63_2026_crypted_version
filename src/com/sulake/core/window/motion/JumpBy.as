package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_1728;
   
   use namespace friend;
   
   public class JumpBy extends Interval
   {
      
      protected var _SafeStr_8425:int;
      
      protected var _SafeStr_8365:int;
      
      protected var _SafeStr_6789:Number;
      
      protected var _SafeStr_6784:Number;
      
      protected var _SafeStr_4970:Number;
      
      protected var _SafeStr_9616:int;
      
      public function JumpBy(param1:_SafeCls_1728, param2:int, param3:int, param4:int, param5:int, param6:int)
      {
         super(param1,param2);
         _SafeStr_6789 = param3;
         _SafeStr_6784 = param4;
         _SafeStr_4970 = -param5;
         _SafeStr_9616 = param6;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_8425 = target.x;
         _SafeStr_8365 = target.y;
      }
      
      override friend function update(param1:Number) : void
      {
         super.friend::update(param1);
         target.x = _SafeStr_8425 + _SafeStr_6789 * param1;
         target.y = _SafeStr_8365 + _SafeStr_4970 * Math.abs(Math.sin(param1 * 3.141592653589793 * _SafeStr_9616)) + _SafeStr_6784 * param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_6784 = "_-lR"
 * @identifier _SafeStr_6789 = "_-72X"
 * @identifier _SafeStr_8365 = "_-KA"
 * @identifier _SafeStr_8425 = "_-F2t"
 * @identifier _SafeStr_9616 = "_-y1A"
 */
