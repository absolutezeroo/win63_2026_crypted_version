package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetLevelUpdateEvent extends RoomSessionEvent
   {
      
      public static const PET_LEVEL_UPDATE:String = "RSPLUE_PET_LEVEL_UPDATE";
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_6012:int;
      
      public function RoomSessionPetLevelUpdateEvent(param1:IRoomSession, param2:int, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSPLUE_PET_LEVEL_UPDATE",param1,param4,param5);
         _SafeStr_7746 = param2;
         _SafeStr_6012 = param3;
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
