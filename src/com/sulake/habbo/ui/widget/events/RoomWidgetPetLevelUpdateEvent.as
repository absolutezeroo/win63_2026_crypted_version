package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetPetLevelUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const PET_LEVEL_UPDATE:String = "RWPLUE_PET_LEVEL_UPDATE";
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_6012:int;
      
      public function RoomWidgetPetLevelUpdateEvent(param1:int, param2:int, param3:Boolean = false, param4:Boolean = false)
      {
         super("RWPLUE_PET_LEVEL_UPDATE",param3,param4);
         _SafeStr_7746 = param1;
         _SafeStr_6012 = param2;
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
