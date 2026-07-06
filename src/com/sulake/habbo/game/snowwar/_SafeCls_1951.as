package com.sulake.habbo.game.snowwar
{
   import _SafePkg_1731._SafeCls_2180;
   import _SafePkg_4228._SafeCls_4227;
   import _SafePkg_4228._SafeCls_4363;
   import _SafePkg_2421.Game2AccountGameStatusMessageEvent;
   import _SafePkg_2421.Game2GameCancelledMessageEvent;
   import _SafePkg_2421.Game2GameDirectoryStatusMessageEvent;
   import _SafePkg_2421.Game2InArenaQueueMessageEvent;
   import _SafePkg_2421.Game2JoiningGameFailedMessageEvent;
   import _SafePkg_2421.Game2StartCounterMessageEvent;
   import _SafePkg_2421.Game2StartingGameFailedMessageEvent;
   import _SafePkg_2421.Game2StopCounterMessageEvent;
   import _SafePkg_2421.Game2UserBlockedMessageEvent;
   import _SafePkg_2421.Game2UserLeftGameMessageEvent;
   import _SafePkg_2421._SafeCls_3582;
   import _SafePkg_2421._SafeCls_3733;
   import _SafePkg_2421._SafeCls_2712;
   import _SafePkg_2421._SafeCls_3779;
   import _SafePkg_4149.CreateSnowballEventData;
   import _SafePkg_4149.HumanGetsSnowballsFromMachineEventData;
   import _SafePkg_4149.HumanLeftGameEventData;
   import _SafePkg_4149.HumanStartsToMakeASnowballEventData;
   import _SafePkg_4149.HumanThrowsSnowballAtHumanEventData;
   import _SafePkg_4149.HumanThrowsSnowballAtPositionEventData;
   import _SafePkg_4149.MachineCreatesSnowballEventData;
   import _SafePkg_4149.NewMoveTargetEventData;
   import _SafePkg_4149.SnowWarGameEventData;
   import _SafePkg_2462.Game2FriendsLeaderboardEvent;
   import _SafePkg_2462.Game2TotalGroupLeaderboardEvent;
   import _SafePkg_2462.Game2TotalLeaderboardEvent;
   import _SafePkg_2462.Game2WeeklyFriendsLeaderboardEvent;
   import _SafePkg_2462.Game2WeeklyGroupLeaderboardEvent;
   import _SafePkg_2462.Game2WeeklyLeaderboardEvent;
   import _SafePkg_4040.Game2GroupLeaderboardParser;
   import _SafePkg_4040.Game2LeaderboardParser;
   import _SafePkg_4040.Game2WeeklyGroupLeaderboardParser;
   import _SafePkg_4040.Game2WeeklyLeaderboardParser;
   import _SafePkg_2102._SafeCls_2134;
   import _SafePkg_3008._SafeCls_3007;
   import _SafePkg_3008._SafeCls_3607;
   import _SafePkg_2093.Game2GetAccountGameStatusMessageComposer;
   import _SafePkg_2248._SafeCls_2432;
   import _SafePkg_2248._SafeCls_3589;
   import _SafePkg_2248._SafeCls_3114;
   import _SafePkg_2248._SafeCls_2247;
   import _SafePkg_2248._SafeCls_2818;
   import _SafePkg_2248._SafeCls_2489;
   import _SafePkg_2248._SafeCls_3560;
   import _SafePkg_2248._SafeCls_2842;
   import _SafePkg_2248._SafeCls_3066;
   import _SafePkg_2248._SafeCls_3633;
   import _SafePkg_2248._SafeCls_3024;
   import _SafePkg_2248._SafeCls_3340;
   import _SafePkg_2248._SafeCls_3889;
   import _SafePkg_2265._SafeCls_4179;
   import _SafePkg_2265._SafeCls_4160;
   import _SafePkg_2265._SafeCls_4175;
   import _SafePkg_2265._SafeCls_4444;
   import _SafePkg_2265._SafeCls_4448;
   import _SafePkg_2265._SafeCls_4431;
   import _SafePkg_2265._SafeCls_4428;
   import _SafePkg_2265._SafeCls_2264;
   import _SafePkg_2265._SafeCls_4414;
   import _SafePkg_2265._SafeCls_4422;
   import _SafePkg_2265._SafeCls_4092;
   import _SafePkg_2265._SafeCls_4289;
   import _SafePkg_2265._SafeCls_4234;
   import _SafePkg_1721.HumanGameObjectData;
   import _SafePkg_1721.SnowWarGameObjectData;
   import _SafePkg_1721.SnowballGameObjectData;
   import _SafePkg_1721.SnowballMachineGameObjectData;
   import _SafePkg_1721.SnowballPileGameObjectData;
   import _SafePkg_1721.TreeGameObjectData;
   import _SafePkg_4164.Game2AccountGameStatusMessageParser;
   import _SafePkg_4164.Game2GameDirectoryStatusMessageParser;
   import _SafePkg_4164.Game2InArenaQueueMessageParser;
   import _SafePkg_4164.Game2JoiningGameFailedMessageParser;
   import _SafePkg_4164.Game2StartCounterMessageParser;
   import _SafePkg_4164.Game2UserBlockedMessageParser;
   import _SafePkg_4164.Game2UserLeftGameMessageParser;
   import _SafePkg_4164._SafeCls_4412;
   import _SafePkg_4164._SafeCls_4343;
   import _SafePkg_4164._SafeCls_4355;
   import _SafePkg_4164._SafeCls_4302;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.FullGameStatusData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.Game2PlayerData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameLobbyData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameObjectsData;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameStatusData;
   import com.sulake.habbo.game.snowwar.arena.ISynchronizedGameEvent;
   import com.sulake.habbo.game.snowwar.arena.SynchronizedGameArena;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.events.CreateSnowballEvent;
   import com.sulake.habbo.game.snowwar.events.HumanGetsSnowballsFromMachineEvent;
   import com.sulake.habbo.game.snowwar.events.HumanLeftGameEvent;
   import com.sulake.habbo.game.snowwar.events.HumanStartsToMakeASnowballEvent;
   import com.sulake.habbo.game.snowwar.events.HumanThrowsSnowballAtHumanEvent;
   import com.sulake.habbo.game.snowwar.events.HumanThrowsSnowballAtPositionEvent;
   import com.sulake.habbo.game.snowwar.events.MachineCreatesSnowballEvent;
   import com.sulake.habbo.game.snowwar.events.NewMoveTargetEvent;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowBallGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowballGivingGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowballMachineGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.SnowballPileGameObject;
   import com.sulake.habbo.game.snowwar.gameobjects.TreeGameObject;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1951 implements _SafeCls_47
   {
      
      private var _SafeStr_4554:SnowWarEngine;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function _SafeCls_1951(param1:SnowWarEngine)
      {
         super();
         _SafeStr_4554 = param1;
         var _loc2_:_SafeCls_73 = _SafeStr_4554.communication;
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3779(onUserJoined));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3560(onStageEnding));
         _loc2_.addHabboConnectionMessageEvent(new Game2JoiningGameFailedMessageEvent(onJoiningGameFailed));
         _loc2_.addHabboConnectionMessageEvent(new Game2StopCounterMessageEvent(onLobbyCounterStop));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3024(onGameChat));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3007(onFullGameStatus));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3582(onGameStarted));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2712(onGameCreated));
         _loc2_.addHabboConnectionMessageEvent(new Game2StartingGameFailedMessageEvent(onStartingGameFailed));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3633(onRejoinGame));
         _loc2_.addHabboConnectionMessageEvent(new Game2WeeklyGroupLeaderboardEvent(onWeeklyGroupLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2842(onStageStillLoading));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2818(onGameEnding));
         _loc2_.addHabboConnectionMessageEvent(new Game2GameCancelledMessageEvent(onGameCancelled));
         _loc2_.addHabboConnectionMessageEvent(new Game2AccountGameStatusMessageEvent(onAccountGameStatus));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3066(onEnterArenaFailed));
         _loc2_.addHabboConnectionMessageEvent(new Game2InArenaQueueMessageEvent(onInArenaQueue));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3589(onStageRunning));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2134(onRoomEnter));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3889(onArenaEntered));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2180(onSubscriptionStatus));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3114(onEnterArena));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3607(onGameStatus));
         _loc2_.addHabboConnectionMessageEvent(new Game2WeeklyLeaderboardEvent(onWeeklyLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new Game2UserLeftGameMessageEvent(onUserLeft));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2432(onPlayerExitedArena));
         _loc2_.addHabboConnectionMessageEvent(new Game2WeeklyFriendsLeaderboardEvent(onWeeklyFriendsLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new Game2TotalLeaderboardEvent(onTotalLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2247(onStageStarting));
         _loc2_.addHabboConnectionMessageEvent(new Game2GameDirectoryStatusMessageEvent(onGameDirectoryStatus));
         _loc2_.addHabboConnectionMessageEvent(new Game2TotalGroupLeaderboardEvent(onTotalGroupLeaderboard));
         _loc2_.addHabboConnectionMessageEvent(new Game2StartCounterMessageEvent(onLobbyCounterStart));
         _loc2_.addHabboConnectionMessageEvent(new Game2UserBlockedMessageEvent(onPlayerBlockStatusChange));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3340(onPlayerRematches));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_2489(onStageLoad));
         _loc2_.addHabboConnectionMessageEvent(new _SafeCls_3733(onGameLongData));
         _loc2_.addHabboConnectionMessageEvent(new Game2FriendsLeaderboardEvent(onFriendsLeaderboard));
      }
      
      public function dispose() : void
      {
         _SafeStr_4554 = null;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function onEnterArena(param1:_SafeCls_3114) : void
      {
         var _loc3_:_SafeCls_4289 = param1.getParser();
         _SafeStr_4554.initArena(_loc3_.gameType,_loc3_.fieldType,_loc3_.numberOfTeams,_loc3_.players);
         var _loc2_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         var _loc4_:_SafeCls_2603 = _loc2_.getCurrentStage();
         _loc4_.initialize(_SafeStr_4554.gameArena,_loc3_.gameLevel);
         _SafeStr_4554.mainView.close(false);
      }
      
      private function onEnterArenaFailed(param1:_SafeCls_3066) : void
      {
         var _loc2_:_SafeCls_4234 = param1.getParser();
         var _loc3_:String = "snowwar.error.generic";
         switch(_loc2_.reason - 1)
         {
            case 0:
               _loc3_ = "snowwar.error.game_already_started";
         }
         _SafeStr_4554.alert("${" + _loc3_ + "}");
      }
      
      private function onArenaEntered(param1:_SafeCls_3889) : void
      {
         var _loc2_:_SafeCls_4179 = param1.getParser();
         var _loc3_:Game2PlayerData = _loc2_.player;
      }
      
      private function onStageLoad(param1:_SafeCls_2489) : void
      {
         var _loc2_:_SafeCls_4431 = param1.getParser();
         _SafeStr_4554.initView();
      }
      
      private function onStageStillLoading(param1:_SafeCls_2842) : void
      {
         var _loc2_:_SafeCls_4414 = param1.getParser();
         _SafeStr_4554.stageLoading(_loc2_.percentage,_loc2_.finishedPlayers);
      }
      
      private function onStageStarting(param1:_SafeCls_2247) : void
      {
         var _loc3_:_SafeCls_2264 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On stage start: " + _loc3_.countDown);
         var _loc2_:GameObjectsData = _loc3_.gameObjects;
         initializeGameObjects(_loc2_);
         _SafeStr_4554.startStage(_loc3_.countDown);
      }
      
      private function onStageRunning(param1:_SafeCls_3589) : void
      {
         var _loc2_:_SafeCls_4422 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On stage running: " + _loc2_.timeToStageEnd);
         _SafeStr_4554.stageRunning(_loc2_.timeToStageEnd);
      }
      
      private function onStageEnding(param1:_SafeCls_3560) : void
      {
         var _loc2_:_SafeCls_4160 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On stage ending: " + _loc2_.timeToNextState);
         if(_loc2_.timeToNextState == 0)
         {
            _SafeStr_4554.resetGameSession();
         }
      }
      
      private function onGameEnding(param1:_SafeCls_2818) : void
      {
         var _loc2_:_SafeCls_4444 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On game ending: " + _loc2_.timeToNextState);
         _SafeStr_4554.gameOver(_loc2_.timeToNextState,_loc2_.teams,_loc2_.generalStats,_loc2_.gameResult);
      }
      
      private function onPlayerExitedArena(param1:_SafeCls_2432) : void
      {
         var _loc2_:_SafeCls_4092 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On player exited arena. userId:" + _loc2_.userId + " gameObjectId:" + _loc2_.playerGameObjectId);
      }
      
      private function onRejoinGame(param1:_SafeCls_3633) : void
      {
         var _loc2_:_SafeCls_4448 = param1.getParser();
         HabboGamesCom.log("Rejoin game! Room Before game: " + _loc2_.roomBeforeGame);
         _SafeStr_4554.rejoinGame(_loc2_.roomBeforeGame);
      }
      
      private function onPlayerRematches(param1:_SafeCls_3340) : void
      {
         var _loc2_:_SafeCls_4428 = param1.getParser();
         HabboGamesCom.log("User " + _loc2_.userId + " rematches");
         _SafeStr_4554.playerRematches(_loc2_.userId);
      }
      
      private function onGameDirectoryStatus(param1:Game2GameDirectoryStatusMessageEvent) : void
      {
         var _loc2_:Game2GameDirectoryStatusMessageParser = param1.getParser();
         if(_loc2_.status == 0)
         {
            _SafeStr_4554.mainView.changeBlockStatus(_loc2_.blockLength);
            _SafeStr_4554.gamesPlayed = _loc2_.gamesPlayed;
            _SafeStr_4554.onGameDirectoryAvailable(true);
            _SafeStr_4554.gamesLeft(0,_loc2_.freeGamesLeft == -1,_loc2_.freeGamesLeft);
         }
         else
         {
            _SafeStr_4554.onGameDirectoryAvailable(false);
            HabboGamesCom.log("Game directory not available, status:" + _loc2_.status);
         }
      }
      
      private function onAccountGameStatus(param1:Game2AccountGameStatusMessageEvent) : void
      {
         var _loc2_:Game2AccountGameStatusMessageParser = param1.getParser();
         HabboGamesCom.log("FREE GAMES LEFT: " + _loc2_.freeGamesLeft + " OR HAS UNLIMITED GAMES: " + _loc2_.hasUnlimitedGames);
         _SafeStr_4554.gamesLeft(_loc2_.gameTypeId,_loc2_.hasUnlimitedGames,_loc2_.freeGamesLeft);
      }
      
      private function onGameCreated(param1:_SafeCls_2712) : void
      {
         var _loc2_:_SafeCls_4355 = param1.getParser();
         var _loc3_:GameLobbyData = _loc2_.gameLobbyData;
         _SafeStr_4554.createLobby(_loc3_);
      }
      
      private function onGameStarted(param1:_SafeCls_3582) : void
      {
         var _loc2_:_SafeCls_4302 = param1.getParser();
         HabboGamesCom.log("Game started!");
         _SafeStr_4554.gameStarted(_loc2_.lobbyData);
      }
      
      private function onLobbyCounterStart(param1:Game2StartCounterMessageEvent) : void
      {
         var _loc2_:Game2StartCounterMessageParser = param1.getParser();
         HabboGamesCom.log("Start Lobby Counter: " + _loc2_.countDownLength);
         _SafeStr_4554.startLobbyCounter(_loc2_.countDownLength);
      }
      
      private function onLobbyCounterStop(param1:Game2StopCounterMessageEvent) : void
      {
         _SafeStr_4554.stopLobbyCounter();
      }
      
      private function onGameCancelled(param1:Game2GameCancelledMessageEvent) : void
      {
         _SafeStr_4554.gameCancelled(false);
      }
      
      private function onInArenaQueue(param1:Game2InArenaQueueMessageEvent) : void
      {
         var _loc2_:Game2InArenaQueueMessageParser = param1.getParser();
         if(_SafeStr_4554.lobbyView)
         {
            _SafeStr_4554.lobbyView.queuePosition = _loc2_.position;
         }
      }
      
      private function onUserJoined(param1:_SafeCls_3779) : void
      {
         var _loc2_:_SafeCls_4412 = param1.getParser();
         _SafeStr_4554.userJoined(_loc2_.user);
      }
      
      private function onUserLeft(param1:Game2UserLeftGameMessageEvent) : void
      {
         var _loc2_:Game2UserLeftGameMessageParser = param1.getParser();
         _SafeStr_4554.userLeft(_loc2_.userId);
      }
      
      private function onGameLongData(param1:_SafeCls_3733) : void
      {
         var _loc2_:_SafeCls_4343 = param1.getParser();
         var _loc3_:GameLobbyData = _loc2_.gameLobbyData;
         HabboGamesCom.log("Long data received: " + [_loc3_.fieldType,_loc3_.numberOfTeams,_loc3_.maximumPlayers]);
         _SafeStr_4554.createLobby(_loc3_);
      }
      
      private function onJoiningGameFailed(param1:Game2JoiningGameFailedMessageEvent) : void
      {
         var _loc2_:Game2JoiningGameFailedMessageParser = param1.getParser();
         var _loc3_:String = "snowwar.error.generic";
         switch(_loc2_.reason - 2)
         {
            case 0:
               _loc3_ = "snowwar.error.duplicate_machineid";
               break;
            case 4:
            case 5:
               _loc3_ = "snowwar.error.has_active_instance";
               break;
            case 6:
               _loc3_ = "snowwar.error.no_free_games_left";
         }
         _SafeStr_4554.alert("${" + _loc3_ + "}");
      }
      
      private function onStartingGameFailed(param1:Game2StartingGameFailedMessageEvent) : void
      {
         _SafeStr_4554.alert("${snowwar.error.generic}");
      }
      
      private function onPlayerBlockStatusChange(param1:Game2UserBlockedMessageEvent) : void
      {
         var _loc2_:Game2UserBlockedMessageParser = param1.getParser();
         _SafeStr_4554.mainView.changeBlockStatus(_loc2_.playerBlockLength);
      }
      
      private function onFullGameStatus(param1:_SafeCls_3007) : void
      {
         var _loc4_:GameStatusData = null;
         var _loc3_:_SafeCls_4363 = param1.getParser();
         var _loc2_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         HabboGamesCom.log("On full game status: ");
         var _loc5_:FullGameStatusData = _loc3_.fullStatus;
         (_loc2_.getCurrentStage() as _SafeCls_2604).resetTiles();
         initializeGameObjects(_loc5_.gameObjects);
         if(_loc2_)
         {
            _loc4_ = _loc5_.gameStatus;
            _loc2_.seekToTurn(_loc4_.turn,_loc4_.checksum);
            handleGameStatus(_loc4_,true);
         }
      }
      
      private function onGameStatus(param1:_SafeCls_3607) : void
      {
         var _loc2_:_SafeCls_4227 = param1.getParser();
         HabboGamesCom.log("[HabbosnowWarEngine] On game status: ");
         handleGameStatus(_loc2_.status);
      }
      
      private function initializeGameObjects(param1:GameObjectsData) : void
      {
         var _loc4_:HumanGameObjectData = null;
         var _loc8_:Boolean = false;
         var _loc16_:HumanGameObject = null;
         var _loc12_:HumanGameObject = null;
         var _loc3_:SnowballGameObjectData = null;
         var _loc11_:SnowBallGameObject = null;
         var _loc13_:HumanGameObject = null;
         var _loc7_:SnowballMachineGameObjectData = null;
         var _loc15_:SnowballMachineGameObject = null;
         var _loc9_:SnowballPileGameObjectData = null;
         var _loc5_:SnowballPileGameObject = null;
         var _loc17_:TreeGameObjectData = null;
         var _loc6_:TreeGameObject = null;
         var _loc10_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         if(!_loc10_)
         {
            return;
         }
         var _loc14_:_SafeCls_2604 = _loc10_.getCurrentStage() as _SafeCls_2604;
         _loc14_.removeAllGameObjects();
         for each(var _loc2_ in param1.gameObjects)
         {
            switch(_loc2_.type - 1)
            {
               case 0:
                  _loc3_ = _loc2_ as SnowballGameObjectData;
                  _loc11_ = new SnowBallGameObject(_loc3_.id);
                  _loc13_ = _loc14_.getGameObject(_loc3_.throwingHuman) as HumanGameObject;
                  _loc11_.initializeFromData(_loc3_,_loc13_);
                  _loc14_.addGameObject(_loc11_.gameObjectId,_loc11_);
                  HabboGamesCom.log("snowball x:" + _loc3_.locationX3D + " y:" + _loc3_.locationY3D);
                  break;
               case 1:
                  _loc17_ = _loc2_ as TreeGameObjectData;
                  _loc6_ = new TreeGameObject(_loc17_,_loc14_);
                  _loc14_.addGameObject(_loc6_.gameObjectId,_loc6_);
                  HabboGamesCom.log("tree id:" + _loc6_.gameObjectId);
                  break;
               case 2:
                  _loc9_ = _loc2_ as SnowballPileGameObjectData;
                  _loc5_ = new SnowballPileGameObject(_loc9_,_loc14_);
                  _loc14_.addGameObject(_loc9_.id,_loc5_);
                  HabboGamesCom.log("pile id:" + _loc9_.id);
                  break;
               case 3:
                  _loc7_ = _loc2_ as SnowballMachineGameObjectData;
                  _loc15_ = new SnowballMachineGameObject(_loc7_,_loc14_);
                  _loc14_.addGameObject(_loc7_.id,_loc15_);
                  HabboGamesCom.log("machine id:" + _loc7_.id);
                  break;
               case 4:
                  _loc4_ = _loc2_ as HumanGameObjectData;
                  _loc8_ = _loc4_.name == _SafeStr_4554.sessionDataManager.userName;
                  if(_loc8_)
                  {
                     _SafeStr_4554.ownId = _loc4_.id;
                  }
                  _loc16_ = new HumanGameObject(_loc14_,_loc4_,false,_SafeStr_4554);
                  _loc14_.addGameObject(_loc16_.gameObjectId,_loc16_);
                  _loc16_.visualizationMode = 0;
                  if(_loc8_ && _SafeStr_4554.isGhostEnabled)
                  {
                     if(_SafeStr_4554.isGhostVisualizationEnabled)
                     {
                        _loc16_.visualizationMode = 1;
                     }
                     else
                     {
                        _loc16_.visualizationMode = 2;
                     }
                     if(_SafeStr_4554.gameArena.getCurrentStage().getGameObject(_loc16_.ghostObjectId) == null)
                     {
                        _loc12_ = new HumanGameObject(_loc14_,_loc4_,true,_SafeStr_4554);
                        _loc12_.gameObjectId = _loc16_.ghostObjectId;
                        _loc14_.addGameObject(_loc12_.gameObjectId,_loc12_);
                     }
                  }
                  HabboGamesCom.log("human id:" + _loc4_.id + " x:" + _loc4_.currentLocationX + " y:" + _loc4_.currentLocationY);
                  break;
               default:
                  HabboGamesCom.log("Unkonwn game-object:" + _loc2_.type);
            }
         }
      }
      
      private function handleGameStatus(param1:GameStatusData, param2:Boolean = false) : void
      {
         var _loc11_:Array = null;
         var _loc7_:ISynchronizedGameEvent = null;
         var _loc6_:ISynchronizedGameEvent = null;
         var _loc3_:_SafeCls_481 = param1.events as _SafeCls_481;
         var _loc4_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         if(!_loc4_)
         {
            return;
         }
         var _loc10_:int = param1.turn;
         for each(var _loc5_ in _loc3_.getKeys())
         {
            _loc11_ = _loc3_.getValue(_loc5_) as Array;
            for each(var _loc9_ in _loc11_)
            {
               switch(_loc9_.id - 1)
               {
                  case 0:
                     _loc7_ = handleHumanLeftGameEvent(_loc9_ as HumanLeftGameEventData);
                     break;
                  case 1:
                     _loc7_ = handleNewMoveTargetEvent(_loc9_ as NewMoveTargetEventData);
                     break;
                  case 2:
                     _loc7_ = handleThrowSnowballAtHuman(_loc9_ as HumanThrowsSnowballAtHumanEventData);
                     _loc6_ = handleGhostThrowSnowballAtHuman(_loc9_ as HumanThrowsSnowballAtHumanEventData);
                     break;
                  case 3:
                     _loc7_ = handleThrowSnowballAtPosition(_loc9_ as HumanThrowsSnowballAtPositionEventData);
                     _loc6_ = handleGhostThrowSnowballAtPosition(_loc9_ as HumanThrowsSnowballAtPositionEventData);
                     break;
                  case 6:
                     _loc7_ = handleHumanStartsToMakeASnowball(_loc9_ as HumanStartsToMakeASnowballEventData);
                     _loc6_ = handleGhostStartsToMakeASnowball(_loc9_ as HumanStartsToMakeASnowballEventData);
                     break;
                  case 7:
                     _loc7_ = handleCreateSnowballEvent(_loc9_ as CreateSnowballEventData);
                     break;
                  case 10:
                     _loc7_ = handleMachineCreatesSnowballEvent(_loc9_ as MachineCreatesSnowballEventData);
                     break;
                  case 11:
                     _loc7_ = handleHumanGetsSnowballFromMachineEvent(_loc9_ as HumanGetsSnowballsFromMachineEventData);
                     break;
                  default:
                     HabboGamesCom.log("Unknown event id " + _loc9_.id);
               }
               if(_loc7_)
               {
                  _loc4_.addGameEvent(_loc10_ + 1,_loc5_,_loc7_);
               }
               if(_loc6_)
               {
                  _loc4_.addGameEvent(_loc10_ + 1,_loc5_,_loc6_);
               }
            }
         }
         var _loc8_:int = param1.checksum;
         _SafeStr_4554.nextTurn(_loc10_,_loc8_,param2);
      }
      
      private function handleHumanGetsSnowballFromMachineEvent(param1:HumanGetsSnowballsFromMachineEventData) : HumanGetsSnowballsFromMachineEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         var _loc3_:_SafeCls_2603 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         var _loc5_:SnowballGivingGameObject = _loc3_.getGameObject(param1.snowBallMachineReference) as SnowballGivingGameObject;
         return new HumanGetsSnowballsFromMachineEvent(_loc4_,_loc5_);
      }
      
      private function handleMachineCreatesSnowballEvent(param1:MachineCreatesSnowballEventData) : MachineCreatesSnowballEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         var _loc3_:_SafeCls_2603 = _loc2_.getCurrentStage();
         var _loc4_:SnowballMachineGameObject = _loc3_.getGameObject(param1.snowBallMachineReference) as SnowballMachineGameObject;
         return new MachineCreatesSnowballEvent(_loc4_);
      }
      
      private function handleThrowSnowballAtPosition(param1:HumanThrowsSnowballAtPositionEventData) : HumanThrowsSnowballAtPositionEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         var _loc3_:_SafeCls_2603 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         return new HumanThrowsSnowballAtPositionEvent(_loc4_,param1.targetX,param1.targetY,param1.trajectory);
      }
      
      private function handleThrowSnowballAtHuman(param1:HumanThrowsSnowballAtHumanEventData) : HumanThrowsSnowballAtHumanEvent
      {
         var _loc3_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         var _loc4_:_SafeCls_2603 = _loc3_.getCurrentStage();
         var _loc5_:HumanGameObject = _loc4_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         var _loc2_:HumanGameObject = _loc4_.getGameObject(param1.targetHumanGameObjectId) as HumanGameObject;
         return new HumanThrowsSnowballAtHumanEvent(_loc5_,_loc2_,param1.trajectory);
      }
      
      private function handleHumanStartsToMakeASnowball(param1:HumanStartsToMakeASnowballEventData) : HumanStartsToMakeASnowballEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         var _loc3_:_SafeCls_2603 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         return new HumanStartsToMakeASnowballEvent(_loc4_);
      }
      
      private function handleCreateSnowballEvent(param1:CreateSnowballEventData) : CreateSnowballEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         var _loc3_:_SafeCls_2603 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         return new CreateSnowballEvent(param1.snowBallGameObjectId,_loc4_,param1.targetX,param1.targetY,param1.trajectory);
      }
      
      private function handleNewMoveTargetEvent(param1:NewMoveTargetEventData) : NewMoveTargetEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         var _loc3_:_SafeCls_2603 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         return new NewMoveTargetEvent(_loc4_,param1.x,param1.y);
      }
      
      private function handleHumanLeftGameEvent(param1:HumanLeftGameEventData) : HumanLeftGameEvent
      {
         var _loc2_:SynchronizedGameArena = _SafeStr_4554.gameArena;
         var _loc3_:_SafeCls_2603 = _loc2_.getCurrentStage();
         var _loc4_:HumanGameObject = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
         return new HumanLeftGameEvent(_loc4_);
      }
      
      private function handleGhostThrowSnowballAtPosition(param1:HumanThrowsSnowballAtPositionEventData) : HumanThrowsSnowballAtPositionEvent
      {
         var _loc2_:SynchronizedGameArena = null;
         var _loc3_:_SafeCls_2603 = null;
         if(_SafeStr_4554.isGhostEnabled)
         {
            _loc2_ = _SafeStr_4554.gameArena;
            _loc3_ = _loc2_.getCurrentStage();
            if(param1.humanGameObjectId == _SafeStr_4554.ownId)
            {
               return new HumanThrowsSnowballAtPositionEvent(_SafeStr_4554.getGhostPlayer(),param1.targetX,param1.targetY,param1.trajectory);
            }
         }
         return null;
      }
      
      private function handleGhostThrowSnowballAtHuman(param1:HumanThrowsSnowballAtHumanEventData) : HumanThrowsSnowballAtHumanEvent
      {
         var _loc3_:SynchronizedGameArena = null;
         var _loc4_:_SafeCls_2603 = null;
         var _loc2_:HumanGameObject = null;
         if(_SafeStr_4554.isGhostEnabled)
         {
            _loc3_ = _SafeStr_4554.gameArena;
            _loc4_ = _loc3_.getCurrentStage();
            _loc2_ = _loc4_.getGameObject(param1.targetHumanGameObjectId) as HumanGameObject;
            if(param1.humanGameObjectId == _SafeStr_4554.ownId)
            {
               return new HumanThrowsSnowballAtHumanEvent(_SafeStr_4554.getGhostPlayer(),_loc2_,param1.trajectory);
            }
         }
         return null;
      }
      
      private function handleGhostStartsToMakeASnowball(param1:HumanStartsToMakeASnowballEventData) : HumanStartsToMakeASnowballEvent
      {
         var _loc2_:SynchronizedGameArena = null;
         var _loc3_:_SafeCls_2603 = null;
         var _loc4_:HumanGameObject = null;
         if(_SafeStr_4554.isGhostEnabled)
         {
            _loc2_ = _SafeStr_4554.gameArena;
            _loc3_ = _loc2_.getCurrentStage();
            _loc4_ = _loc3_.getGameObject(param1.humanGameObjectId) as HumanGameObject;
            if(param1.humanGameObjectId == _SafeStr_4554.ownId)
            {
               return new HumanStartsToMakeASnowballEvent(_SafeStr_4554.getGhostPlayer());
            }
         }
         return null;
      }
      
      private function onGameChat(param1:_SafeCls_3024) : void
      {
         var _loc2_:_SafeCls_4175 = param1.getParser();
         if(_SafeStr_4554 != null)
         {
            _SafeStr_4554.addChatMessage(_loc2_.userId,_loc2_.chatMessage);
         }
      }
      
      private function onSubscriptionStatus(param1:_SafeCls_2180) : void
      {
         if(_SafeStr_4554 != null)
         {
            _SafeStr_4554.send(new Game2GetAccountGameStatusMessageComposer(0));
            if(_SafeStr_4554.mainView.gameLobbyWindowActive)
            {
               return;
            }
            if(!_SafeStr_4554.gameCenterEnabled)
            {
               _SafeStr_4554.mainView.openMainWindow(false);
            }
         }
      }
      
      private function onRoomEnter(param1:_SafeCls_2134) : void
      {
         _SafeStr_4554.promoteGame();
      }
      
      private function onFriendsLeaderboard(param1:Game2FriendsLeaderboardEvent) : void
      {
         var _loc2_:Game2LeaderboardParser = param1.getParser();
         if(_SafeStr_4554.leaderboard)
         {
            _SafeStr_4554.leaderboard.addFriendAllTimeData(_loc2_.leaderboard,_loc2_.totalListSize);
         }
      }
      
      private function onTotalLeaderboard(param1:Game2TotalLeaderboardEvent) : void
      {
         var _loc2_:Game2LeaderboardParser = param1.getParser();
         if(_SafeStr_4554.leaderboard)
         {
            _SafeStr_4554.leaderboard.addAllTimeData(_loc2_.leaderboard,_loc2_.totalListSize);
         }
      }
      
      private function onTotalGroupLeaderboard(param1:Game2TotalGroupLeaderboardEvent) : void
      {
         var _loc2_:Game2GroupLeaderboardParser = param1.getParser();
         if(_SafeStr_4554.leaderboard)
         {
            _SafeStr_4554.leaderboard.addAllTimeGroupData(_loc2_.leaderboard,_loc2_.totalListSize,_loc2_.favouriteGroupId);
         }
      }
      
      private function onWeeklyGroupLeaderboard(param1:Game2WeeklyGroupLeaderboardEvent) : void
      {
         var _loc2_:Game2WeeklyGroupLeaderboardParser = param1.getParser();
         if(_SafeStr_4554.leaderboard)
         {
            _SafeStr_4554.leaderboard.addWeeklyGroupData(_loc2_.year,_loc2_.week,_loc2_.leaderboard,_loc2_.totalListSize,_loc2_.maxOffset,_loc2_.minutesUntilReset,_loc2_.favouriteGroupId);
         }
      }
      
      private function onWeeklyLeaderboard(param1:Game2WeeklyLeaderboardEvent) : void
      {
         var _loc2_:Game2WeeklyLeaderboardParser = param1.getParser();
         if(_SafeStr_4554.leaderboard)
         {
            _SafeStr_4554.leaderboard.addWeeklyData(_loc2_.year,_loc2_.week,_loc2_.leaderboard,_loc2_.totalListSize,_loc2_.maxOffset,_loc2_.minutesUntilReset);
         }
      }
      
      private function onWeeklyFriendsLeaderboard(param1:Game2WeeklyFriendsLeaderboardEvent) : void
      {
         var _loc2_:Game2WeeklyLeaderboardParser = param1.getParser();
         if(_SafeStr_4554.leaderboard)
         {
            _SafeStr_4554.leaderboard.addFriendWeeklyData(_loc2_.year,_loc2_.week,_loc2_.leaderboard,_loc2_.totalListSize,_loc2_.maxOffset,_loc2_.minutesUntilReset);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2180 = "_-ww"
 * @identifier _SafeCls_2247 = "_-61k"
 * @identifier _SafeCls_2264 = "_-U2B"
 * @identifier _SafeCls_2432 = "_-12D"
 * @identifier _SafeCls_2489 = "_-C2b"
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeCls_2604 = "_-41J"
 * @identifier _SafeCls_2712 = "_-5w"
 * @identifier _SafeCls_2818 = "_-Ae"
 * @identifier _SafeCls_2842 = "_-I1p"
 * @identifier _SafeCls_3007 = "_-P7"
 * @identifier _SafeCls_3024 = "_-N1u"
 * @identifier _SafeCls_3066 = "_-I29"
 * @identifier _SafeCls_3114 = "_-427"
 * @identifier _SafeCls_3340 = "_-b10"
 * @identifier _SafeCls_3560 = "_-D1I"
 * @identifier _SafeCls_3582 = "_-21b"
 * @identifier _SafeCls_3589 = "_-12P"
 * @identifier _SafeCls_3607 = "_-T2E"
 * @identifier _SafeCls_3633 = "_-N1F"
 * @identifier _SafeCls_3733 = "_-42z"
 * @identifier _SafeCls_3779 = "_-81m"
 * @identifier _SafeCls_3889 = "_-on"
 * @identifier _SafeCls_4092 = "_-q1N"
 * @identifier _SafeCls_4160 = "_-122"
 * @identifier _SafeCls_4175 = "_-32J"
 * @identifier _SafeCls_4179 = "_-026"
 * @identifier _SafeCls_4227 = "_-2t"
 * @identifier _SafeCls_4234 = "_-vF"
 * @identifier _SafeCls_4289 = "_-u1F"
 * @identifier _SafeCls_4302 = "_-Yn"
 * @identifier _SafeCls_4343 = "_-AX"
 * @identifier _SafeCls_4355 = "_-T2i"
 * @identifier _SafeCls_4363 = "_-D8"
 * @identifier _SafeCls_4412 = "_-32I"
 * @identifier _SafeCls_4414 = "_-V2h"
 * @identifier _SafeCls_4422 = "_-W1I"
 * @identifier _SafeCls_4428 = "_-U1v"
 * @identifier _SafeCls_4431 = "_-D1f"
 * @identifier _SafeCls_4444 = "_-52z"
 * @identifier _SafeCls_4448 = "_-6F"
 * @identifier _SafePkg_1721 = "_-o1H"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_2093 = "_-gv"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2248 = "_-m1H"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafePkg_2421 = "_-K2b"
 * @identifier _SafePkg_2462 = "_-SR"
 * @identifier _SafePkg_3008 = "_-Z1J"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafePkg_4149 = "_-M1n"
 * @identifier _SafePkg_4164 = "_-oV"
 * @identifier _SafePkg_4228 = "_-4O"
 * @identifier _SafeStr_4554 = "_-71"
 * @identifier _SafeStr_5769 = "_-P3"
 */
