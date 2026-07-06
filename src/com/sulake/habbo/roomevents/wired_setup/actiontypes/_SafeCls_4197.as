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
   
   public class _SafeCls_4197 extends DefaultActionType
   {
      
      private var _SafeStr_4778:RadioGroupPreset;
      
      private var _SafeStr_4970:SliderSection;
      
      public function _SafeCls_4197()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.OVERRIDE_HEIGHT;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_4778 = param1.createRadioGroup([new RadioButtonParam(0,"${wiredfurni.params.override_height.type.0}"),new RadioButtonParam(1,"${wiredfurni.params.override_height.type.1}")],onChangeType);
         var _loc4_:SectionPreset = param1.createSection("${wiredfurni.params.override_height.type}",_SafeStr_4778);
         _SafeStr_4970 = param1.createSliderSection("wiredfurni.params.override_height.height","",SliderSection.CONVERTER_ECHO,0,8000,1);
         param3.addElements(_loc4_,_SafeStr_4970);
      }
      
      private function onChangeType(param1:int) : void
      {
         _SafeStr_4970.disabled = param1 == 1;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_4970.value = param1.getInt(0);
         _SafeStr_4778.selected = param1.getBoolean(1) ? 1 : 0;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_4970.value,_SafeStr_4778.selected];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4197 = "_-Y1I"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4970 = "_-12n"
 */
