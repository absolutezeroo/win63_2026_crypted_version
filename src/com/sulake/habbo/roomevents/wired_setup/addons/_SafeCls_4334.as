package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4334 extends DefaultAddonType
   {
      
      private var _SafeStr_7654:SliderSection;
      
      private var _SafeStr_7516:SliderSection;
      
      public function _SafeCls_4334()
      {
         super();
      }
      
      override public function get code() : int
      {
         return AddonCodes._SafeStr_10414;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7516.value,_SafeStr_7654.value];
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7516.value = param1.intParams[0];
         _SafeStr_7654.value = param1.intParams[1];
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7516 = param1.createSliderSection("wiredfurni.params.skipactions","skips",SliderSection.CONVERTER_ECHO,0,100,1,false);
         _SafeStr_7654 = param1.createSliderSection("wiredfurni.params.pickamount","picks",SliderSection.CONVERTER_ECHO,1,100,1,false);
         param3.addElements(_SafeStr_7654,_SafeStr_7516);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4334 = "_-61c"
 * @identifier _SafeStr_7516 = "_-r1w"
 * @identifier _SafeStr_7654 = "_-gj"
 * @identifier _SafeStr_10414 = "_-m1W"
 */
