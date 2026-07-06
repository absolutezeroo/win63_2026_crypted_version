package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.messages.RoomObjectDataUpdateMessage;
   import com.sulake.habbo.room.object.data._SafeCls_2692;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import flash.utils.getTimer;
   
   public class _SafeCls_2031 extends FurnitureMultiStateLogic
   {
      
      private static const UPDATE_INTERVAL:int = 33;
      
      private static const MAX_UPDATE_TIME:int = 1000;
      
      private var _SafeStr_6434:int = 0;
      
      private var _lastUpdate:int = 0;
      
      private var _SafeStr_5187:int = 33;
      
      public function _SafeCls_2031()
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
               updateTotal(_loc2_.result);
            }
         }
      }
      
      private function get currentTotal() : int
      {
         return int(object.getModelController().getNumber("furniture_vote_counter_count"));
      }
      
      private function updateTotal(param1:int) : void
      {
         var _loc2_:int = 0;
         _SafeStr_6434 = param1;
         if(_lastUpdate == 0)
         {
            object.getModelController().setNumber("furniture_vote_counter_count",param1);
            _lastUpdate = getTimer();
            return;
         }
         if(_SafeStr_6434 != currentTotal)
         {
            _loc2_ = Math.abs(_SafeStr_6434 - currentTotal);
            if(_loc2_ * 33 > 1000)
            {
               _SafeStr_5187 = 1000 / _loc2_;
            }
            else
            {
               _SafeStr_5187 = 33;
            }
            _lastUpdate = getTimer();
         }
      }
      
      override public function update(param1:int) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         super.update(param1);
         if(object != null)
         {
            if(currentTotal != _SafeStr_6434 && param1 >= _lastUpdate + _SafeStr_5187)
            {
               _loc2_ = param1 - _lastUpdate;
               _loc3_ = _loc2_ / _SafeStr_5187;
               _loc4_ = 1;
               if(_SafeStr_6434 < currentTotal)
               {
                  _loc4_ = -1;
               }
               if(_loc3_ > _loc4_ * (_SafeStr_6434 - currentTotal))
               {
                  _loc3_ = _loc4_ * (_SafeStr_6434 - currentTotal);
               }
               object.getModelController().setNumber("furniture_vote_counter_count",currentTotal + _loc4_ * _loc3_);
               _lastUpdate = param1 - (_loc2_ - _loc3_ * _SafeStr_5187);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2031 = "_-C2m"
 * @identifier _SafeCls_2692 = "_-Ry"
 * @identifier _SafeStr_5187 = "_-Xv"
 * @identifier _SafeStr_6434 = "_-p1x"
 */
