package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetHabboClubUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10324:String = "RWBIUE_HABBO_CLUB";
      
      private var _SafeStr_9147:int = 0;
      
      private var _SafeStr_9867:int = 0;
      
      private var _SafeStr_8909:int = 0;
      
      private var _allowClubDances:Boolean = false;
      
      private var _SafeStr_8008:int;
      
      public function RoomWidgetHabboClubUpdateEvent(param1:int, param2:int, param3:int, param4:Boolean, param5:int, param6:Boolean = false, param7:Boolean = false)
      {
         super("RWBIUE_HABBO_CLUB",param6,param7);
         _SafeStr_9147 = param1;
         _SafeStr_9867 = param2;
         _SafeStr_8909 = param3;
         _allowClubDances = param4;
         _SafeStr_8008 = param5;
      }
      
      public function get daysLeft() : int
      {
         return _SafeStr_9147;
      }
      
      public function get periodsLeft() : int
      {
         return _SafeStr_9867;
      }
      
      public function get pastPeriods() : int
      {
         return _SafeStr_8909;
      }
      
      public function get allowClubDances() : Boolean
      {
         return _allowClubDances;
      }
      
      public function get clubLevel() : int
      {
         return _SafeStr_8008;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8008 = "_-ZR"
 * @identifier _SafeStr_8909 = "_-U1b"
 * @identifier _SafeStr_9147 = "_-O2t"
 * @identifier _SafeStr_9867 = "_-2A"
 * @identifier _SafeStr_10324 = "_-D22"
 */
