package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_2576._SafeCls_2575;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.inputsources._SafeCls_2977;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SourceTypeSelectorParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SourceTypeSelectorPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.VariablePickerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class ValueOrVariableSection extends AbstractSectionPreset implements _SafeCls_2977
   {
      
      private var _SafeStr_6249:RadioGroupPreset;
      
      private var _SafeStr_5808:NumberInputPreset;
      
      private var _picker:VariablePickerPreset;
      
      private var _SafeStr_7151:SourceTypeSelectorPreset;
      
      private var _SafeStr_8440:int;
      
      private var _SafeStr_5920:int;
      
      public function ValueOrVariableSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:int, param5:Array, param6:String, param7:int, param8:int)
      {
         super(param1,param2,param3);
         _SafeStr_8440 = param4;
         _SafeStr_5808 = param2.createNumberInput(new NumberInputParam(0,param7,param8,45,0,false,true));
         _SafeStr_7151 = param2.createSourceTypeSelector(new SourceTypeSelectorParam(param5,this));
         _picker = param2.createVariablePicker(variableSelectionFilter);
         _SafeStr_6249 = param2.createRadioGroup([new RadioButtonParam(0,l("variables.reference_value.set_value"),_SafeStr_5808),new RadioButtonParam(1,l("variables.reference_value.from_variable"),_SafeStr_7151.alignRight(),_picker)],onChangeRadioOption);
         initializeSection(param6,_SafeStr_6249);
      }
      
      private static function variableSelectionFilter(param1:WiredVariable) : Boolean
      {
         return param1.hasValue;
      }
      
      public function init(param1:_SafeCls_2575, param2:String, param3:int, param4:int, param5:int) : void
      {
         _picker.init(param1,param2,param3);
         _SafeStr_5920 = param3;
         _SafeStr_6249.selected = param4;
         _SafeStr_5808.value = param5;
      }
      
      public function onEditInitialized() : void
      {
         _SafeStr_7151.select(_SafeStr_5920);
      }
      
      public function set target(param1:int) : void
      {
         _SafeStr_5920 = param1;
         _picker.variableTarget = _SafeStr_5920;
      }
      
      public function get target() : int
      {
         return _SafeStr_5920;
      }
      
      public function get option() : int
      {
         return _SafeStr_6249.selected;
      }
      
      public function get numberValue() : int
      {
         return _SafeStr_5808.value;
      }
      
      public function get finalizeSelection() : String
      {
         return _picker.finalizeSelection;
      }
      
      private function onChangeRadioOption(param1:int) : void
      {
         _roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker.MERGED_SOURCE,_SafeStr_8440);
      }
      
      public function isSourcePickingDisabled() : Boolean
      {
         return _SafeStr_6249.selected == 0;
      }
      
      public function set sourceType(param1:int) : void
      {
         _roomEvents.wiredCtrl.setMergedSourceType(_SafeStr_8440,param1);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_6249 = null;
         _SafeStr_5808 = null;
         _picker = null;
         _SafeStr_7151 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2575 = "_-WJ"
 * @identifier _SafeCls_2977 = "_-11A"
 * @identifier _SafePkg_2576 = "_-bW"
 * @identifier _SafePkg_3851 = "_-Z2f"
 * @identifier _SafeStr_5808 = "_-p1G"
 * @identifier _SafeStr_5920 = "_-Rf"
 * @identifier _SafeStr_6249 = "_-y14"
 * @identifier _SafeStr_7151 = "_-82b"
 * @identifier _SafeStr_8440 = "_-J29"
 */
