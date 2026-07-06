package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetPetStatusUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const PET_STATUS_UPDATE:String = "RWPIUE_PET_STATUS_UPDATE";
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_8845:Boolean;
      
      private var _SafeStr_9210:Boolean;
      
      private var _SafeStr_8875:Boolean;
      
      private var _SafeStr_8927:Boolean;
      
      public function RoomWidgetPetStatusUpdateEvent(param1:int, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean = false, param7:Boolean = false)
      {
         super("RWPIUE_PET_STATUS_UPDATE",param6,param7);
         _SafeStr_7746 = param1;
         _SafeStr_8845 = param2;
         _SafeStr_9210 = param3;
         _SafeStr_8875 = param4;
         _SafeStr_8927 = param5;
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get canBreed() : Boolean
      {
         return _SafeStr_8845;
      }
      
      public function get canHarvest() : Boolean
      {
         return _SafeStr_9210;
      }
      
      public function get canRevive() : Boolean
      {
         return _SafeStr_8875;
      }
      
      public function get hasBreedingPermission() : Boolean
      {
         return _SafeStr_8927;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7746 = "_-Y2Q"
 * @identifier _SafeStr_8845 = "_-G2P"
 * @identifier _SafeStr_8875 = "_-r1c"
 * @identifier _SafeStr_8927 = "_-91P"
 * @identifier _SafeStr_9210 = "_-l"
 */
