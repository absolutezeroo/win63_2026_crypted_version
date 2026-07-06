package com.sulake.habbo.session.events
{
   import _SafePkg_1735._SafeCls_4162;
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionConfirmPetBreedingEvent extends RoomSessionEvent
   {
      
      public static const CONFIRM_PET_BREEDING:String = "RSPFUE_CONFIRM_PET_BREEDING";
      
      private var _SafeStr_8069:int;
      
      private var _pet1:_SafeCls_4162;
      
      private var _pet2:_SafeCls_4162;
      
      private var _rarityCategories:Array;
      
      private var _SafeStr_9492:int;
      
      public function RoomSessionConfirmPetBreedingEvent(param1:IRoomSession, param2:int, param3:_SafeCls_4162, param4:_SafeCls_4162, param5:Array, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super("RSPFUE_CONFIRM_PET_BREEDING",param1,param7,param8);
         _SafeStr_8069 = param2;
         _pet1 = param3;
         _pet2 = param4;
         _rarityCategories = param5;
         _SafeStr_9492 = param6;
      }
      
      public function get rarityCategories() : Array
      {
         return _rarityCategories;
      }
      
      public function get nestId() : int
      {
         return _SafeStr_8069;
      }
      
      public function get pet1() : _SafeCls_4162
      {
         return _pet1;
      }
      
      public function get pet2() : _SafeCls_4162
      {
         return _pet2;
      }
      
      public function get resultPetTypeId() : int
      {
         return _SafeStr_9492;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4162 = "_-12I"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafeStr_8069 = "_-R1y"
 * @identifier _SafeStr_9492 = "_-N1E"
 */
