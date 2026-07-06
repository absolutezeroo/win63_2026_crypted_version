package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections.SliderSection;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4144 extends DefaultActionType
   {
      
      private var _SafeStr_7305:TextInputPreset;
      
      private var _SafeStr_5849:SliderSection;
      
      public function _SafeCls_4144()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.MUTE_USER;
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_7305.text;
      }
      
      override public function readIntParamsFromForm() : Array
      {
         return [_SafeStr_5849.value];
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7305.text = param1.stringParam;
         _SafeStr_5849.value = param1.intParams[0];
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function validate() : String
      {
         var _loc2_:String = null;
         if(_SafeStr_7305.text.length > 100)
         {
            _loc2_ = "wiredfurni.chatmsgtoolong";
            return roomEvents.localization.getLocalization(_loc2_,_loc2_);
         }
         return null;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_7305 = param1.createTextInput(new TextInputParam("",100));
         var _loc4_:SectionPreset = param1.createSection("${wiredfurni.params.message}",_SafeStr_7305);
         _SafeStr_5849 = param1.createSliderSection("wiredfurni.params.length.minutes","minutes",SliderSection.CONVERTER_ECHO,0,10,1);
         _SafeStr_5849.value = 1;
         param3.addElements(_loc4_,_SafeStr_5849);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4144 = "_-MH"
 * @identifier _SafeStr_5849 = "_-111"
 * @identifier _SafeStr_7305 = "_-UZ"
 */
