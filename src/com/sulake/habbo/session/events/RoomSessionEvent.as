package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   import flash.events.Event;
   
   public class RoomSessionEvent extends Event
   {
      
      public static const _SafeStr_10835:String = "RSE_CREATED";
      
      public static const _SafeStr_11698:String = "RSE_STARTED";
      
      public static const _SafeStr_10741:String = "RSE_ENDED";
      
      public static const SESSION_ROOM_DATA:String = "RSE_ROOM_DATA";
      
      private var _SafeStr_4595:IRoomSession;
      
      private var _SafeStr_9738:Boolean;
      
      public function RoomSessionEvent(param1:String, param2:IRoomSession, param3:Boolean = true, param4:Boolean = false, param5:Boolean = false)
      {
         super(param1,param4,param5);
         _SafeStr_4595 = param2;
         _SafeStr_9738 = param3;
      }
      
      public function get session() : IRoomSession
      {
         return _SafeStr_4595;
      }
      
      public function get openLandingPage() : Boolean
      {
         return _SafeStr_9738;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4595 = "_-wD"
 * @identifier _SafeStr_9738 = "_-N1I"
 * @identifier _SafeStr_10741 = "_-k8"
 * @identifier _SafeStr_10835 = "_-X1i"
 * @identifier _SafeStr_11698 = "_-ty"
 */
