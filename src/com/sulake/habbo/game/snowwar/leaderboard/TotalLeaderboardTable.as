package com.sulake.habbo.game.snowwar.leaderboard
{
   import _SafePkg_2403.Game2GetTotalLeaderboardComposer;
   import _SafePkg_4040._SafeCls_4320;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   
   public class TotalLeaderboardTable extends LeaderboardTable
   {
      
      private var _ownEntry:_SafeCls_4320;
      
      public function TotalLeaderboardTable(param1:SnowWarEngine)
      {
         super(param1);
         _SafeStr_4776 -= 1;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _ownEntry = null;
      }
      
      override public function addEntries(param1:Array, param2:int) : void
      {
         _ownEntry = param1.pop();
         super.addEntries(param1,param2);
      }
      
      override protected function getMessageComposer(param1:int, param2:int, param3:int) : IMessageComposer
      {
         return new Game2GetTotalLeaderboardComposer(param1,param2,param3,_SafeStr_4776,_SafeStr_5541);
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
      
      override protected function initializeList() : void
      {
         _SafeStr_4643 = 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4320 = "_-t1I"
 * @identifier _SafePkg_2403 = "_-T3"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_4643 = "_-y1y"
 * @identifier _SafeStr_4776 = "_-a1h"
 * @identifier _SafeStr_5541 = "_-Pj"
 */
