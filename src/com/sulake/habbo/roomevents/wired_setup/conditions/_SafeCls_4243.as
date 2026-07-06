package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter._SafeCls_4331;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4243 extends DefaultConditionType
   {
      
      private var _SafeStr_7895:SliderSection;
      
      private var _SafeStr_8037:RadioGroupPreset;
      
      private var _SafeStr_6999:Boolean;
      
      public function _SafeCls_4243()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ConditionCodes.INPUT_SOURCE_QUANTITY;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_8037 = param1.createRadioGroup([new RadioButtonParam(0,l("comparison.0")),new RadioButtonParam(1,l("comparison.1")),new RadioButtonParam(2,l("comparison.2"))]);
         var _loc4_:SectionPreset = param1.createSection(l("comparison_selection"),_SafeStr_8037);
         _SafeStr_7895 = param1.createSliderSection("wiredfurni.params.setamount2","",new _SafeCls_4331(),0,100,1);
         param3.addElements(_loc4_,_SafeStr_7895);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_6999 = param1.getBoolean(0);
         _SafeStr_7895.value = param1.intParams[1];
         _SafeStr_8037.selected = param1.intParams[2];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_6999 ? 1 : 0,_SafeStr_7895.value,_SafeStr_8037.selected];
      }
      
      override public function mergedSelections() : Array
      {
         return [[0,0]];
      }
      
      override public function setMergedType(param1:int, param2:int) : void
      {
         _SafeStr_6999 = param2 == WiredInputSourcePicker.USER_SOURCE;
      }
      
      override public function getMergedType(param1:int) : int
      {
         return _SafeStr_6999 ? WiredInputSourcePicker.USER_SOURCE : WiredInputSourcePicker._SafeStr_4603;
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4243 = "_-y1M"
 * @identifier _SafeCls_4331 = "_-12A"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_6999 = "_-81q"
 * @identifier _SafeStr_7895 = "_-A2k"
 * @identifier _SafeStr_8037 = "_-K2F"
 */
