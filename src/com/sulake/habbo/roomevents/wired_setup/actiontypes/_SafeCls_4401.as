package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations.NamedTextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class _SafeCls_4401 extends DefaultActionType
   {
      
      private static const _SafeStr_10591:String = "^\t";
      
      private var _SafeStr_8183:NamedTextInputPreset;
      
      public function _SafeCls_4401()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.RESET_REWARD_TRACK;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function buildInputs(param1:PresetManager, param2:WiredStyle, param3:WiredUIBuilder) : void
      {
         _SafeStr_8183 = param1.createNamedTextInput(new TextInputParam("",100,null,-1,"^\t"),"${wiredfurni.params.reward_track.track_id}");
         var _loc4_:SectionPreset = param1.createSection("${wiredfurni.params.reward_track.reset.track}",_SafeStr_8183);
         param3.addElements(_loc4_);
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_8183.text;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_8183.text = param1.stringParam;
      }
      
      override public function advancedAlwaysVisible() : Boolean
      {
         return true;
      }
      
      override public function get forceHidePickFurniInstructions() : Boolean
      {
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeCls_4401 = "_-31B"
 * @identifier _SafeStr_8183 = "_-Gm"
 * @identifier _SafeStr_10591 = "_-o1j"
 */
