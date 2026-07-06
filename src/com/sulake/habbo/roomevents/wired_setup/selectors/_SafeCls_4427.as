package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4427 extends DefaultSelectorType
   {
      
      private var _SafeStr_7091:RadioGroupPreset;
      
      public function _SafeCls_4427()
      {
         super();
      }
      
      override public function get code() : int
      {
         return SelectorCodes.USERS_BY_TYPE;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7091 = param1.createRadioGroup([new RadioButtonParam(1,l("usertype.1")),new RadioButtonParam(2,l("usertype.2")),new RadioButtonParam(4,l("usertype.4"))]);
         _SafeStr_7091.selected = 1;
         var _loc4_:SectionPreset = param1.createSection(l("usertype"),_SafeStr_7091);
         param3.addElements(_loc4_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7091.selected = param1.intParams[0];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7091.selected];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4427 = "_-S2I"
 * @identifier _SafeStr_7091 = "_-v1T"
 */
