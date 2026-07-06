package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_3851._SafeCls_4496;
   import _SafePkg_3851._SafeCls_4123;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.VariableExtraSourceTypes;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ChooseVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.UsageInfoSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.ValueOrVariableSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4065 extends DefaultActionType
   {
      
      private static const TARGET_LOCATION_SOURCE:int = 0;
      
      private static const TARGET_LOCATION_CUSTOM:int = 1;
      
      private static const TARGET_ALTITUDE_ON_TOP:int = 0;
      
      private static const TARGET_ALTITUDE_SOURCE:int = 1;
      
      private static const TARGET_ALTITUDE_CUSTOM:int = 2;
      
      private static const OFFSET_MIN:int = -64;
      
      private static const _SafeStr_10747:int = 64;
      
      private var _SafeStr_6699:RadioGroupPreset;
      
      private var _SafeStr_6861:RadioGroupPreset;
      
      private var _offsetCheckboxes:CheckboxGroupPreset;
      
      private var _SafeStr_7606:NumberInputPreset;
      
      private var _SafeStr_7548:NumberInputPreset;
      
      private var _SafeStr_7765:NumberInputPreset;
      
      private var _SafeStr_5735:CheckboxGroupPreset;
      
      private var _SafeStr_8756:SectionPreset;
      
      private var _SafeStr_6562:ChooseVariableSection;
      
      private var _SafeStr_4937:ValueOrVariableSection;
      
      private var _SafeStr_7500:Boolean;
      
      public function _SafeCls_4065()
      {
         super();
      }
      
      private static function filterSpawnVariable(param1:WiredVariable) : Boolean
      {
         return param1.variableTarget == _SafeCls_4496.FURNI && param1.canCreateAndDelete && param1.variableType == _SafeCls_4123._SafeStr_9747;
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.PLACE_FURNI;
      }
      
      override public function get hasStateSnapshot() : Boolean
      {
         return true;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:UsageInfoSection = param1.createUsageInfoSection("${wiredfurni.params.place_furni.usage_info}");
         var _loc5_:TextParam = new TextParam(1);
         _loc5_.textColor = param2.softTextColor;
         _SafeStr_6699 = param1.createRadioGroup([new RadioButtonParam(0,"${wiredfurni.params.place_furni.target_location.0}",null,param1.createText("${wiredfurni.params.place_furni.target_location.0.info}",_loc5_)),new RadioButtonParam(1,"${wiredfurni.params.place_furni.target_location.1}")],onTargetLocationChange);
         _SafeStr_6699.selected = 0;
         var _loc7_:SectionPreset = param1.createSection("${wiredfurni.params.place_furni.target_location}",_SafeStr_6699,SectionParam._SafeStr_5794);
         _SafeStr_6861 = param1.createRadioGroup([new RadioButtonParam(0,"${wiredfurni.params.place_furni.target_altitude.0}"),new RadioButtonParam(1,"${wiredfurni.params.place_furni.target_altitude.1}"),new RadioButtonParam(2,"${wiredfurni.params.place_furni.target_altitude.2}")],onTargetAltitudeChange);
         _SafeStr_6861.selected = 0;
         var _loc8_:SectionPreset = param1.createSection("${wiredfurni.params.place_furni.target_altitude}",_SafeStr_6861,SectionParam._SafeStr_5794);
         _SafeStr_7606 = param1.createNumberInput(new NumberInputParam(0,-64,64));
         _SafeStr_7548 = param1.createNumberInput(new NumberInputParam(0,-64,64));
         _SafeStr_7765 = param1.createNumberInput(new NumberInputParam(0,-8000,8000));
         var _loc6_:Array = [new CheckboxOptionParam("${wiredfurni.params.place_furni.offsets.x}",0,_SafeStr_7606),new CheckboxOptionParam("${wiredfurni.params.place_furni.offsets.y}",1,_SafeStr_7548),new CheckboxOptionParam("${wiredfurni.params.place_furni.offsets.altitude}",2,_SafeStr_7765)];
         _offsetCheckboxes = param1.createCheckboxGroup(_loc6_);
         var _loc10_:SectionPreset = param1.createSection("${wiredfurni.params.place_furni.offsets}",_offsetCheckboxes,SectionParam.COLLAPSED);
         _SafeStr_6562 = param1.createChooseVariableSection(-1,null,filterSpawnVariable,onSpawnVariableSelected);
         _SafeStr_4937 = param1.createValueOrVariableSection(1,mergedSourceOptions(1),"${wiredfurni.params.place_furni.spawn_with_value}",-2147483648,2147483647);
         var _loc9_:SimpleListViewPreset = param1.createSimpleListView(true,[_SafeStr_6562,_SafeStr_4937]);
         _SafeStr_5735 = param1.createCheckboxGroup([new CheckboxOptionParam("${wiredfurni.params.place_furni.spawn_with_variable}",0,null,_loc9_)],onSpawnWithVariableChanged);
         _SafeStr_8756 = param1.createSection("${wiredfurni.params.place_furni.spawn_with_variable}",_SafeStr_5735,SectionParam.COLLAPSED);
         param3.addElements(_loc4_,_loc7_,_loc8_,_loc10_,_SafeStr_8756);
         updateCustomReferenceSourceState();
         updateSpawnValueState();
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7500 = param1.getBoolean(0);
         _SafeStr_6699.selected = param1.getInt(1);
         _SafeStr_6861.selected = param1.getInt(2);
         updateOffsetField(_SafeStr_7606,_offsetCheckboxes,0,param1.getInt(3));
         updateOffsetField(_SafeStr_7548,_offsetCheckboxes,1,param1.getInt(4));
         updateOffsetField(_SafeStr_7765,_offsetCheckboxes,2,param1.getInt(5));
         var _loc6_:int = param1.getInt(7);
         var _loc3_:int = param1.getInt(8);
         var _loc4_:int = param1.getInt(9);
         var _loc2_:String = param1.variableIds.length > 0 ? param1.variableIds[0] : WiredVariable._SafeStr_4685;
         var _loc5_:String = param1.variableIds.length > 1 ? param1.variableIds[1] : WiredVariable._SafeStr_4685;
         _SafeStr_6562.init(param1.wiredContext.roomVariablesList,_loc2_,_SafeCls_4496.FURNI);
         _SafeStr_4937.init(param1.wiredContext.roomVariablesList,_loc5_,_loc4_,_loc6_,_loc3_);
         _SafeStr_5735._SafeStr_4547(0).selected = param1.getBoolean(6);
         updateCustomReferenceSourceState();
         updateSpawnValueState();
         _SafeStr_8756.updateDisabledState();
      }
      
      override public function onEditInitialized() : void
      {
         _SafeStr_6562.onEditInitialized();
         _SafeStr_4937.onEditInitialized();
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc3_:Boolean = _SafeStr_5735._SafeStr_4547(0).selected && !_SafeStr_4937.disabled;
         var _loc2_:int = int(_loc3_ ? _SafeStr_4937.option : 0);
         var _loc1_:int = int(_loc3_ ? _SafeStr_4937.numberValue : 0);
         return [_SafeStr_7500 ? 1 : 0,_SafeStr_6699.selected,_SafeStr_6861.selected,readOffsetValue(0,_SafeStr_7606),readOffsetValue(1,_SafeStr_7548),readOffsetValue(2,_SafeStr_7765),_SafeStr_5735._SafeStr_4547(0).selected ? 1 : 0,_loc2_,_loc1_,_SafeStr_4937.target];
      }
      
      override public function readVariableIdsFromForm() : Array
      {
         var _loc1_:String = _SafeStr_5735._SafeStr_4547(0).selected ? _SafeStr_6562.finalizeSelection : WiredVariable._SafeStr_4685;
         var _loc3_:Boolean = _SafeStr_5735._SafeStr_4547(0).selected && !_SafeStr_4937.disabled;
         var _loc2_:String = _loc3_ && _SafeStr_4937.option == 1 ? _SafeStr_4937.finalizeSelection : WiredVariable._SafeStr_4685;
         return [_loc1_,_loc2_];
      }
      
      override public function mergedSelections() : Array
      {
         return [[1,0],[2,1]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         if(param1 == 0)
         {
            _SafeStr_7500 = param2 == WiredInputSourcePicker.USER_SOURCE;
         }
         else if(param1 == 1)
         {
            _SafeStr_4937.target = param2;
         }
      }
      
      override public function getMergedType(param1:int) : int
      {
         if(param1 == 0)
         {
            return _SafeStr_7500 ? WiredInputSourcePicker.USER_SOURCE : WiredInputSourcePicker._SafeStr_4603;
         }
         return _SafeStr_4937.target;
      }
      
      override public function isInputSourceDisabled(param1:int, param2:int) : Boolean
      {
         if(param2 != WiredInputSourcePicker.MERGED_SOURCE)
         {
            return false;
         }
         if(param1 == 0)
         {
            return !requiresCustomReferenceSource();
         }
         return _SafeStr_4937.isSourcePickingDisabled() || !_SafeStr_5735._SafeStr_4547(0).selected || _SafeStr_4937.disabled;
      }
      
      override public function hasCustomTypePicker(param1:int) : Boolean
      {
         return param1 == 1;
      }
      
      override public function getCustomSourcesForMergedType(param1:int) : Array
      {
         if(param1 == 1)
         {
            return [VariableExtraSourceTypes.GLOBAL_SOURCE,VariableExtraSourceTypes.CONTEXT_SOURCE];
         }
         return [];
      }
      
      private function onTargetLocationChange(param1:int) : void
      {
         updateCustomReferenceSourceState();
      }
      
      private function onTargetAltitudeChange(param1:int) : void
      {
         updateCustomReferenceSourceState();
      }
      
      private function onSpawnWithVariableChanged(param1:int, param2:Boolean) : void
      {
         if(param1 != 0)
         {
            return;
         }
         updateSpawnValueState();
      }
      
      private function onSpawnVariableSelected(param1:WiredVariable) : void
      {
         updateSpawnValueState();
      }
      
      private function updateCustomReferenceSourceState() : void
      {
         roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker.MERGED_SOURCE,0);
      }
      
      private function updateSpawnValueState() : void
      {
         var _loc2_:WiredVariable = _SafeStr_6562.selected;
         var _loc3_:Boolean = _loc2_ != null && _loc2_.hasValue;
         var _loc1_:Boolean = _SafeStr_5735._SafeStr_4547(0).selected;
         _SafeStr_4937.disabled = !_loc1_ || !_loc3_;
         roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker.MERGED_SOURCE,1);
      }
      
      private function requiresCustomReferenceSource() : Boolean
      {
         return _SafeStr_6699.selected == 1 || _SafeStr_6861.selected == 2;
      }
      
      private function readOffsetValue(param1:int, param2:NumberInputPreset) : int
      {
         return _offsetCheckboxes._SafeStr_4547(param1).selected ? param2.value : 0;
      }
      
      private function updateOffsetField(param1:NumberInputPreset, param2:CheckboxGroupPreset, param3:int, param4:int) : void
      {
         param1.value = param4;
         param2._SafeStr_4547(param3).selected = param4 != 0;
      }
      
      override public function get widthModifier() : Number
      {
         return 1.2;
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.furni.title.place_furni";
      }
      
      override public function mergedSelectionTitle(param1:int) : String
      {
         if(param1 == 0)
         {
            return "wiredfurni.params.sources.merged.title.custom_target";
         }
         return "wiredfurni.params.sources.merged.title.variables_reference";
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
 * @identifier _SafeCls_4065 = "_-at"
 * @identifier _SafeCls_4123 = "_-h1g"
 * @identifier _SafeCls_4496 = "_-51U"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_4685 = "_-wn"
 * @identifier _SafeStr_4937 = "_-qD"
 * @identifier _SafeStr_5735 = "_-y1"
 * @identifier _SafeStr_5794 = "_-FB"
 * @identifier _SafeStr_6562 = "_-D1v"
 * @identifier _SafeStr_6699 = "_-v15"
 * @identifier _SafeStr_6861 = "_-oo"
 * @identifier _SafeStr_7500 = "_-x1o"
 * @identifier _SafeStr_7548 = "_-7o"
 * @identifier _SafeStr_7606 = "_-g1k"
 * @identifier _SafeStr_7765 = "_-o8"
 * @identifier _SafeStr_8756 = "_-I2d"
 * @identifier _SafeStr_9747 = "_-U1k"
 * @identifier _SafeStr_10747 = "_-X2x"
 */
