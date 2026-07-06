package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_3851._SafeCls_4123;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ChooseVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.VariableNameSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4356 extends _SafeCls_4097
   {
      
      private var _variableName:VariableNameSection;
      
      private var _SafeStr_5259:ChooseVariableSection;
      
      private var _SafeStr_7007:WiredVariable;
      
      public function _SafeCls_4356()
      {
         super();
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.variableType != _SafeCls_4123._SafeStr_9747;
      }
      
      override public function get code() : int
      {
         return VariableCodes.ECHO_VARIABLE;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _variableName = param1.createVariableNameSection();
         _SafeStr_5259 = param1.createChooseVariableSection(-1,[WiredInputSourcePicker._SafeStr_4603,WiredInputSourcePicker.USER_SOURCE,VariableExtraSourceTypes.GLOBAL_SOURCE,VariableExtraSourceTypes.CONTEXT_SOURCE],variableSelectionFilter,onVariableSelected);
         param3.addElements(_variableName,_SafeStr_5259);
      }
      
      override public function readStringParamFromForm() : String
      {
         return _variableName.variableName;
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_SafeStr_5259.finalizeSelection];
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc3_:String = param1.variableIds[0];
         var _loc4_:int = WiredInputSourcePicker.USER_SOURCE;
         var _loc2_:WiredVariable = Util.findVariableById(param1.wiredContext.roomVariablesList.variables,_loc3_);
         if(_loc2_ != null)
         {
            _loc4_ = _loc2_.variableTarget;
         }
         _SafeStr_5259.init(param1.wiredContext.roomVariablesList,_loc3_,_loc4_);
         _SafeStr_7007 = _SafeStr_5259.selected;
         initialVariableName = param1.stringParam;
      }
      
      override public function onEditInitialized() : void
      {
         _SafeStr_5259.onEditInitialized();
      }
      
      private function onVariableSelected(param1:WiredVariable) : void
      {
         if(_variableName.variableName.length == 0 || _SafeStr_7007 != null && defaultEchoVarName(_SafeStr_7007) == _variableName.variableName)
         {
            _variableName.variableName = param1 == null ? "" : defaultEchoVarName(param1);
         }
         _SafeStr_7007 = param1;
      }
      
      private function defaultEchoVarName(param1:WiredVariable) : String
      {
         return Util.flatVariableName(param1);
      }
      
      override protected function get variableNameSection() : VariableNameSection
      {
         return _variableName;
      }
      
      override public function variableType() : int
      {
         return _SafeStr_5259.target;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4097 = "_-R1N"
 * @identifier _SafeCls_4123 = "_-h1g"
 * @identifier _SafeCls_4356 = "_-O2O"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_5259 = "_-zV"
 * @identifier _SafeStr_7007 = "_-s1n"
 * @identifier _SafeStr_9747 = "_-U1k"
 */
