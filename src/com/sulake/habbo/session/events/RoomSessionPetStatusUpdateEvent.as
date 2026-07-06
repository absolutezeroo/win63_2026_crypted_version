package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetStatusUpdateEvent extends RoomSessionEvent
   {
      
      public static const PET_STATUS_UPDATE:String = "RSPFUE_PET_STATUS_UPDATE";
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_8845:Boolean;
      
      private var _SafeStr_9210:Boolean;
      
      private var _SafeStr_8875:Boolean;
      
      private var _SafeStr_8927:Boolean;
      
      public function RoomSessionPetStatusUpdateEvent(param1:IRoomSession, param2:int, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean, param7:Boolean = false, param8:Boolean = false)
      {
         super("RSPFUE_PET_STATUS_UPDATE",param1,param7,param8);
         _SafeStr_7746 = param2;
         _SafeStr_8845 = param3;
         _SafeStr_9210 = param4;
         _SafeStr_8875 = param5;
         _SafeStr_8927 = param6;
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
