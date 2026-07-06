package com.sulake.habbo.roomevents.wired_setup.selectors
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextAreaParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextAreaPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class UsersByName extends DefaultSelectorType
   {
      
      private var _SafeStr_8188:TextAreaPreset;
      
      public function UsersByName()
      {
         super();
      }
      
      override public function get code() : int
      {
         return SelectorCodes.USERS_BY_NAME;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function readStringParamFromForm() : String
      {
         var _loc1_:String = _SafeStr_8188.text;
         return _loc1_.replace(/\n\r/g,"\t").replace(/\r/g,"\t").replace(/\n/g,"\t");
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_8188.text = param1.stringParam.replace(/\t/g,"\r");
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_8188 = param1.createTextArea(new TextAreaParam(140,-1,20,-1,1000));
         var _loc4_:SectionPreset = param1.createSection("${wiredfurni.params.enter_names}",_SafeStr_8188);
         param3.addElements(_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_8188 = "_-217"
 */
