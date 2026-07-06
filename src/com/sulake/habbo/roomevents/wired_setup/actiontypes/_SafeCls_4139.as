package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import _SafePkg_3851.WiredVariable;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SourceTypeSelectorParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.VariablePickerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ValueOrVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4139 extends DefaultActionType
   {
      
      private var _picker:VariablePickerPreset;
      
      private var _SafeStr_6442:DropdownPreset;
      
      private var _section1:SectionPreset;
      
      private var _section2:SectionPreset;
      
      private var _section3:ValueOrVariableSection;
      
      private var _SafeStr_5920:int = 0;
      
      public function _SafeCls_4139()
      {
         super();
      }
      
      private static function operatorOptions(param1:_SafeCls_85) : Vector.<ExpandableDropdownOption>
      {
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:Vector.<ExpandableDropdownOption> = new Vector.<ExpandableDropdownOption>();
         _loc4_ = 0;
         while(_loc4_ < 7)
         {
            _loc3_.push(new ExpandableDropdownOption(_loc4_,param1.getLocalization("wiredfurni.params.variables.operation." + _loc4_),false));
            _loc4_++;
         }
         _loc3_.push(new ExpandableDropdownOption(40,param1.getLocalization("wiredfurni.params.variables.operation.40"),true));
         _loc3_.push(new ExpandableDropdownOption(41,param1.getLocalization("wiredfurni.params.variables.operation.41"),true));
         _loc3_.push(new ExpandableDropdownOption(50,param1.getLocalization("wiredfurni.params.variables.operation.50"),true));
         _loc3_.push(new ExpandableDropdownOption(60,param1.getLocalization("wiredfurni.params.variables.operation.60"),true));
         _loc2_ = 100;
         while(_loc2_ < 106)
         {
            _loc3_.push(new ExpandableDropdownOption(_loc2_,param1.getLocalization("wiredfurni.params.variables.operation." + _loc2_),true));
            _loc2_++;
         }
         _loc2_ = 110;
         while(_loc2_ < 119)
         {
            _loc3_.push(new ExpandableDropdownOption(_loc2_,param1.getLocalization("wiredfurni.params.variables.operation." + _loc2_),true));
            _loc2_++;
         }
         return _loc3_;
      }
      
      private static function variableSelectionFilter1(param1:WiredVariable) : Boolean
      {
         return param1.canWriteValue;
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.CHANGE_VARIABLE;
      }
      
      public function requiresOperand() : Boolean
      {
         return _SafeStr_6442.selectedId != 103 && _SafeStr_6442.selectedId != 60 && _SafeStr_6442.selectedId != 110;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = [];
         _loc1_.push(_SafeStr_5920);
         _loc1_.push(_SafeStr_6442.selectedId);
         _loc1_.push(requiresOperand() ? _section3.option : 0);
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
         var _loc3_:Array = param1.intParams;
         var _loc5_:String = param1.variableIds[0];
         var _loc2_:String = param1.variableIds[1];
         _SafeStr_5920 = _loc3_[0];
         var _loc6_:int = int(_loc3_[1]);
         var _loc4_:int = int(_loc3_[2]);
         var _loc7_:int = int(_loc3_[4]);
         var _loc8_:int = int(_loc3_[5]);
         _picker.init(param1.wiredContext.roomVariablesList,_loc5_,_SafeStr_5920);
         if(_loc4_ == 0)
         {
            _loc2_ = WiredVariable._SafeStr_4685;
         }
         else
         {
            _loc7_ = 0;
         }
         _section3.init(param1.wiredContext.roomVariablesList,_loc2_,_loc8_,_loc4_,_loc7_);
         _SafeStr_6442.selectedId = _loc6_;
      }
      
      override public function onEditInitialized() : void
      {
         _section1.getSourceTypeSelector().select(_SafeStr_5920);
         _section3.onEditInitialized();
      }
      
      public function onChangeOperator(param1:ExpandableDropdownOption) : void
      {
         var _loc2_:Boolean = !requiresOperand();
         _section3.disabled = _loc2_;
         roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker.MERGED_SOURCE,1);
      }
      
      override public function isInputSourceDisabled(param1:int, param2:int) : Boolean
      {
         if(param2 == WiredInputSourcePicker.MERGED_SOURCE && param1 == 1)
         {
            return _section3.isSourcePickingDisabled() || !requiresOperand();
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
         _SafeStr_6442 = param1.createDropdown(new DropdownParam(l("variables.operation.tooltip"),operatorOptions(roomEvents.localization),onChangeOperator,l("variables.operation.advanced")));
         _section2 = param1.createSection(l("variables.operation"),_SafeStr_6442);
         _section3 = param1.createValueOrVariableSection(1,mergedSourceOptions(1),l("variables.reference_value"),-2147483648,2147483647);
         param3.addElements(_section1,_section2,_section3);
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         if(param1 == 0)
         {
            return "wiredfurni.params.sources.merged.title.variables_destination";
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
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4139 = "_-jr"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4685 = "_-wn"
 * @identifier _SafeStr_5920 = "_-Rf"
 * @identifier _SafeStr_6442 = "_-J1O"
 */
