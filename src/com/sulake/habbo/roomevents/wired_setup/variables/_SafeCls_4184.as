package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_3851._SafeCls_4496;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.VariableNameSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4184 extends _SafeCls_4097
   {
      
      public static var STRING_PARAM_SPLITTER:String = "\t";
      
      private var _variableName:VariableNameSection;
      
      private var _SafeStr_7571:TextInputPreset;
      
      public function _SafeCls_4184()
      {
         super();
      }
      
      override public function get code() : int
      {
         return VariableCodes._SafeStr_10320;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _variableName = param1.createVariableNameSection();
         _SafeStr_7571 = param1.createTextInput(new TextInputParam("",100,"1234.."));
         var _loc4_:SectionPreset = param1.createSection("${wiredfurni.params.variables.daily_task_name}",_SafeStr_7571);
         param3.addElements(_variableName,_loc4_);
      }
      
      override public function readStringParamFromForm() : String
      {
         return _variableName.variableName + STRING_PARAM_SPLITTER + _SafeStr_7571.text;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc2_:Array = param1.stringParam.split(STRING_PARAM_SPLITTER);
         initialVariableName = _loc2_.length > 0 ? _loc2_[0] : "";
         _SafeStr_7571.text = _loc2_.length > 1 ? _loc2_[1] : "";
      }
      
      override protected function get variableNameSection() : VariableNameSection
      {
         return _variableName;
      }
      
      override public function variableType() : int
      {
         return _SafeCls_4496.USER;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4097 = "_-R1N"
 * @identifier _SafeCls_4184 = "_-515"
 * @identifier _SafeCls_4496 = "_-51U"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_7571 = "_-2U"
 * @identifier _SafeStr_10320 = "_-72T"
 */
