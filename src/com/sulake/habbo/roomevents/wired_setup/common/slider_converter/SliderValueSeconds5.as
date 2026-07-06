package com.sulake.habbo.roomevents.wired_setup.common.slider_converter
{
   public class SliderValueSeconds5 implements _SafeCls_4330
   {
      
      public function SliderValueSeconds5()
      {
         super();
      }
      
      public function toIntParam(param1:String) : int
      {
         return Math.round(Number(param1) / 5);
      }
      
      public function toString(param1:int) : String
      {
         return String(param1 * 5);
      }
      
      public function get precision() : int
      {
         return 0;
      }
      
      public function get endsWithFive() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4330 = "_-e1z"
 */
