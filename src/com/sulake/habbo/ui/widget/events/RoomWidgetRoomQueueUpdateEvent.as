package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRoomQueueUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const VISITOR_QUEUE_STATUS:String = "RWRQUE_VISITOR_QUEUE_STATUS";
      
      public static const SPECTATOR_QUEUE_STATUS:String = "RWRQUE_SPECTATOR_QUEUE_STATUS";
      
      private var _SafeStr_6812:int;
      
      private var _SafeStr_9923:Boolean;
      
      private var _SafeStr_5514:Boolean;
      
      private var _SafeStr_8367:Boolean;
      
      public function RoomWidgetRoomQueueUpdateEvent(param1:String, param2:int, param3:Boolean, param4:Boolean, param5:Boolean, param6:Boolean = false, param7:Boolean = false)
      {
         super(param1,param6,param7);
         _SafeStr_6812 = param2;
         _SafeStr_9923 = param3;
         _SafeStr_5514 = param4;
         _SafeStr_8367 = param5;
      }
      
      public function get position() : int
      {
         return _SafeStr_6812;
      }
      
      public function get hasHabboClub() : Boolean
      {
         return _SafeStr_9923;
      }
      
      public function get isActive() : Boolean
      {
         return _SafeStr_5514;
      }
      
      public function get isClubQueue() : Boolean
      {
         return _SafeStr_8367;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5514 = "_-I2z"
 * @identifier _SafeStr_6812 = "_-Jo"
 * @identifier _SafeStr_8367 = "_-FU"
 * @identifier _SafeStr_9923 = "_-kj"
 */
