package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements
{
   public class MenuItem implements _SafeCls_4019
   {
      
      private var _name:String;
      
      private var _SafeStr_6330:Function;
      
      private var _SafeStr_8964:String;
      
      private var _hasCheckbox:Boolean;
      
      private var _SafeStr_8961:Function;
      
      public function MenuItem(param1:String, param2:Function, param3:String = "", param4:Boolean = false, param5:Function = null)
      {
         super();
         _name = param1;
         _SafeStr_6330 = param2;
         _SafeStr_8964 = param3;
         _hasCheckbox = param4;
         _SafeStr_8961 = param5;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get onClick() : Function
      {
         return _SafeStr_6330;
      }
      
      public function get tooltip() : String
      {
         return _SafeStr_8964;
      }
      
      public function get hasCheckbox() : Boolean
      {
         return _hasCheckbox;
      }
      
      public function get selectedChange() : Function
      {
         return _SafeStr_8961;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4019 = "_-21G"
 * @identifier _SafeStr_6330 = "_-cC"
 * @identifier _SafeStr_8961 = "_-pX"
 * @identifier _SafeStr_8964 = "_-NS"
 */
