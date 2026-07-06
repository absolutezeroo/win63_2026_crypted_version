package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   
   public class DropdownParam
   {
      
      private var _caption:String;
      
      private var _SafeStr_5343:Vector.<ExpandableDropdownOption>;
      
      private var _SafeStr_7650:String;
      
      private var _onChangeCallback:Function;
      
      public function DropdownParam(param1:String, param2:Vector.<ExpandableDropdownOption> = null, param3:Function = null, param4:String = "")
      {
         super();
         _caption = param1;
         _SafeStr_5343 = param2;
         _onChangeCallback = param3;
         _SafeStr_7650 = param4;
      }
      
      public function get onChangeCallback() : Function
      {
         return _onChangeCallback;
      }
      
      public function get caption() : String
      {
         return _caption;
      }
      
      public function get options() : Vector.<ExpandableDropdownOption>
      {
         return _SafeStr_5343;
      }
      
      public function get showMoreLocalization() : String
      {
         return _SafeStr_7650;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5343 = "_-G2S"
 * @identifier _SafeStr_7650 = "_-J1w"
 */
