package com.sulake.core.window.motion
{
   import com.sulake.core.window._SafeCls_1728;
   
   use namespace friend;
   
   public class MoveTo extends Interval
   {
      
      protected var _SafeStr_8425:Number;
      
      protected var _SafeStr_8365:Number;
      
      protected var _SafeStr_7150:Number;
      
      protected var _SafeStr_7511:Number;
      
      protected var _SafeStr_6789:Number;
      
      protected var _SafeStr_6784:Number;
      
      public function MoveTo(param1:_SafeCls_1728, param2:int, param3:int, param4:int)
      {
         super(param1,param2);
         _SafeStr_7150 = param3;
         _SafeStr_7511 = param4;
      }
      
      override friend function start() : void
      {
         super.friend::start();
         _SafeStr_8425 = target.x;
         _SafeStr_8365 = target.y;
         _SafeStr_6789 = _SafeStr_7150 - _SafeStr_8425;
         _SafeStr_6784 = _SafeStr_7511 - _SafeStr_8365;
      }
      
      override friend function update(param1:Number) : void
      {
         target.x = _SafeStr_8425 + _SafeStr_6789 * param1;
         target.y = _SafeStr_8365 + _SafeStr_6784 * param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_6784 = "_-lR"
 * @identifier _SafeStr_6789 = "_-72X"
 * @identifier _SafeStr_7150 = "_-id"
 * @identifier _SafeStr_7511 = "_-ZJ"
 * @identifier _SafeStr_8365 = "_-KA"
 * @identifier _SafeStr_8425 = "_-F2t"
 */
