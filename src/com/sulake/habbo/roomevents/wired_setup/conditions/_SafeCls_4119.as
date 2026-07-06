package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SourceTypeSelectorParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.VariablePickerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ValueOrVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4119 extends DefaultConditionType
   {
      
      private var _picker:VariablePickerPreset;
      
      private var _SafeStr_7857:RadioGroupPreset;
      
      private var _section1:SectionPreset;
      
      private var _section2:SectionPreset;
      
      private var _section3:ValueOrVariableSection;
      
      private var _SafeStr_5920:int = 0;
      
      public function _SafeCls_4119()
      {
         super();
      }
      
      private static function variableSelectionFilter1(param1:WiredVariable) : Boolean
      {
         return param1.hasValue;
      }
      
      override public function get code() : int
      {
         return ConditionCodes.VARIABLE_VALUE;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_5920);
         _loc1_.push(_SafeStr_7857.selected);
         _loc1_.push(_section3.option);
         Util.pushIntAsLong(_loc1_,_section3.numberValue);
         _loc1_.push(_section3.target);
         return _loc1_;
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_picker.finalizeSelection,_section3.finalizeSelection];
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc4_:Array = param1.intParams;
         var _loc6_:String = param1.variableIds[0];
         var _loc2_:String = param1.variableIds[1];
         _SafeStr_5920 = _loc4_[0];
         var _loc3_:int = int(_loc4_[1]);
         var _loc5_:int = int(_loc4_[2]);
         var _loc7_:int = int(_loc4_[4]);
         var _loc8_:int = int(_loc4_[5]);
         _picker.init(param1.wiredContext.roomVariablesList,_loc6_,_SafeStr_5920);
         _SafeStr_7857.selected = _loc3_;
         if(_loc5_ == 0)
         {
            _loc2_ = WiredVariable._SafeStr_4685;
         }
         else
         {
            _loc7_ = 0;
         }
         _section3.init(param1.wiredContext.roomVariablesList,_loc2_,_loc8_,_loc5_,_loc7_);
      }
      
      override public function onEditInitialized() : void
      {
         _section1.getSourceTypeSelector().select(_SafeStr_5920);
         _section3.onEditInitialized();
      }
      
      override public function isInputSourceDisabled(param1:int, param2:int) : Boolean
      {
         if(param2 == WiredInputSourcePicker.MERGED_SOURCE && param1 == 1)
         {
            return _section3.isSourcePickingDisabled();
         }
         return false;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:SourceTypeSelectorParam = new SourceTypeSelectorParam(mergedSourceOptions(0),createSourceTypeListener(0));
         _picker = param1.createVariablePicker(variableSelectionFilter1);
         _section1 = param1.createSection(l("variables.variable_selection"),_picker,new SectionParam(_loc4_));
         _SafeStr_7857 = param1.createRadioGroup([new RadioButtonParam(2,">"),new RadioButtonParam(5,"≥"),new RadioButtonParam(1,"="),new RadioButtonParam(3,"≤"),new RadioButtonParam(0,"<"),new RadioButtonParam(4,"≠")],null,6);
         _section2 = param1.createSection(l("comparison_selection"),_SafeStr_7857);
         _section3 = param1.createValueOrVariableSection(1,mergedSourceOptions(1),l("variables.reference_value"),-2147483648,2147483647);
         param3.addElements(_section1,_section2,_section3);
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         if(param1 == 0)
         {
            return "wiredfurni.params.sources.merged.title.variables";
         }
         return "wiredfurni.params.sources.merged.title.variables_reference";
      }
      
      override public function mergedSelections() : Array
      {
         return [[0,0],[1,1]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         if(param1 == 0)
         {
            _SafeStr_5920 = param2;
            _picker.variableTarget = _SafeStr_5920;
         }
         else
         {
            _section3.target = param2;
         }
      }
      
      override public function getMergedType(param1:int) : int
      {
         if(param1 == 0)
         {
            return _SafeStr_5920;
         }
         return _section3.target;
      }
      
      override public function getCustomSourcesForMergedType(param1:int) : Array
      {
         return [VariableExtraSourceTypes.GLOBAL_SOURCE,VariableExtraSourceTypes.CONTEXT_SOURCE];
      }
      
      override public function hasCustomTypePicker(param1:int) : Boolean
      {
         return true;
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
      
      override public function get forceHidePickFurniInstructions() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4119 = "_-N19"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4685 = "_-wn"
 * @identifier _SafeStr_5920 = "_-Rf"
 * @identifier _SafeStr_7857 = "_-O1O"
 */
