package com.sulake.habbo.groups.badge_leaderboard.server
{
   import _SafePkg_1731._SafeCls_3225;
   import flash.utils.Dictionary;
   
   public class BadgeLeaderboardDataServerContext
   {
      
      public var type:int;
      
      public var rarity:int;
      
      public var key:String;
      
      public var totalEntries:int = -1;
      
      public var ownEntry:_SafeCls_3225;
      
      public var _SafeStr_6323:Dictionary = new Dictionary();
      
      public var inFlightChunkIndices:Dictionary = new Dictionary();
      
      public function BadgeLeaderboardDataServerContext(param1:int, param2:int, param3:String)
      {
         super();
         this.type = param1;
         this.rarity = param2;
         this.key = param3;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3225 = "_-zR"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_6323 = "_-VY"
 */
