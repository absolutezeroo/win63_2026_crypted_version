package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class _SafeCls_2305 extends _SafeCls_1722
   {
      
      public function _SafeCls_2305()
      {
         super();
      }
      
      override public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         super.processUpdateMessage(param1);
         if(object == null)
         {
            return;
         }
         if(object.getModelController().getNumber("furniture_real_room_object") == 1)
         {
            object.getModelController().setString("RWEIEP_INFOSTAND_EXTRA_PARAM","RWEIEP_CRACKABLE_FURNI");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1722 = "_-41r"
 * @identifier _SafeCls_2305 = "_-J2O"
 */
