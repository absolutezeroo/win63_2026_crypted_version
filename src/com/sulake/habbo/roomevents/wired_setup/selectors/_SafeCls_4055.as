package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4055 extends DefaultSelectorType
   {
      
      private var _stateCheckbox:CheckboxGroupPreset;
      
      public function _SafeCls_4055()
      {
         super();
      }
      
      override public function get code() : int
      {
         return SelectorCodes.FURNI_BY_TYPE;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _stateCheckbox = param1.createCheckboxGroup([new CheckboxOptionParam(l("state_match"),0)]);
         var _loc4_:SectionPreset = param1.createSection(l("select_options"),_stateCheckbox);
         param3.addElements(_loc4_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _stateCheckbox._SafeStr_4547(0).selected = param1.getBoolean(0);
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_stateCheckbox._SafeStr_4547(0).selected ? 1 : 0];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4055 = "_-Oz"
 * @identifier _SafeStr_4547 = "get"
 */
