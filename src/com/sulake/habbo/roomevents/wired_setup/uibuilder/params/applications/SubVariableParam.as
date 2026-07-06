package com.sulake.habbo.roomevents.wired_setup.uibuilder.params.applications
{
   public class SubVariableParam
   {
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      private var _SafeStr_10079:Boolean;
      
      public function SubVariableParam(param1:int, param2:String, param3:Boolean = false)
      {
         super();
         _SafeStr_4872 = param1;
         _name = param2;
         _SafeStr_10079 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get hasExtraText() : Boolean
      {
         return _SafeStr_10079;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_10079 = "_-02x"
 */
