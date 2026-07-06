package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter.SliderValuePulses;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter._SafeCls_4331;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class ClockTimeMatches extends DefaultConditionType
   {
      
      private var _SafeStr_7530:SliderSection;
      
      private var _SafeStr_7922:SliderSection;
      
      private var _SafeStr_8037:RadioGroupPreset;
      
      public function ClockTimeMatches()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ConditionCodes.CLOCK_TIME_MATCHES;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7530 = param1.createSliderSection("wiredfurni.params.clock_seconds_elapsed","seconds",new SliderValuePulses(),0,119,1,false);
         _SafeStr_7922 = param1.createSliderSection("wiredfurni.params.clock_minutes_elapsed","minutes",new _SafeCls_4331(),0,99,1,false);
         _SafeStr_8037 = param1.createRadioGroup([new RadioButtonParam(0,l("comparison.0")),new RadioButtonParam(1,l("comparison.1")),new RadioButtonParam(2,l("comparison.2"))]);
         param3.addElements(param1.createSection(l("comparison_selection"),_SafeStr_8037),_SafeStr_7922,_SafeStr_7530);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         var _loc4_:int = int(param1.intParams[2]);
         _SafeStr_7530.value = _loc2_ * 2 + _loc4_;
         _SafeStr_7922.value = _loc3_;
         _SafeStr_8037.selected = param1.intParams[3];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc3_:Number = _SafeStr_7530.value;
         var _loc1_:int = Math.floor(_loc3_ / 2);
         var _loc2_:int = _loc3_ % 2;
         return [_loc1_,_SafeStr_7922.value,_loc2_,_SafeStr_8037.selected];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4331 = "_-12A"
 * @identifier _SafeStr_7530 = "_-yp"
 * @identifier _SafeStr_7922 = "_-3s"
 * @identifier _SafeStr_8037 = "_-K2F"
 */
