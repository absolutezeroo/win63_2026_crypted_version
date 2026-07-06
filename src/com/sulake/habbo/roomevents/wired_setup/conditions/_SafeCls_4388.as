package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.common.slider_converter._SafeCls_4331;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4388 extends DefaultConditionType
   {
      
      private var _SafeStr_8192:SliderSection;
      
      private var _SafeStr_7815:SliderSection;
      
      public function _SafeCls_4388()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ConditionCodes.USER_COUNT_IN;
      }
      
      override public function get negativeCode() : int
      {
         return ConditionCodes.NOT_USER_COUNT_IN;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_8192 = param1.createSliderSection("wiredfurni.params.usercountmin","value",new _SafeCls_4331(),0,125,1,false);
         _SafeStr_7815 = param1.createSliderSection("wiredfurni.params.usercountmax","value",new _SafeCls_4331(),0,125,1,false);
         param3.addElements(_SafeStr_8192,_SafeStr_7815);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_8192.value = param1.intParams[0];
         _SafeStr_7815.value = param1.intParams[1];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_8192.value,_SafeStr_7815.value];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4331 = "_-12A"
 * @identifier _SafeCls_4388 = "_-r1x"
 * @identifier _SafeStr_7815 = "_-Q2Z"
 * @identifier _SafeStr_8192 = "_-F25"
 */
