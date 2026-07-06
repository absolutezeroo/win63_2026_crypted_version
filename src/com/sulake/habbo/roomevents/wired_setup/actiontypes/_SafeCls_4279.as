package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter.SliderValuePulses;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4279 extends DefaultActionType
   {
      
      private var _SafeStr_7903:SliderSection;
      
      private var _SafeStr_7531:SliderSection;
      
      private var _SafeStr_7816:RadioGroupPreset;
      
      public function _SafeCls_4279()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.ADJUST_CLOCK;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7903 = param1.createSliderSection("wiredfurni.params.clock_seconds","seconds",new SliderValuePulses(),0,119,1,false);
         _SafeStr_7531 = param1.createSliderSection("wiredfurni.params.clock_minutes","minutes",SliderSection.CONVERTER_ECHO,0,99,1,false);
         _SafeStr_7816 = param1.createRadioGroup([new RadioButtonParam(0,l("operator.0")),new RadioButtonParam(1,l("operator.1")),new RadioButtonParam(2,l("operator.2"))]);
         param3.addElements(param1.createSection(l("choose_type"),_SafeStr_7816),_SafeStr_7531,_SafeStr_7903);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         var _loc2_:int = int(param1.intParams[0]);
         var _loc3_:int = int(param1.intParams[1]);
         var _loc4_:int = int(param1.intParams[2]);
         _SafeStr_7903.value = _loc2_ * 2 + _loc4_;
         _SafeStr_7531.value = _loc3_;
         _SafeStr_7816.selected = param1.intParams[3];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc3_:int = _SafeStr_7903.value;
         var _loc1_:int = Math.floor(_loc3_ / 2);
         var _loc2_:int = _loc3_ % 2;
         return [_loc1_,_SafeStr_7531.value,_loc2_,_SafeStr_7816.selected];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4279 = "_-M1a"
 * @identifier _SafeStr_7531 = "_-q1X"
 * @identifier _SafeStr_7816 = "_-g11"
 * @identifier _SafeStr_7903 = "_-O2C"
 */
