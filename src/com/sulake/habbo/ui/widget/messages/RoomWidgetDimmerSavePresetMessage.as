package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetDimmerSavePresetMessage extends RoomWidgetMessage
   {
      
      public static const WIDGET_MESSAGE_SAVE_DIMMER_PRESET:String = "RWSDPM_SAVE_PRESET";
      
      private var _presetNumber:int;
      
      private var _SafeStr_9920:int;
      
      private var _color:uint;
      
      private var _SafeStr_7330:int;
      
      private var _SafeStr_9949:Boolean;
      
      private var _SafeStr_4841:int;
      
      public function RoomWidgetDimmerSavePresetMessage(param1:int, param2:int, param3:uint, param4:int, param5:Boolean, param6:int)
      {
         super("RWSDPM_SAVE_PRESET");
         _presetNumber = param1;
         _SafeStr_9920 = param2;
         _color = param3;
         _SafeStr_7330 = param4;
         _SafeStr_9949 = param5;
         _SafeStr_4841 = param6;
      }
      
      public function get presetNumber() : int
      {
         return _presetNumber;
      }
      
      public function get effectTypeId() : int
      {
         return _SafeStr_9920;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function get brightness() : int
      {
         return _SafeStr_7330;
      }
      
      public function get apply() : Boolean
      {
         return _SafeStr_9949;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_7330 = "_-S19"
 * @identifier _SafeStr_9920 = "_-Ls"
 * @identifier _SafeStr_9949 = "_-F1G"
 */
