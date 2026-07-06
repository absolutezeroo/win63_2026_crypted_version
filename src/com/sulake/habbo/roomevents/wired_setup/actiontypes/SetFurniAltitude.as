package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter.SliderValueHundredth;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class SetFurniAltitude extends DefaultActionType
   {
      
      private var _SafeStr_7352:SliderSection;
      
      private var _SafeStr_7816:RadioGroupPreset;
      
      public function SetFurniAltitude()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.SET_FURNI_ALTITUDE;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7352 = param1.createSliderSection("wiredfurni.params.setaltitude","altitude",new SliderValueHundredth(),0,8000,1);
         _SafeStr_7352.value = 0;
         _SafeStr_7816 = param1.createRadioGroup([new RadioButtonParam(0,l("operator.0")),new RadioButtonParam(1,l("operator.1")),new RadioButtonParam(2,l("operator.2"))]);
         param3.addElements(param1.createSection(l("choose_type"),_SafeStr_7816),_SafeStr_7352);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7352.value = param1.intParams[0];
         _SafeStr_7816.selected = param1.intParams[1];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7352.value,_SafeStr_7816.selected];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_7352 = "_-6T"
 * @identifier _SafeStr_7816 = "_-g11"
 */
