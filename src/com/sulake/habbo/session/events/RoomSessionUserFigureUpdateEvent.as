package com.sulake.habbo.session.events
{
   import com.sulake.habbo.session.IRoomSession;
   
   public class RoomSessionUserFigureUpdateEvent extends RoomSessionEvent
   {
      
      public static const USER_FIGURE:String = "RSUBE_FIGURE";
      
      private var _SafeStr_5971:int = 0;
      
      private var _SafeStr_5551:String = "";
      
      private var _SafeStr_4645:String = "";
      
      private var _customInfo:String = "";
      
      private var _achievementScore:int;
      
      private var _SafeStr_7874:int = -1;
      
      public function RoomSessionUserFigureUpdateEvent(param1:IRoomSession, param2:int, param3:String, param4:String, param5:String, param6:int, param7:int = -1, param8:Boolean = false, param9:Boolean = false)
      {
         super("RSUBE_FIGURE",param1,param8,param9);
         _SafeStr_5971 = param2;
         _SafeStr_5551 = param3;
         _SafeStr_4645 = param4;
         _customInfo = param5;
         _achievementScore = param6;
         _SafeStr_7874 = param7;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get gender() : String
      {
         return _SafeStr_4645;
      }
      
      public function get customInfo() : String
      {
         return _customInfo;
      }
      
      public function get achievementScore() : int
      {
         return _achievementScore;
      }
      
      public function get badgesRank() : int
      {
         return _SafeStr_7874;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7874 = "_-Y2e"
 */
