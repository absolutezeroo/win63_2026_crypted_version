package com.sulake.habbo.roomevents.wired_setup.triggerconfs
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.CheckboxOptionParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CheckboxGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4100 extends DefaultTriggerConf
   {
      
      private var _SafeStr_7424:TextInputPreset;
      
      private var _SafeStr_7003:RadioGroupPreset;
      
      private var _SafeStr_5343:CheckboxGroupPreset;
      
      public function _SafeCls_4100()
      {
         super();
      }
      
      override public function get code() : int
      {
         return TriggerConfCodes.AVATAR_SAYS_SOMETHING;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7424 = param1.createTextInput(new TextInputParam("",1000,null,-1,null,true,loc("wiredfurni.tooltip.chatinput")));
         _SafeStr_7003 = param1.createRadioGroup([new RadioButtonParam(0,l("chatcontains")),new RadioButtonParam(1,l("exactmatch")),new RadioButtonParam(2,l("allmatch"))],onTriggerTypeChange);
         _SafeStr_5343 = param1.createCheckboxGroup([new CheckboxOptionParam(l("chat.hide"),1),new CheckboxOptionParam(l("chat.onlyowner"),0)]);
         param3.addElements(param1.createSection(l("whatissaid"),_SafeStr_7424),param1.createSection(l("chattriggertype"),_SafeStr_7003),param1.createSection(l("select_options"),_SafeStr_5343));
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_5343._SafeStr_4547(0).selected ? 1 : 0,_SafeStr_7003.selected,_SafeStr_5343._SafeStr_4547(1).selected ? 1 : 0];
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_7424.text;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7424.text = param1.stringParam;
         var _loc2_:Array = param1.intParams;
         _SafeStr_5343._SafeStr_4547(0).selected = _loc2_[0] != 0;
         _SafeStr_5343._SafeStr_4547(1).selected = _loc2_[2] != 0;
         _SafeStr_7003.selected = _loc2_[1];
         onTriggerTypeChange(_SafeStr_7003.selected);
      }
      
      private function onTriggerTypeChange(param1:int) : void
      {
         Util.disableSection(_SafeStr_7424.window,param1 == 2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4100 = "_-A2A"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_5343 = "_-G2S"
 * @identifier _SafeStr_7003 = "_-d8"
 * @identifier _SafeStr_7424 = "_-7K"
 */
