package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter.SliderValuePulses;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4166 extends DefaultAddonType
   {
      
      private var _SafeStr_7594:SliderSection;
      
      private var _SafeStr_8221:SliderSection;
      
      public function _SafeCls_4166()
      {
         super();
      }
      
      override public function get code() : int
      {
         return AddonCodes._SafeStr_10397;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7594 = param1.createSliderSection("wiredfurni.params.setexecutions","amount",SliderSection.CONVERTER_ECHO,1,100,1,false);
         _SafeStr_8221 = param1.createSliderSection("wiredfurni.params.settimewindow","timewindow",new SliderValuePulses(),1,20,1,false);
         param3.addElements(_SafeStr_7594,_SafeStr_8221);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7594.value = param1.intParams[0];
         _SafeStr_8221.value = param1.intParams[1];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7594.value,_SafeStr_8221.value];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4166 = "_-028"
 * @identifier _SafeStr_7594 = "_-H2w"
 * @identifier _SafeStr_8221 = "_-J1v"
 * @identifier _SafeStr_10397 = "_-i1q"
 */
