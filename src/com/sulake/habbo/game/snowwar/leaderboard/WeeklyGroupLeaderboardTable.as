package com.sulake.habbo.game.snowwar.leaderboard
{
   import _SafePkg_2403.Game2GetWeeklyGroupLeaderboardComposer;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   
   public class WeeklyGroupLeaderboardTable extends TotalGroupLeaderboardTable
   {
      
      private var _offset:int = 0;
      
      private var _SafeStr_7825:int = 0;
      
      public function WeeklyGroupLeaderboardTable(param1:SnowWarEngine)
      {
         super(param1);
      }
      
      public function get offset() : int
      {
         return _offset;
      }
      
      public function set offset(param1:int) : void
      {
         if(param1 >= 0 && param1 <= _SafeStr_7825)
         {
            _offset = param1;
         }
      }
      
      public function get maxOffset() : int
      {
         return _SafeStr_7825;
      }
      
      public function set maxOffset(param1:int) : void
      {
         _SafeStr_7825 = param1;
      }
      
      override protected function getMessageComposer(param1:int, param2:int, param3:int) : IMessageComposer
      {
         return new Game2GetWeeklyGroupLeaderboardComposer(param1,_offset,param2,param3,_SafeStr_4776,_SafeStr_5541);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2403 = "_-T3"
 * @identifier _SafeStr_4776 = "_-a1h"
 * @identifier _SafeStr_5541 = "_-Pj"
 * @identifier _SafeStr_7825 = "_-p1"
 */
