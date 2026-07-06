package com.sulake.habbo.game.snowwar.arena
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar._SafeCls_2604;
   
   public class SynchronizedGameArena implements _SafeCls_47
   {
      
      private var _SafeStr_4581:SnowWarEngine;
      
      private var _SafeStr_5325:Array;
      
      protected var _SafeStr_4958:int;
      
      private var _SafeStr_5083:int;
      
      private var _SafeStr_10327:int = 1;
      
      private var _SafeStr_8207:_SafeCls_2603;
      
      private var _SafeStr_6366:_SafeCls_3121;
      
      private var _checkSums:_SafeCls_481;
      
      private var _SafeStr_5769:Boolean = false;
      
      private var _SafeStr_8345:Boolean = false;
      
      private var _numberOfTeams:int;
      
      private var _teamScores:Array;
      
      public function SynchronizedGameArena()
      {
         super();
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
         _SafeStr_4581 = null;
         _SafeStr_5325 = null;
         _SafeStr_8207 = null;
         if(_SafeStr_6366 != null)
         {
            _SafeStr_6366.dispose();
            _SafeStr_6366 = null;
         }
         _checkSums = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function initialize(param1:SnowWarEngine, param2:int) : void
      {
         _SafeStr_4581 = param1;
         _SafeStr_8207 = new _SafeCls_2604();
         _checkSums = new _SafeCls_481();
         _SafeStr_5325 = [];
         _numberOfTeams = param2;
         _SafeStr_4958 = 0;
         _SafeStr_5083 = 0;
         _SafeStr_5325[_SafeStr_4958] = initEmptyEventQueue();
         _checkSums = new _SafeCls_481();
         resetTeamScores();
      }
      
      public function get gameEngine() : SnowWarEngine
      {
         return _SafeStr_4581;
      }
      
      public function pulse() : void
      {
         gamePulse();
      }
      
      public function gamePulse() : void
      {
         var _loc1_:Array = null;
         var _loc4_:ISynchronizedGameEvent = null;
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log("Turn " + _SafeStr_4958 + " subturn " + (_SafeStr_5083 + 1) + "/" + getNumberOfSubTurns());
         }
         var _loc3_:_SafeCls_2603 = _SafeCls_2603(getCurrentStage());
         var _loc2_:Array = _SafeStr_5325[_SafeStr_4958];
         if(_loc2_)
         {
            _loc1_ = _loc2_[_SafeStr_5083];
            while(_loc1_.length > 0)
            {
               _loc4_ = _loc1_.shift() as ISynchronizedGameEvent;
               if(HabboGamesCom.logEnabled)
               {
                  HabboGamesCom.log("GameInstance::gameTurn: applying event " + _loc4_ + " turn " + _SafeStr_4958 + " subturn " + (_SafeStr_5083 + 1) + "/" + getNumberOfSubTurns());
               }
               _loc4_.apply(_loc3_);
            }
         }
         if(!_SafeStr_8345)
         {
            _loc3_.subturn();
         }
         if(_SafeStr_5083 >= getNumberOfSubTurns() - 1)
         {
            if(_SafeStr_4958 % _SafeStr_10327 == 0)
            {
               _checkSums[_SafeStr_4958] = getCurrentStage().calculateChecksum(_SafeStr_4958);
            }
            _SafeStr_4958 = _SafeStr_4958 + 1;
            _SafeStr_8345 = false;
            if(HabboGamesCom.logEnabled)
            {
               HabboGamesCom.log("Turn:" + _SafeStr_4958);
            }
         }
         _SafeStr_5083 = _SafeStr_5083 + 1;
         if(_SafeStr_5083 >= getNumberOfSubTurns())
         {
            _SafeStr_5083 = 0;
         }
      }
      
      public function addGameEvent(param1:int, param2:int, param3:ISynchronizedGameEvent) : void
      {
         var _loc4_:Array = _SafeStr_5325[param1];
         if(_loc4_ == null)
         {
            _loc4_ = initEmptyEventQueue();
            _SafeStr_5325[param1] = _loc4_;
         }
         _loc4_[param2].push(param3);
         if(HabboGamesCom.logEnabled)
         {
            HabboGamesCom.log("Add game event: " + param3 + " (subturn/turn): " + param2 + "/" + param1);
         }
      }
      
      public function debugEventQueue() : void
      {
         var _loc5_:int = 0;
         var _loc1_:Array = null;
         var _loc6_:int = 0;
         var _loc4_:Array = null;
         var _loc2_:String = "";
         _loc5_ = 0;
         while(_loc5_ < _SafeStr_5325.length)
         {
            _loc1_ = _SafeStr_5325[_loc5_];
            if(_loc1_ != null)
            {
               _loc6_ = 0;
               while(_loc6_ < getNumberOfSubTurns())
               {
                  _loc4_ = _loc1_[_loc6_];
                  if(_loc4_.length != 0)
                  {
                     _loc2_ += _loc5_ + " (" + _loc6_ + ") : ";
                     for each(var _loc3_ in _loc4_)
                     {
                        _loc2_ += _loc3_;
                     }
                     _loc2_ += "\n";
                  }
                  _loc6_++;
               }
            }
            _loc5_++;
         }
         HabboGamesCom.log(_loc2_);
      }
      
      public function getNumberOfSubTurns() : int
      {
         return this.getExtension().getNumberOfSubTurns();
      }
      
      public function getTurnNumber() : int
      {
         return _SafeStr_4958;
      }
      
      public function get subturn() : int
      {
         return _SafeStr_5083;
      }
      
      public function getCurrentStage() : _SafeCls_2603
      {
         return _SafeStr_8207;
      }
      
      public function getExtension() : _SafeCls_3121
      {
         return _SafeStr_6366;
      }
      
      public function setExtension(param1:_SafeCls_3121) : void
      {
         _SafeStr_6366 = param1;
         param1.gameArena = this;
      }
      
      public function getCheckSum(param1:int) : int
      {
         return _checkSums[param1];
      }
      
      public function seekToTurn(param1:int, param2:int) : void
      {
         _SafeStr_4958 = param1;
         _SafeStr_5083 = 0;
         _checkSums[param1] = param2;
         _SafeStr_5325 = [];
         _SafeStr_5325[_SafeStr_4958] = initEmptyEventQueue();
         _SafeStr_8345 = true;
      }
      
      private function initEmptyEventQueue() : Array
      {
         var _loc1_:int = 0;
         var _loc2_:Array = [];
         _loc1_ = 0;
         while(_loc1_ < getNumberOfSubTurns())
         {
            _loc2_[_loc1_] = [];
            _loc1_++;
         }
         return _loc2_;
      }
      
      public function get numberOfTeams() : int
      {
         return _numberOfTeams;
      }
      
      private function resetTeamScores() : void
      {
         var _loc1_:int = 0;
         _teamScores = [];
         _loc1_ = 0;
         while(_loc1_ < _numberOfTeams)
         {
            _teamScores[_loc1_] = 0;
            _loc1_++;
         }
      }
      
      public function addTeamScore(param1:int, param2:int) : void
      {
         if(param1 > 0 && param1 <= _numberOfTeams)
         {
            var _loc3_:Number = param1 - 1;
            var _loc4_:Number = _teamScores[_loc3_] + param2;
            _teamScores[_loc3_] = _loc4_;
         }
      }
      
      public function getTeamScores() : Array
      {
         return _teamScores;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeCls_2604 = "_-41J"
 * @identifier _SafeCls_3121 = "_-NH"
 * @identifier _SafeStr_4581 = "_-S1W"
 * @identifier _SafeStr_4958 = "_-e1r"
 * @identifier _SafeStr_5083 = "_-EU"
 * @identifier _SafeStr_5325 = "_-l2"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6366 = "_-JU"
 * @identifier _SafeStr_8207 = "_-81G"
 * @identifier _SafeStr_8345 = "_-vE"
 * @identifier _SafeStr_10327 = "_-31Q"
 */
