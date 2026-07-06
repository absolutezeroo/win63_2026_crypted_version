package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionDanceEvent extends RoomSessionEvent
   {
      
      public static const _SafeStr_10276:String = "RSDE_DANCE";
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_7914:int;
      
      public function RoomSessionDanceEvent(param1:IRoomSession, param2:int, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         super("RSDE_DANCE",param1,param4,param5);
         _SafeStr_5971 = param2;
         _SafeStr_7914 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get danceStyle() : int
      {
         return _SafeStr_7914;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7914 = "_-E2n"
 * @identifier _SafeStr_10276 = "_-r"
 */
