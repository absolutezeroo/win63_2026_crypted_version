package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class AnimationTime extends DefaultAddonType
   {
      
      private var _SafeStr_5849:SliderSection;
      
      public function AnimationTime()
      {
         super();
      }
      
      override public function get code() : int
      {
         return AddonCodes.ANIMATION_TIME;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_5849 = param1.createSliderSection("wiredfurni.params.setanimationtime2","",SliderSection.CONVERTER_ECHO,50,2000,50);
         param3.addElements(_SafeStr_5849);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_5849.value = param1.intParams[0];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_5849.value];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_5849 = "_-111"
 */
