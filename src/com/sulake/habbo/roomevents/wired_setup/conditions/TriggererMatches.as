package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TriggererMatches extends DefaultConditionType
   {
      
      private var _SafeStr_7091:RadioGroupPreset;
      
      private var _SafeStr_7183:RadioGroupPreset;
      
      private var _SafeStr_7298:TextInputPreset;
      
      public function TriggererMatches()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ConditionCodes.TRIGGERER_MATCHES;
      }
      
      override public function get negativeCode() : int
      {
         return ConditionCodes.NOT_TRIGGERER_MATCHES;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7091 = param1.createRadioGroup([new RadioButtonParam(1,l("usertype.1")),new RadioButtonParam(2,l("usertype.2")),new RadioButtonParam(4,l("usertype.4"))]);
         var _loc4_:SectionPreset = param1.createSection(l("usertype"),_SafeStr_7091);
         _SafeStr_7298 = param1.createTextInput(new TextInputParam("",32,null,-1,null,true,loc("wiredfurni.tooltip.avatarname")));
         _SafeStr_7183 = param1.createRadioGroup([new RadioButtonParam(0,l("anyavatar")),new RadioButtonParam(1,l("certainavatar"),null,_SafeStr_7298)]);
         var _loc5_:SectionPreset = param1.createSection(l("picktriggerer"),_SafeStr_7183);
         param3.addElements(_loc4_,_loc5_);
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7091.selected = param1.intParams[0];
         if(param1.stringParam != "")
         {
            _SafeStr_7183.selected = 1;
            _SafeStr_7298.text = param1.stringParam;
         }
         else
         {
            _SafeStr_7183.selected = 0;
            _SafeStr_7298.text = "";
         }
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7091.selected];
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_7183.selected == 1 ? _SafeStr_7298.text : "";
      }
      
      override public function userSelectionTitle(param1:int) : String
      {
         return "wiredfurni.params.sources.users.title.match." + param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_7091 = "_-v1T"
 * @identifier _SafeStr_7183 = "_-W1h"
 * @identifier _SafeStr_7298 = "_-6G"
 */
