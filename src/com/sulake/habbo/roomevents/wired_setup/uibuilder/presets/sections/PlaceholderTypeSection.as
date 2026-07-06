package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.sections
{
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.RadioButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.RadioGroupPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedTextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class PlaceholderTypeSection extends AbstractSectionPreset
   {
      
      private var _SafeStr_5343:RadioGroupPreset;
      
      private var _SafeStr_6935:NamedTextInputPreset;
      
      public function PlaceholderTypeSection(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String = null)
      {
         super(param1,param2,param3);
         _SafeStr_6935 = param2.createNamedTextInput(new TextInputParam("",5,null,55),l("texts.select_delimiter"));
         param4 = param4 == null ? "" : param4 + ".";
         _SafeStr_5343 = param2.createRadioGroup([new RadioButtonParam(0,l("texts.placeholder_type." + param4 + "1")),new RadioButtonParam(1,l("texts.placeholder_type." + param4 + "2"),null,_SafeStr_6935)]);
         initializeSection(l("texts.placeholder_type"),_SafeStr_5343);
      }
      
      public function get isShowMultiple() : Boolean
      {
         return _SafeStr_5343.selected == 1;
      }
      
      public function set isShowMultiple(param1:Boolean) : void
      {
         _SafeStr_5343.selected = param1 ? 1 : 0;
      }
      
      public function get delimiter() : String
      {
         return isShowMultiple ? _SafeStr_6935.text : "";
      }
      
      public function set delimiter(param1:String) : void
      {
         _SafeStr_6935.text = param1;
      }
      
      public function _SafeStr_4547(param1:int) : RadioButtonPreset
      {
         return _SafeStr_5343._SafeStr_4547(param1);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_5343 = null;
         _SafeStr_6935 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_5343 = "_-G2S"
 * @identifier _SafeStr_6935 = "_-R1V"
 */
