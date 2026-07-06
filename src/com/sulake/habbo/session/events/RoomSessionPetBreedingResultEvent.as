package com.sulake.habbo.session.events
{
   import _SafePkg_1735._SafeCls_4399;
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetBreedingResultEvent extends RoomSessionEvent
   {
      
      public static const PET_BREEDING_RESULT:String = "RSPFUE_PET_BREEDING_RESULT";
      
      private var _SafeStr_4915:_SafeCls_4399;
      
      private var _SafeStr_8897:_SafeCls_4399;
      
      public function RoomSessionPetBreedingResultEvent(param1:IRoomSession, param2:_SafeCls_4399, param3:_SafeCls_4399, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSPFUE_PET_BREEDING_RESULT",param1,param4,param5);
         _SafeStr_4915 = param2;
         _SafeStr_8897 = param3;
      }
      
      public function get resultData() : _SafeCls_4399
      {
         return _SafeStr_4915;
      }
      
      public function get otherResultData() : _SafeCls_4399
      {
         return _SafeStr_8897;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4399 = "_-x1j"
 * @identifier _SafePkg_1735 = "_-M2g"
 * @identifier _SafeStr_4915 = "_-XN"
 * @identifier _SafeStr_8897 = "_-3P"
 */
