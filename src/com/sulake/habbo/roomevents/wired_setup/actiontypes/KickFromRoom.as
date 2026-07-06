package com.sulake.habbo.roomevents.wired_setup.actiontypes
{
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2448;
   import com.sulake.habbo.roomevents.wired_setup.DefaultElement;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.WiredUIBuilder;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SectionPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class KickFromRoom extends DefaultActionType
   {
      
      private var _SafeStr_7305:TextInputPreset;
      
      public function KickFromRoom()
      {
         super();
      }
      
      override public function get code() : int
      {
         return ActionTypeCodes.KICK_FROM_ROOM;
      }
      
      override public function get inputMode() : int
      {
         return DefaultElement.INPUTS_TYPE_UI_BUILDER;
      }
      
      override public function readStringParamFromForm() : String
      {
         return _SafeStr_7305.text;
      }
      
      override public function onEditStart(param1:_SafeCls_2448) : void
      {
         _SafeStr_7305.text = param1.stringParam;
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
         param3.addElements(_loc4_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2448 = "_-Y2Z"
 * @identifier _SafeStr_7305 = "_-UZ"
 */
