package com.sulake.habbo.room.object.logic.furniture
{
   import com.sulake.habbo.room.messages.RoomObjectDataUpdateMessage;
   import com.sulake.habbo.room.object.data._SafeCls_1945;
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   
   public class _SafeCls_2112 extends FurnitureMultiStateLogic
   {
      
      private var _SafeStr_8754:int = 0;
      
      private var _SafeStr_9188:Number = 0;
      
      private var _SafeStr_6475:int = 0;
      
      public function _SafeCls_2112()
      {
         super();
      }
      
      override public function processUpdateMessage(param1:RoomObjectUpdateMessage) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:RoomObjectDataUpdateMessage = param1 as RoomObjectDataUpdateMessage;
         if(_loc2_ != null)
         {
            handleDataUpdateMessage(_loc2_);
            return;
         }
         super.processUpdateMessage(param1);
      }
      
      private function handleDataUpdateMessage(param1:RoomObjectDataUpdateMessage) : void
      {
         var _loc3_:_SafeCls_1945 = null;
         var _loc4_:int = param1.state / 1000;
         var _loc2_:int = param1.state % 1000;
         if(_loc2_ == 0)
         {
            _SafeStr_6475 = 0;
            _loc3_ = new _SafeCls_1945();
            _loc3_.setString(String(_loc4_));
            param1 = new RoomObjectDataUpdateMessage(_loc4_,_loc3_,param1.extra);
            super.processUpdateMessage(param1);
         }
         else
         {
            _SafeStr_8754 = _loc4_;
            _SafeStr_9188 = param1.extra;
            _SafeStr_6475 = lastUpdateTime + _loc2_;
         }
      }
      
      override public function update(param1:int) : void
      {
         var _loc2_:_SafeCls_1945 = null;
         var _loc3_:RoomObjectDataUpdateMessage = null;
         if(_SafeStr_6475 > 0 && param1 >= _SafeStr_6475)
         {
            _SafeStr_6475 = 0;
            _loc2_ = new _SafeCls_1945();
            _loc2_.setString(String(_SafeStr_8754));
            _loc3_ = new RoomObjectDataUpdateMessage(_SafeStr_8754,_loc2_,_SafeStr_9188);
            super.processUpdateMessage(_loc3_);
         }
         super.update(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1945 = "_-r6"
 * @identifier _SafeCls_2112 = "_-H1z"
 * @identifier _SafeStr_6475 = "_-bq"
 * @identifier _SafeStr_8754 = "_-52x"
 * @identifier _SafeStr_9188 = "_-J17"
 */
