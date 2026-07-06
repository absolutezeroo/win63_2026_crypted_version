package com.sulake.habbo.groups.badge_leaderboard
{
   import _SafePkg_1731._SafeCls_3225;
   
   public class BadgeLeaderboardPageData
   {
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_7896:int;
      
      private var _SafeStr_4734:int;
      
      private var _totalEntries:int;
      
      private var _entries:Array;
      
      private var _ownEntry:_SafeCls_3225;
      
      public function BadgeLeaderboardPageData(param1:int, param2:int, param3:int, param4:int, param5:Array, param6:_SafeCls_3225)
      {
         super();
         _SafeStr_4778 = param1;
         _SafeStr_7896 = param2;
         _SafeStr_4734 = param3;
         _totalEntries = param4;
         _entries = param5 == null ? [] : param5.concat();
         _ownEntry = param6;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get rarity() : int
      {
         return _SafeStr_7896;
      }
      
      public function get page() : int
      {
         return _SafeStr_4734;
      }
      
      public function get totalEntries() : int
      {
         return _totalEntries;
      }
      
      public function get entries() : Array
      {
         return _entries;
      }
      
      public function get ownEntry() : _SafeCls_3225
      {
         return _ownEntry;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3225 = "_-zR"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4734 = "_-02O"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_7896 = "_-xL"
 */
