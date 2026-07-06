package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionUserBadgesEvent extends RoomSessionEvent
   {
      
      public static const USER_BADGES:String = "RSUBE_BADGES";
      
      private var _SafeStr_5971:int = 0;
      
      private var _selectedBadges:Array = [];
      
      public function RoomSessionUserBadgesEvent(param1:IRoomSession, param2:int, param3:Array = null, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSUBE_BADGES",param1,param4,param5);
         _SafeStr_5971 = param2;
         _selectedBadges = param3 == null ? [] : param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get selectedBadges() : Array
      {
         return _selectedBadges;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5971 = "_-E11"
 */
