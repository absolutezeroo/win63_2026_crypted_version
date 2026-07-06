package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4251 extends DefaultSelectorType
   {
      
      private var _SafeStr_7368:RadioGroupPreset;
      
      private var _SafeStr_8019:RadioGroupPreset;
      
      private var _SafeStr_7188:NumberInputPreset;
      
      public function _SafeCls_4251()
      {
         super();
      }
      
      override public function get code() : int
      {
         return SelectorCodes.REMOTE_SELECTOR;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7368 = param1.createRadioGroup([new RadioButtonParam(0,l("remote_selection.type.0")),new RadioButtonParam(1,l("remote_selection.type.1"))]);
         var _loc5_:SectionPreset = param1.createSection(l("remote_selection.type"),_SafeStr_7368);
         _SafeStr_7188 = param1.createNumberInput(new NumberInputParam(0,0,2147483647,40,0,false));
         _SafeStr_8019 = param1.createRadioGroup([new RadioButtonParam(0,l("remote_selection.filter.0")),new RadioButtonParam(1,l("remote_selection.filter.1"),_SafeStr_7188)]);
         var _loc4_:SectionPreset = param1.createSection(l("remote_selection.filter"),_SafeStr_8019);
         param3.addElements(_loc5_,_loc4_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7368.selected = param1.intParams[0];
         var _loc2_:int = int(param1.intParams[1]);
         _SafeStr_8019.selected = _loc2_ > 0 ? 1 : 0;
         _SafeStr_7188.value = _loc2_;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         var _loc1_:int = int(_SafeStr_8019.selected == 1 ? _SafeStr_7188.value : 0);
         return [_SafeStr_7368.selected,_loc1_];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4251 = "_-F2g"
 * @identifier _SafeStr_7188 = "_-O1X"
 * @identifier _SafeStr_7368 = "_-v1O"
 * @identifier _SafeStr_8019 = "_-412"
 */
