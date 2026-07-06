package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetPetCommandsUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const PET_COMMANDS:String = "RWPCUE_PET_COMMANDS";
      
      public static const OPEN_PET_TRAINING:String = "RWPCUE_OPEN_PET_TRAINING";
      
      public static const CLOSE_PET_TRAINING:String = "RWPCUE_CLOSE_PET_TRAINING";
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_7089:Array;
      
      private var _SafeStr_7263:Array;
      
      public function RoomWidgetPetCommandsUpdateEvent(param1:int, param2:Array, param3:Array, param4:Boolean = false, param5:Boolean = false)
      {
         super("RWPCUE_PET_COMMANDS",param4,param5);
         _SafeStr_4872 = param1;
         _SafeStr_7089 = param2;
         _SafeStr_7263 = param3;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get allCommands() : Array
      {
         return _SafeStr_7089;
      }
      
      public function get enabledCommands() : Array
      {
         return _SafeStr_7263;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7089 = "_-HA"
 * @identifier _SafeStr_7263 = "_-GC"
 */
