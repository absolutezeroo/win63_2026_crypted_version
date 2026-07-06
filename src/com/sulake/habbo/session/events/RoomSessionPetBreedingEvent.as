package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetBreedingEvent extends RoomSessionEvent
   {
      
      public static const PET_BREEDING:String = "RSPFUE_PET_BREEDING";
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_8802:int;
      
      private var _SafeStr_9500:int;
      
      public function RoomSessionPetBreedingEvent(param1:IRoomSession, param2:int, param3:int, param4:int, param5:Boolean = false, param6:Boolean = false)
      {
         super("RSPFUE_PET_BREEDING",param1,param5,param6);
         _SafeStr_4597 = param2;
         _SafeStr_8802 = param3;
         _SafeStr_9500 = param4;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function get ownPetId() : int
      {
         return _SafeStr_8802;
      }
      
      public function get otherPetId() : int
      {
         return _SafeStr_9500;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_8802 = "_-p1g"
 * @identifier _SafeStr_9500 = "_-Yo"
 */
