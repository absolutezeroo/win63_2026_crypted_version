package com.sulake.habbo.roomevents.wired_setup.addons
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextAreaParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextAreaPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4107 extends DefaultAddonType
   {
      
      private var _SafeStr_7778:TextAreaPreset;
      
      public function _SafeCls_4107()
      {
         super();
      }
      
      override public function get code() : int
      {
         return AddonCodes.ACHIEVEMENT_ENABLER;
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_7778.text;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7778.text = param1.stringParam;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7778 = param1.createTextArea(new TextAreaParam(60,-1,-1,100,2000,"","${wiredfurni.params.achievement_enabler.placeholder}"));
         var _loc4_:SectionPreset = param1.createSection("${wiredfurni.params.achievement_enabler}",_SafeStr_7778);
         param3.addElements(_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4107 = "_-uu"
 * @identifier _SafeStr_7778 = "_-F19"
 */
