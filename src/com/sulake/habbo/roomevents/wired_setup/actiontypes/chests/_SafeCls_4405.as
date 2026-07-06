package com.sulake.habbo.roomevents.wired_setup.actiontypes.chests
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.ActionTypeCodes;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.SectionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4405 extends _SafeCls_4281
   {
      
      private var _SafeStr_8301:SectionPreset;
      
      private var _iterationModeRadioGroup:RadioGroupPreset;
      
      public function _SafeCls_4405()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.GIVE_FURNI_FROM_CHEST;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:Array = super.readIntParamsFromForm();
         _loc1_.push(_iterationModeRadioGroup.selected);
         return _loc1_;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         super.onEditStart(param1);
         var _loc2_:int = int(param1.intParams[5]);
         _iterationModeRadioGroup.selected = _loc2_;
         _SafeStr_8301.disabled = rewardingMode == 1;
      }
      
      override protected function onModeChange(param1:int) : void
      {
         super.onModeChange(param1);
         _SafeStr_8301.disabled = param1 == 1;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:Array = [new RadioButtonParam(0,l("chest_iteration_type.0")),new RadioButtonParam(1,l("chest_iteration_type.1")),new RadioButtonParam(2,l("chest_iteration_type.2"))];
         _iterationModeRadioGroup = param1.createRadioGroup(_loc4_);
         _SafeStr_8301 = param1.createSection(l("chest_iteration_type"),_iterationModeRadioGroup,SectionParam.COLLAPSED);
         super.buildInputs(param1,param2,param3);
      }
      
      override protected function finalizeBuilding(param1:WiredUIBuilder) : void
      {
         super.finalizeBuilding(param1);
         param1.addElements(_SafeStr_8301);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4281 = "_-iJ"
 * @identifier _SafeCls_4405 = "_-M1D"
 * @identifier _SafeStr_8301 = "_-ag"
 */
