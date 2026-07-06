package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter._SafeCls_4331;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class LevelMatches extends DefaultConditionType
   {
      
      private var _SafeStr_7109:SliderSection;
      
      private var _SafeStr_8037:RadioGroupPreset;
      
      public function LevelMatches()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ConditionCodes.USER_LEVEL;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7109 = param1.createSliderSection("wiredfurni.params.level_selection","level",new _SafeCls_4331(),1,30,1);
         _SafeStr_7109.value = 1;
         _SafeStr_8037 = param1.createRadioGroup([new RadioButtonParam(0,l("comparison.0")),new RadioButtonParam(1,l("comparison.1")),new RadioButtonParam(2,l("comparison.2"))]);
         param3.addElements(_SafeStr_7109,param1.createSection(l("comparison_selection"),_SafeStr_8037));
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7109.value = param1.intParams[0];
         _SafeStr_8037.selected = param1.intParams[1];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7109.value,_SafeStr_8037.selected];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4331 = "_-12A"
 * @identifier _SafeStr_7109 = "_-D2k"
 * @identifier _SafeStr_8037 = "_-K2F"
 */
