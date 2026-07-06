package com.sulake.habbo.game.snowwar.leaderboard
{
   import _SafePkg_2403.Game2GetFriendsLeaderboardComposer;
   import _SafePkg_4040._SafeCls_4320;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   
   public class LeaderboardTable
   {
      
      public static const SCROLL_DOWN:int = 0;
      
      public static const SCROLL_UP:int = 1;
      
      protected var _SafeStr_4581:SnowWarEngine;
      
      protected var _SafeStr_11506:Boolean;
      
      protected var _SafeStr_8762:int;
      
      protected var _SafeStr_7524:int = -1;
      
      protected var _disposed:Boolean;
      
      protected var _entries:Array;
      
      protected var _SafeStr_4643:int = -1;
      
      protected var _SafeStr_6380:int;
      
      protected var _SafeStr_4776:int = 8;
      
      protected var _SafeStr_5541:int = 50;
      
      protected var _SafeStr_4994:Boolean = true;
      
      protected var _SafeStr_8364:int;
      
      public function LeaderboardTable(param1:SnowWarEngine)
      {
         super();
         _SafeStr_4581 = param1;
         _SafeStr_8762 = _SafeStr_4581.sessionDataManager.userId;
         _SafeStr_4776 = _SafeStr_4581.config.getInteger("games.highscores.viewSize",8);
         _SafeStr_5541 = _SafeStr_4581.config.getInteger("games.highscores.windowSize",50);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         disposeTable();
         _SafeStr_4581 = null;
         _entries = null;
         _disposed = true;
      }
      
      public function disposeTable() : void
      {
         _SafeStr_4643 = -1;
         _entries = null;
         _SafeStr_6380 = -1;
         _SafeStr_4994 = true;
      }
      
      public function addEntries(param1:Array, param2:int) : void
      {
         _SafeStr_6380 = param2;
         if(!_entries)
         {
            _entries = param1;
            initializeList();
         }
         else
         {
            _entries = param1;
            updateCurrentIndex();
         }
         _SafeStr_4994 = false;
      }
      
      public function addGroupEntries(param1:Array, param2:int, param3:int) : void
      {
         _SafeStr_7524 = param3;
         _SafeStr_6380 = param2;
         if(!_entries)
         {
            _entries = param1;
            initializeList();
         }
         else
         {
            _entries = param1;
            updateCurrentIndex();
         }
         _SafeStr_4994 = false;
      }
      
      protected function initializeList() : void
      {
         var _loc3_:int = 0;
         var _loc1_:Boolean = false;
         var _loc2_:* = 0;
         _loc3_ = 0;
         while(_loc3_ < _entries.length)
         {
            _loc1_ = (_entries[_loc3_] as _SafeCls_4320).gender == "g";
            if(!_loc1_ && (_entries[_loc3_] as _SafeCls_4320).userId == _SafeStr_8762)
            {
               _loc2_ = _loc3_;
               break;
            }
            if(_loc1_ && (_entries[_loc3_] as _SafeCls_4320).userId == _SafeStr_7524)
            {
               _loc2_ = _loc3_;
               break;
            }
            _loc3_++;
         }
         if(_loc2_ >= _SafeStr_4776)
         {
            _SafeStr_4643 = _loc2_ - _SafeStr_4776 / 2;
         }
         else
         {
            _SafeStr_4643 = 0;
         }
      }
      
      private function updateCurrentIndex() : void
      {
         if(_SafeStr_4643 < 0)
         {
            _SafeStr_4643 += _SafeStr_5541;
         }
         else
         {
            _SafeStr_4643 -= _SafeStr_5541;
         }
      }
      
      public function isInitialized() : Boolean
      {
         return _entries != null;
      }
      
      public function scrollUp() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:IMessageComposer = null;
         if(_SafeStr_4994)
         {
            return false;
         }
         _SafeStr_4643 -= _SafeStr_4776;
         if(_SafeStr_4643 < 0)
         {
            if(_entries[0].rank > 1)
            {
               _loc2_ = Math.max(1,_entries[0].rank - _SafeStr_5541);
               _loc1_ = getMessageComposer(_SafeStr_8364,_loc2_,1);
               _SafeStr_4581.communication.connection.send(_loc1_);
               _SafeStr_4994 = true;
               return false;
            }
            _SafeStr_4643 = 0;
         }
         return true;
      }
      
      protected function getMessageComposer(param1:int, param2:int, param3:int) : IMessageComposer
      {
         return new Game2GetFriendsLeaderboardComposer(param1,param2,param3,_SafeStr_4776,_SafeStr_5541);
      }
      
      public function scrollDown() : Boolean
      {
         var _loc2_:int = 0;
         var _loc1_:IMessageComposer = null;
         if(_SafeStr_4994)
         {
            return false;
         }
         _SafeStr_4643 += _SafeStr_4776;
         if(_SafeStr_4643 + _SafeStr_4776 >= _entries.length)
         {
            if(_entries[_entries.length - 1].rank < _SafeStr_6380)
            {
               _loc2_ = _entries[_entries.length - 1].rank + 1;
               _loc1_ = getMessageComposer(_SafeStr_8364,_loc2_,0);
               _SafeStr_4581.communication.connection.send(_loc1_);
               _SafeStr_4994 = true;
               return false;
            }
         }
         return true;
      }
      
      public function revertToDefaultView(param1:int) : void
      {
         disposeTable();
         var _loc2_:IMessageComposer = getMessageComposer(param1,-1,0);
         _SafeStr_4581.communication.connection.send(_loc2_);
         _SafeStr_4994 = true;
         _SafeStr_8364 = param1;
      }
      
      public function getVisibleEntries() : Array
      {
         var _loc2_:int = 0;
         var _loc1_:Array = [];
         if(!_entries)
         {
            return _loc1_;
         }
         var _loc3_:int = Math.min(_entries.length,_SafeStr_4643 + _SafeStr_4776);
         _loc2_ = _SafeStr_4643;
         while(_loc2_ < _loc3_)
         {
            _loc1_.push(_entries[_loc2_]);
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function canScrollUp() : Boolean
      {
         if(_SafeStr_4994 || !_entries || _entries.length == 0)
         {
            return false;
         }
         if(_entries[0].rank == 1 && _SafeStr_4643 <= 0)
         {
            return false;
         }
         return true;
      }
      
      public function canScrollDown() : Boolean
      {
         if(_SafeStr_4994 || !_entries || _entries.length == 0)
         {
            return false;
         }
         if(_entries[_entries.length - 1].rank >= _SafeStr_6380 && _SafeStr_4643 + _SafeStr_4776 >= _entries.length)
         {
            return false;
         }
         return true;
      }
      
      public function get viewSize() : int
      {
         return _SafeStr_4776;
      }
      
      public function get favouriteGroupId() : int
      {
         return _SafeStr_7524;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4320 = "_-t1I"
 * @identifier _SafePkg_2403 = "_-T3"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_4581 = "_-S1W"
 * @identifier _SafeStr_4643 = "_-y1y"
 * @identifier _SafeStr_4776 = "_-a1h"
 * @identifier _SafeStr_4994 = "_-21a"
 * @identifier _SafeStr_5541 = "_-Pj"
 * @identifier _SafeStr_6380 = "_-017"
 * @identifier _SafeStr_7524 = "_-YS"
 * @identifier _SafeStr_8364 = "_-l1h"
 * @identifier _SafeStr_8762 = "_-jP"
 * @identifier _SafeStr_11506 = "_-A22"
 */
