package com.sulake.habbo.roomevents.wired_setup.actiontypes.chests
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.actiontypes.*;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.UsageInfoSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4290 extends DefaultActionType
   {
      
      private var _SafeStr_6976:RadioGroupPreset;
      
      public function _SafeCls_4290()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.CANCEL_TRANSACTION;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_6976.selected];
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_6976.selected = param1.intParams[0];
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         var _loc4_:UsageInfoSection = param1.createUsageInfoSection("${wiredfurni.params.cancel_transaction.usage_info}");
         _SafeStr_6976 = param1.createRadioGroup([new RadioButtonParam(0,"${wiredfurni.params.cancel_transaction.match_criteria.0}"),new RadioButtonParam(1,"${wiredfurni.params.cancel_transaction.match_criteria.1}")],onChangeCancelMode);
         var _loc5_:SectionPreset = param1.createSection("${wiredfurni.params.cancel_transaction.match_criteria}",_SafeStr_6976);
         param3.addElements(_loc4_,_loc5_);
      }
      
      private function onChangeCancelMode(param1:int) : void
      {
         roomEvents.wiredCtrl.updateSourceContainer(WiredInputSourcePicker._SafeStr_4603,0);
      }
      
      override public function isInputSourceDisabled(param1:int, param2:int) : Boolean
      {
         if(param2 == WiredInputSourcePicker._SafeStr_4603 && param1 == 0)
         {
            return _SafeStr_6976.selected == 1;
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4290 = "_-41H"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_6976 = "_-y0"
 */
