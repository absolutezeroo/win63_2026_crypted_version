package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_3851._SafeCls_4480;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.VariableNameSection;
   
   public class _SafeCls_4097 extends DefaultElement implements _SafeCls_3688
   {
      
      private var _initialVariableName:String;
      
      public function _SafeCls_4097()
      {
         super();
      }
      
      protected static function isVariableStored(param1:int) : Boolean
      {
         return param1 == _SafeCls_4480._SafeStr_9570 || param1 == _SafeCls_4480._SafeStr_9550;
      }
      
      public function set initialVariableName(param1:String) : void
      {
         _initialVariableName = param1;
         variableNameSection.variableName = param1;
      }
      
      public function get initialVariableName() : String
      {
         return _initialVariableName;
      }
      
      public function variableType() : int
      {
         return 0;
      }
      
      protected function get variableNameSection() : VariableNameSection
      {
         return null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3688 = "_-821"
 * @identifier _SafeCls_4097 = "_-R1N"
 * @identifier _SafeCls_4480 = "_-11j"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_9550 = "_-72c"
 * @identifier _SafeStr_9570 = "_-12e"
 */
