package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   
   public class _SafeCls_4378 extends _SafeCls_4352
   {
      
      public function _SafeCls_4378()
      {
         super();
      }
      
      override public function get code() : int
      {
         return SelectorCodes.USERS_WITH_VARIABLE;
      }
      
      override protected function get variableSource() : int
      {
         return WiredInputSourcePicker.USER_SOURCE;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4352 = "_-c1S"
 * @identifier _SafeCls_4378 = "_-rE"
 */
