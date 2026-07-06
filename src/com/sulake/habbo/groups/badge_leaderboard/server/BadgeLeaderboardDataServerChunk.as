package com.sulake.habbo.groups.badge_leaderboard.server
{
   import _SafePkg_1731._SafeCls_3225;
   
   public class BadgeLeaderboardDataServerChunk
   {
      
      public var _SafeStr_7009:int;
      
      public var totalEntries:int;
      
      public var entries:Array;
      
      public var ownEntry:_SafeCls_3225;
      
      public var lastSynchronizedAt:int;
      
      public function BadgeLeaderboardDataServerChunk(param1:int, param2:int, param3:Array, param4:_SafeCls_3225, param5:int)
      {
         super();
         this._SafeStr_7009 = param1;
         this.totalEntries = param2;
         this.entries = param3 == null ? [] : param3;
         this.ownEntry = param4;
         this.lastSynchronizedAt = param5;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3225 = "_-zR"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_7009 = "_-Q20"
 */
