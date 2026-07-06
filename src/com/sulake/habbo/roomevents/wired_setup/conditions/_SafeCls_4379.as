package com.sulake.habbo.roomevents.wired_setup.conditions
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4379 extends DefaultConditionType
   {
      
      private var _SafeStr_8338:TextInputPreset;
      
      public function _SafeCls_4379()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ConditionCodes.ACTOR_IS_WEARING_BADGE;
      }
      
      override public function get negativeCode() : int
      {
         return ConditionCodes.NOT_ACTOR_IS_WEARING_BADGE;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_8338 = param1.createTextInput(new TextInputParam("",1000,null,-1,null,true,loc("wiredfurni.tooltip.badgecode")));
         var _loc4_:SectionPreset = param1.createSection(l("badgecode"),_SafeStr_8338);
         param3.addElements(_loc4_);
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_8338.text;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_8338.text = param1.stringParam;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4379 = "_-L13"
 * @identifier _SafeStr_8338 = "_-326"
 */
