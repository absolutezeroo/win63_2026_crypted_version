package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4361 extends DefaultActionType
   {
      
      private var _SafeStr_7634:RadioGroupPreset;
      
      private var _SafeStr_7368:RadioGroupPreset;
      
      public function _SafeCls_4361()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.JOIN_TEAM;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7634 = param1.createRadioGroup([new RadioButtonParam(1,l("team.1")),new RadioButtonParam(2,l("team.2")),new RadioButtonParam(3,l("team.3")),new RadioButtonParam(4,l("team.4"))],null,2);
         var _loc4_:SectionPreset = param1.createSection(l("team"),_SafeStr_7634);
         _SafeStr_7368 = param1.createRadioGroup([new RadioButtonParam(0,l("team_type.0")),new RadioButtonParam(1,l("team_type.1")),new RadioButtonParam(2,l("team_type.2"))]);
         var _loc5_:SectionPreset = param1.createSection(l("choose_type"),_SafeStr_7368);
         param3.addElements(_loc4_,_loc5_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7634.selected = param1.intParams[0];
         _SafeStr_7368.selected = param1.intParams[1];
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7634.selected,_SafeStr_7368.selected];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4361 = "_-sG"
 * @identifier _SafeStr_7368 = "_-v1O"
 * @identifier _SafeStr_7634 = "_-D2H"
 */
