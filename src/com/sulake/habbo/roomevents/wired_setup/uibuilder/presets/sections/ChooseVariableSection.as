package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import _SafePkg_3851.WiredVariable;
   import _SafePkg_2576._SafeCls_2575;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.inputsources._SafeCls_2977;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SourceTypeSelectorParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SourceTypeSelectorPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.VariablePickerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class ChooseVariableSection extends AbstractSectionPreset implements _SafeCls_2977
   {
      
      private var _picker:VariablePickerPreset;
      
      private var _SafeStr_8440:int;
      
      private var _SafeStr_5920:int;
      
      public function ChooseVariableSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:int, param5:Array, param6:Function, param7:Function, param8:String = null)
      {
         super(param1,param2,param3);
         _SafeStr_8440 = param4;
         var _loc9_:SectionParam = null;
         if(param5 != null)
         {
            _loc9_ = new SectionParam(new SourceTypeSelectorParam(param5,this));
         }
         _picker = param2.createVariablePicker(param6,param7);
         initializeSection(param8 == null ? l("variables.variable_selection") : param8,_picker,_loc9_);
      }
      
      public function init(param1:_SafeCls_2575, param2:String, param3:int) : void
      {
         _picker.init(param1,param2,param3);
         _SafeStr_5920 = param3;
      }
      
      public function onEditInitialized() : void
      {
         var _loc1_:SourceTypeSelectorPreset = _SafeStr_5418.getSourceTypeSelector();
         if(_loc1_ != null)
         {
            _loc1_.select(_SafeStr_5920);
         }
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
      
      public function get finalizeSelection() : String
      {
         return _picker.finalizeSelection;
      }
      
      public function get selected() : WiredVariable
      {
         return _picker.selected;
      }
      
      public function set sourceType(param1:int) : void
      {
         if(_SafeStr_8440 != -1)
         {
            _roomEvents.wiredCtrl.setMergedSourceType(_SafeStr_8440,param1);
         }
         else
         {
            target = param1;
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _picker = null;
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
 * @identifier _SafeStr_5418 = "_-2H"
 * @identifier _SafeStr_5920 = "_-Rf"
 * @identifier _SafeStr_8440 = "_-J29"
 */
