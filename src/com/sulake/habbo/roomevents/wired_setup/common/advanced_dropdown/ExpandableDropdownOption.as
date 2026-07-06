package com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown
{
   public class ExpandableDropdownOption
   {
      
      private var _SafeStr_4872:int;
      
      private var _displayString:String;
      
      private var _SafeStr_10076:Boolean;
      
      public function ExpandableDropdownOption(param1:int, param2:String, param3:Boolean = false)
      {
         super();
         _SafeStr_4872 = param1;
         _displayString = param2;
         _SafeStr_10076 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get displayString() : String
      {
         return _displayString;
      }
      
      public function get isAdvanced() : Boolean
      {
         return _SafeStr_10076;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_10076 = "_-w1Q"
 */
