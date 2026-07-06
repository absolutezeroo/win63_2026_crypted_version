package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionConfirmPetBreedingResultEvent extends RoomSessionEvent
   {
      
      public static const CONFIRM_PET_BREEDING_RESULT:String = "RSPFUE_CONFIRM_PET_BREEDING_RESULT";
      
      private var _SafeStr_7864:int;
      
      private var _SafeStr_5699:int;
      
      public function RoomSessionConfirmPetBreedingResultEvent(param1:IRoomSession, param2:int, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSPFUE_CONFIRM_PET_BREEDING_RESULT",param1,param4,param5);
         _SafeStr_7864 = param2;
         _SafeStr_5699 = param3;
      }
      
      public function get breedingNestStuffId() : int
      {
         return _SafeStr_7864;
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_7864 = "_-In"
 */
