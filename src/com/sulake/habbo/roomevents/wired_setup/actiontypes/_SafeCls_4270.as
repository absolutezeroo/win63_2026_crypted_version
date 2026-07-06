package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4270 extends DefaultActionType
   {
      
      private var _SafeStr_7283:RadioGroupPreset;
      
      private var _SafeStr_5849:SliderSection;
      
      public function _SafeCls_4270()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.MOVE_FURNI_TO;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7283.selected,_SafeStr_5849.value];
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7283.selected = param1.intParams[0];
         _SafeStr_5849.value = param1.intParams[1];
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7283 = param1.createRadioGroup([new RadioButtonParam(0,l("movefurni.0")),new RadioButtonParam(2,l("movefurni.2")),new RadioButtonParam(4,l("movefurni.4")),new RadioButtonParam(6,l("movefurni.6"))]);
         _SafeStr_7283.selected = 0;
         var _loc4_:SectionPreset = param1.createSection(l("movefurni"),_SafeStr_7283);
         _SafeStr_5849 = param1.createSliderSection("wiredfurni.params.emptytiles","tiles",SliderSection.CONVERTER_ECHO,1,5,1);
         _SafeStr_5849.value = 1;
         param3.addElements(_loc4_,_SafeStr_5849);
      }
      
      override public function furniSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.furni.title.mv." + param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4270 = "_-li"
 * @identifier _SafeStr_5849 = "_-111"
 * @identifier _SafeStr_7283 = "_-X7"
 */
