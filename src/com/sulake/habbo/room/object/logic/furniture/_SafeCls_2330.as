package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.messages.RoomObjectDataUpdateMessage;
   import com.sulake.habbo.room.object.data._SafeCls_2692;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class _SafeCls_2330 extends FurnitureMultiStateLogic
   {
      
      public function _SafeCls_2330()
      {
         super();
      }
      
      override public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         var _loc2_:_SafeCls_2692 = null;
         super.processUpdateMessage(param1);
         var _loc3_:RoomObjectDataUpdateMessage = param1 as RoomObjectDataUpdateMessage;
         if(_loc3_ != null)
         {
            _loc2_ = _loc3_.data as _SafeCls_2692;
            if(_loc2_ != null)
            {
               object.getModelController().setNumber("furniture_vote_majority_result",_loc2_.result);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2330 = "_-Il"
 * @identifier _SafeCls_2692 = "_-Ry"
 */
