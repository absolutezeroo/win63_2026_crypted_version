package com.sulake.habbo.ui.widget.messages
{
   public class RoomWidgetPetCommandMessage extends RoomWidgetMessage
   {
      
      public static const REQUEST_COMMANDS:String = "RWPCM_REQUEST_PET_COMMANDS";
      
      public static const PET_COMMAND:String = "RWPCM_PET_COMMAND";
      
      public static const BREED_TRAIN_COMMAND_ID:int = 46;
      
      private var _SafeStr_7746:int = 0;
      
      private var _SafeStr_4717:String;
      
      public function RoomWidgetPetCommandMessage(param1:String, param2:int, param3:String = null)
      {
         super(param1);
         _SafeStr_7746 = param2;
         _SafeStr_4717 = param3;
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get value() : String
      {
         return _SafeStr_4717;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
