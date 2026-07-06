package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter.SliderValueMilliseconds50;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4376 extends DefaultTriggerConf
   {
      
      private var _SafeStr_6962:SliderSection;
      
      public function _SafeCls_4376()
      {
         super();
      }
      
      override public function get code() : int
      {
         return TriggerConfCodes.PERIODIC_SHORT;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_6962.value];
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_6962 = param1.createSliderSection("wiredfurni.params.setshorttime","ms",new SliderValueMilliseconds50(),1,10,1,false);
         _SafeStr_6962.value = 1;
         param3.addElements(_SafeStr_6962);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_6962.value = param1.intParams[0];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4376 = "_-kp"
 * @identifier _SafeStr_6962 = "_-za"
 */
