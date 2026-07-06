package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4351 extends DefaultTriggerConf
   {
      
      private var _SafeStr_7152:RadioGroupPreset;
      
      public function _SafeCls_4351()
      {
         super();
      }
      
      override public function get code() : int
      {
         return TriggerConfCodes.STATE_CHANGE;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7152.selected];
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
         _SafeStr_7152 = param1.createRadioGroup([new RadioButtonParam(1,l("state_trigger.1")),new RadioButtonParam(0,l("state_trigger.0"))]);
         var _loc4_:SectionPreset = param1.createSection(l("select_options"),_SafeStr_7152);
         param3.addElements(_loc4_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7152.selected = param1.intParams[0];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4351 = "_-s"
 * @identifier _SafeStr_7152 = "_-Bi"
 */
