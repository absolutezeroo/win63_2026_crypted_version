package com.sulake.habbo.roomevents.wired_setup.common.slider_converter
{
   public class SliderValueCountOrUnlimited implements _SafeCls_4330
   {
      
      private var _SafeStr_9458:int;
      
      public function SliderValueCountOrUnlimited(param1:int)
      {
         super();
         _SafeStr_9458 = param1;
      }
      
      public function toIntParam(param1:String) : int
      {
         return int(Number(param1));
      }
      
      public function toString(param1:int) : String
      {
         if(param1 == _SafeStr_9458)
         {
            return "∞";
         }
         return "" + param1;
      }
      
      public function get precision() : int
      {
         return 0;
      }
      
      public function get endsWithFive() : Boolean
      {
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4330 = "_-e1z"
 * @identifier _SafeStr_9458 = "_-01m"
 */
