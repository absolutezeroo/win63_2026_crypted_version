package com.sulake.habbo.roomevents.wired_setup.variables
{
   import _SafePkg_3851._SafeCls_4496;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.VariableNameSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4367 extends _SafeCls_4097
   {
      
      private var _SafeStr_9971:int = -1;
      
      private var _variableName:VariableNameSection;
      
      private var _SafeStr_7277:RadioGroupPreset;
      
      private var _SafeStr_7729:CheckboxGroupPreset;
      
      public function _SafeCls_4367()
      {
         super();
      }
      
      override public function get code() : int
      {
         return VariableCodes.USER_VARIABLE;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_7277.selected);
         _loc1_.push(_SafeStr_7729._SafeStr_4547(0).selected ? 1 : 0);
         return _loc1_;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         super.onEditStart(param1);
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:Boolean = param1.intParams[1] != 0;
         _SafeStr_7729._SafeStr_4547(0).selected = _loc3_;
         _SafeStr_9971 = _loc2_;
         _SafeStr_7277.selected = _loc2_;
         initialVariableName = param1.stringParam;
      }
      
      override public function readStringParamFromForm() : String
      {
         return _variableName.variableName;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _variableName = param1.createVariableNameSection();
         _SafeStr_7729 = param1.createCheckboxGroup([new CheckboxOptionParam(l("variables.settings.has_value"))]);
         var _loc4_:SectionPreset = param1.createSection(l("variables.settings"),_SafeStr_7729);
         _SafeStr_7277 = param1.createRadioGroup([new RadioButtonParam(0,l("variables.availability.0")),new RadioButtonParam(10,l("variables.availability.10")),new RadioButtonParam(11,l("variables.availability.11"))]);
         var _loc5_:SectionPreset = param1.createSection(l("variables.availability"),_SafeStr_7277);
         param3.addElements(_variableName,_loc4_,_loc5_);
      }
      
      override public function get requireConfirmation() : Object
      {
         var _loc1_:Boolean = isVariableStored(_SafeStr_9971) && !isVariableStored(_SafeStr_7277.selected);
         if(_loc1_)
         {
            return {
               "title":"${wiredfurni.variables.availability_change.title}",
               "body":"${wiredfurni.variables.availability_change.body}"
            };
         }
         return null;
      }
      
      override public function variableType() : int
      {
         return _SafeCls_4496.USER;
      }
      
      override protected function get variableNameSection() : VariableNameSection
      {
         return _variableName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4097 = "_-R1N"
 * @identifier _SafeCls_4367 = "_-r1U"
 * @identifier _SafeCls_4496 = "_-51U"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_7277 = "_-7G"
 * @identifier _SafeStr_7729 = "_-S1i"
 * @identifier _SafeStr_9971 = "_-AJ"
 */
