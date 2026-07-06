package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionPetFigureUpdateEvent extends RoomSessionEvent
   {
      
      public static const PET_FIGURE_UPDATE:String = "RSPFUE_PET_FIGURE_UPDATE";
      
      private var _SafeStr_7746:int;
      
      private var _SafeStr_5551:String;
      
      public function RoomSessionPetFigureUpdateEvent(param1:IRoomSession, param2:int, param3:String, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSPFUE_PET_FIGURE_UPDATE",param1,param4,param5);
         _SafeStr_7746 = param2;
         _SafeStr_5551 = param3;
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
