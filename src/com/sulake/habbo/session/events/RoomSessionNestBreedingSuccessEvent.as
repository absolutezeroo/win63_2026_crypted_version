package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionNestBreedingSuccessEvent extends RoomSessionEvent
   {
      
      public static const NEST_BREEDING_SUCCESS:String = "RSPFUE_NEST_BREEDING_SUCCESS";
      
      private var _SafeStr_7578:int;
      
      private var _SafeStr_7746:int;
      
      public function RoomSessionNestBreedingSuccessEvent(param1:IRoomSession, param2:int, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSPFUE_NEST_BREEDING_SUCCESS",param1,param4,param5);
         _SafeStr_7746 = param2;
         _SafeStr_7578 = param3;
      }
      
      public function get rarityCategory() : int
      {
         return _SafeStr_7578;
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7578 = "_-eu"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
