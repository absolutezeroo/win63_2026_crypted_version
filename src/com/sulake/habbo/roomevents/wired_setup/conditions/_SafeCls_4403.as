package com.sulake.habbo.roomevents.wired_setup.conditions
{
   public class _SafeCls_4403 extends DefaultConditionType
   {
      
      public function _SafeCls_4403()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ConditionCodes.TRIGGERER_IS_ON_FURNI;
      }
      
      override public function get negativeCode() : int
      {
         return ConditionCodes.NOT_TRIGGERER_IS_ON_FURNI;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4403 = "_-PC"
 */
