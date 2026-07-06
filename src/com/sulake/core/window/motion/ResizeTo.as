package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_1728;
   
   use namespace friend;
   
   public class ResizeTo extends Interval
   {
      
      protected var _SafeStr_8670:Number;
      
      protected var _SafeStr_8521:Number;
      
      protected var _SafeStr_9405:Number;
      
      protected var _SafeStr_9919:Number;
      
      protected var _SafeStr_10104:Number;
      
      protected var _SafeStr_9874:Number;
      
      public function ResizeTo(param1:_SafeCls_1728, param2:int, param3:int, param4:int)
      {
         super(param1,param2);
         _SafeStr_9405 = param3;
         _SafeStr_9919 = param4;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_8670 = target.width;
         _SafeStr_8521 = target.height;
         _SafeStr_10104 = _SafeStr_9405 - _SafeStr_8670;
         _SafeStr_9874 = _SafeStr_9919 - _SafeStr_8521;
      }
      
      override friend function update(param1:Number) : void
      {
         target.width = _SafeStr_8670 + _SafeStr_10104 * param1;
         target.height = _SafeStr_8521 + _SafeStr_9874 * param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_8521 = "_-Nm"
 * @identifier _SafeStr_8670 = "_-s1q"
 * @identifier _SafeStr_9405 = "_-31M"
 * @identifier _SafeStr_9874 = "_-L1t"
 * @identifier _SafeStr_9919 = "_-g1g"
 * @identifier _SafeStr_10104 = "_-v3"
 */
