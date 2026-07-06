package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4421 extends _SafeCls_4126
   {
      
      private var _botName:TextInputPreset;
      
      private var _SafeStr_7368:RadioGroupPreset;
      
      public function _SafeCls_4421()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.BOT_FOLLOW_AVATAR;
      }
      
      override public function readStringParamFromForm() : String
      {
         return _botName.text;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_7368.selected];
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _botName.text = param1.stringParam;
         _SafeStr_7368.selected = param1.intParams[0];
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _botName = param1.createTextInput(new TextInputParam("",32,null,-1,null,true,loc("wiredfurni.tooltip.bot.name")));
         _SafeStr_7368 = param1.createRadioGroup([new RadioButtonParam(1,l("start.following")),new RadioButtonParam(0,l("stop.following"))]);
         var _loc5_:SimpleListViewPreset = param1.createSimpleListView(true,[_botName,_SafeStr_7368]);
         var _loc4_:SectionPreset = param1.createSection(l("bot.name"),_loc5_);
         param3.addElements(_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4126 = "_-i1m"
 * @identifier _SafeCls_4421 = "_-91O"
 * @identifier _SafeStr_7368 = "_-v1O"
 */
