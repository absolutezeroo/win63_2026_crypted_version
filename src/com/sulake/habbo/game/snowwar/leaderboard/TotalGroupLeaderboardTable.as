package com.sulake.habbo.game.snowwar.leaderboard
{
   import _SafePkg_2403.Game2GetTotalGroupLeaderboardComposer;
   import _SafePkg_4040._SafeCls_4320;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   
   public class TotalGroupLeaderboardTable extends LeaderboardTable
   {
      
      private var _ownEntry:_SafeCls_4320;
      
      public function TotalGroupLeaderboardTable(param1:SnowWarEngine)
      {
         super(param1);
         _SafeStr_4776 -= 1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _ownEntry = null;
      }
      
      override public function addGroupEntries(param1:Array, param2:int, param3:int) : void
      {
         if(param3 > 0)
         {
            _ownEntry = param1.pop();
         }
         super.addGroupEntries(param1,param2,param3);
      }
      
      override public function getVisibleEntries() : Array
      {
         var _loc1_:Array = super.getVisibleEntries();
         if(_ownEntry)
         {
            _loc1_.push(_ownEntry);
         }
         return _loc1_;
      }
      
      override protected function getMessageComposer(param1:int, param2:int, param3:int) : IMessageComposer
      {
         return new Game2GetTotalGroupLeaderboardComposer(param1,param2,param3,_SafeStr_4776,_SafeStr_5541);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4320 = "_-t1I"
 * @identifier _SafePkg_2403 = "_-T3"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_4776 = "_-a1h"
 * @identifier _SafeStr_5541 = "_-Pj"
 */
