package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SourceTypeSelectorParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SpacingPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.VariablePickerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedNumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4192 extends DefaultConditionType
   {
      
      private var _section1:SectionPreset;
      
      private var _picker:VariablePickerPreset;
      
      private var _SafeStr_7844:RadioGroupPreset;
      
      private var _SafeStr_6055:RadioGroupPreset;
      
      private var _SafeStr_7947:NamedNumberInputPreset;
      
      private var _timeUnit:DropdownPreset;
      
      private var _SafeStr_5920:int = 0;
      
      public function _SafeCls_4192()
      {
         super();
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.canReadCreationTime || param1.canReadLastUpdateTime;
      }
      
      override public function get code() : int
      {
         return ConditionCodes.VARIABLE_AGE;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_5920);
         _loc1_.push(_SafeStr_7844.selected);
         _loc1_.push(_SafeStr_6055.selected);
         Util.pushIntAsLong(_loc1_,_SafeStr_7947.value);
         _loc1_.push(_timeUnit.selectedId);
         return _loc1_;
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         return [_picker.finalizeSelection];
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc3_:Array = param1.intParams;
         var _loc5_:String = param1.variableIds[0];
         _SafeStr_5920 = _loc3_[0];
         _picker.init(param1.wiredContext.roomVariablesList,_loc5_,_SafeStr_5920);
         var _loc2_:int = int(_loc3_[1]);
         var _loc6_:int = int(_loc3_[2]);
         var _loc7_:int = int(_loc3_[4]);
         var _loc4_:int = int(_loc3_[5]);
         _SafeStr_7844.selected = _loc2_;
         _SafeStr_6055.selected = _loc6_;
         _SafeStr_7947.value = _loc7_;
         _timeUnit.selectedId = _loc4_;
         updateAgeOptions(_picker.selected);
      }
      
      override public function onEditInitialized() : void
      {
         _section1.getSourceTypeSelector().select(_SafeStr_5920);
      }
      
      private function updateAgeOptions(param1:WiredVariable) : void
      {
         _SafeStr_6055.setOptionDisabled(0,false);
         _SafeStr_6055.setOptionDisabled(1,false);
         if(param1 == null)
         {
            return;
         }
         if(!param1.canReadCreationTime)
         {
            _SafeStr_6055.setOptionDisabled(0,true);
         }
         else if(!param1.canReadLastUpdateTime)
         {
            _SafeStr_6055.setOptionDisabled(1,true);
         }
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc6_:SourceTypeSelectorParam = new SourceTypeSelectorParam(mergedSourceOptions(0),createSourceTypeListener(0));
         _picker = param1.createVariablePicker(variableSelectionFilter,updateAgeOptions);
         var _loc4_:SectionParam = new SectionParam(_loc6_);
         _section1 = param1.createSection(l("variables.variable_selection"),_picker,_loc4_);
         _SafeStr_6055 = param1.createRadioGroup([new RadioButtonParam(0,l("variables.compare_value.0")),new RadioButtonParam(1,l("variables.compare_value.1"))]);
         var _loc8_:SectionPreset = param1.createSection(l("variables.compare_value"),_SafeStr_6055);
         _SafeStr_7844 = param1.createRadioGroup([new RadioButtonParam(0,l("comparison.0")),new RadioButtonParam(2,l("comparison.2"))]);
         var _loc9_:SectionPreset = param1.createSection(l("comparison_selection"),_SafeStr_7844);
         _SafeStr_7947 = param1.createNamedNumberInput(new NumberInputParam(0,-2147483648,2147483647),l("variables.duration"));
         _timeUnit = param1.createDropdown(new DropdownParam("",Vector.<ExpandableDropdownOption>([new ExpandableDropdownOption(0,l("variables.duration.0")),new ExpandableDropdownOption(1,l("variables.duration.1")),new ExpandableDropdownOption(2,l("variables.duration.2")),new ExpandableDropdownOption(3,l("variables.duration.3")),new ExpandableDropdownOption(4,l("variables.duration.4")),new ExpandableDropdownOption(5,l("variables.duration.5")),new ExpandableDropdownOption(6,l("variables.duration.6")),new ExpandableDropdownOption(7,l("variables.duration.7"))])));
         var _loc5_:SpacingPreset = param1.createSpacing(false,5);
         var _loc7_:SimpleListViewPreset = param1.createSimpleListView(false,[_SafeStr_7947,_loc5_,_timeUnit],true);
         var _loc10_:SectionPreset = param1.createSection(l("variables.time_selection"),_loc7_);
         param3.addElements(_section1,_loc8_,_loc9_,_loc10_);
      }
      
      override public function hasCustomTypePicker(param1:int) : Boolean
      {
         return true;
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.merged.title.variables";
      }
      
      override public function mergedSelections() : Array
      {
         return [[0,0]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         _SafeStr_5920 = param2;
         _picker.variableTarget = _SafeStr_5920;
      }
      
      override public function getMergedType(param1:int) : int
      {
         return _SafeStr_5920;
      }
      
      override public function getCustomSourcesForMergedType(param1:int) : Array
      {
         return [VariableExtraSourceTypes.GLOBAL_SOURCE,VariableExtraSourceTypes.CONTEXT_SOURCE];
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
 * @identifier _SafeCls_4192 = "_-CX"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_5920 = "_-Rf"
 * @identifier _SafeStr_6055 = "_-x1k"
 * @identifier _SafeStr_7844 = "_-01a"
 * @identifier _SafeStr_7947 = "_-xh"
 */
