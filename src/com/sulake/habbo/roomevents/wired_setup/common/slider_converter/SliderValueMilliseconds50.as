package com.sulake.habbo.roomevents.wired_setup.common.slider_converter
{
   public class SliderValueMilliseconds50 implements _SafeCls_4330
   {
      
      public function SliderValueMilliseconds50()
      {
         super();
      }
      
      public function toIntParam(param1:String) : int
      {
         return int(Number(param1) / 50);
      }
      
      public function toString(param1:int) : String
      {
         return "" + param1 * 50;
      }
      
      public function get precision() : int
      {
         return -1;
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
