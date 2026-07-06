package com.sulake.habbo.game.snowwar
{
   import _SafePkg_2386.*;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_3158.*;
   import _SafePkg_2093.*;
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.*;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.game.HabboGameManager;
   import com.sulake.habbo.game.events.GameChatEvent;
   import com.sulake.habbo.game.snowwar.arena.ISynchronizedGameEvent;
   import com.sulake.habbo.game.snowwar.arena.SynchronizedGameArena;
   import com.sulake.habbo.game.snowwar.arena._SafeCls_2603;
   import com.sulake.habbo.game.snowwar.events.NewMoveTargetEvent;
   import com.sulake.habbo.game.snowwar.gameobjects.HumanGameObject;
   import com.sulake.habbo.game.snowwar.leaderboard.LeaderboardViewController;
   import com.sulake.habbo.game.snowwar.ui.GameArenaView;
   import com.sulake.habbo.game.snowwar.ui.GameEndingViewController;
   import com.sulake.habbo.game.snowwar.ui.GameLoadingViewController;
   import com.sulake.habbo.game.snowwar.ui.GameLobbyWindowCtrl;
   import com.sulake.habbo.game.snowwar.ui.GamesMainViewController;
   import com.sulake.habbo.game.snowwar.utils.Location3D;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import com.sulake.habbo.groups._SafeCls_92;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.room.events.RoomObjectTileMouseEvent;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.ui.IRoomUI;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboFriendList;
   import com.sulake.iid.IIDHabboGroupsManager;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboRoomUI;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.events.Event;
   
   public class SnowWarEngine extends _SafeCls_50 implements _SafeCls_64
   {
      
      private static const GHOST_CHECKSUM_TURNS_TO_CHECK:int = 3;
      
      public static const GET_SNOWWAR_TOKENS:String = "GET_SNOWWAR_TOKENS";
      
      public static const GET_SNOWWAR_TOKENS2:String = "GET_SNOWWAR_TOKENS2";
      
      public static const GET_SNOWWAR_TOKENS3:String = "GET_SNOWWAR_TOKENS3";
      
      public static const STATE_INACTIVE:int = 0;
      
      public static const STATE_GAME_STARTING:int = 1;
      
      public static const STATE_STAGE_LOADING:int = 2;
      
      public static const STATE_STAGE_STARTING:int = 3;
      
      public static const STATE_STAGE_RUNNING:int = 4;
      
      public static const STATE_STAGE_ENDING:int = 5;
      
      public static const STATE_GAME_OVER:int = 6;
      
      public static const STATE_REJOIN_GAME:int = 7;
      
      private static var _soundManager:_SafeCls_95;
      
      private var _gameManager:HabboGameManager;
      
      private var _communication:_SafeCls_73;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_5128:_SafeCls_49;
      
      private var _localization:_SafeCls_85;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _avatarManager:_SafeCls_581;
      
      private var _SafeStr_6331:_SafeCls_92;
      
      private var _roomEngine:IRoomEngine;
      
      private var _roomUI:IRoomUI;
      
      private var _catalog:IHabboCatalog;
      
      private var _incomingMessages:_SafeCls_1951;
      
      private var _habboHelp:IHabboHelp;
      
      private var _friendList:_SafeCls_66;
      
      private var _SafeStr_4646:SynchronizedGameArena;
      
      private var _SafeStr_4668:GameArenaView;
      
      private var _timeSinceLastUpdate:int;
      
      private var _SafeStr_4601:int = 0;
      
      private var _SafeStr_5478:_SafeCls_1785;
      
      private var _SafeStr_6156:int;
      
      private var _players:_SafeCls_481;
      
      private var _SafeStr_5014:int = 0;
      
      private var _SafeStr_5866:int = 0;
      
      private var _SafeStr_7398:int = 0;
      
      private var _serverChecksums:_SafeCls_481;
      
      private var _SafeStr_8280:Boolean = false;
      
      private var _SafeStr_5805:GameLoadingViewController;
      
      private var _SafeStr_4613:GameEndingViewController;
      
      private var _SafeStr_5096:GamesMainViewController;
      
      private var _SafeStr_6247:LeaderboardViewController;
      
      private var _SafeStr_6104:Boolean = false;
      
      private var _SafeStr_8864:Boolean = false;
      
      private var _SafeStr_9676:Boolean = false;
      
      private var _SafeStr_8274:Boolean = false;
      
      private var _stageLength:int;
      
      private var _SafeStr_5007:Boolean = false;
      
      private var _hasUnlimitedGames:Boolean = false;
      
      private var _SafeStr_8462:int = 0;
      
      private var _roomBeforeGame:int = -1;
      
      private var _SafeStr_9061:int = -1;
      
      private var _SafeStr_9149:Boolean = false;
      
      public function SnowWarEngine(param1:HabboGameManager, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _gameManager = param1;
         queueInterface(new IIDHabboWindowManager(),onWindowManagerReady);
         queueInterface(new IIDHabboCommunicationManager(),onHabboCommunicationReady);
         queueInterface(new IIDHabboConfigurationManager(),onConfigurationReady);
         queueInterface(new IIDHabboLocalizationManager(),onLocalizationReady);
         queueInterface(new IIDHabboRoomSessionManager(),onRoomSessionManagerReady);
         queueInterface(new IIDSessionDataManager(),onSessionDataManagerReady);
         queueInterface(new IIDAvatarRenderManager(),onAvatarRenderedReady);
         queueInterface(new IIDRoomEngine(),onRoomEngineReady);
         queueInterface(new IIDHabboSoundManager(),onSoundManagerReady);
         queueInterface(new IIDHabboRoomUI(),onRoomUIReady);
         queueInterface(new IIDHabboCatalog(),onCatalogReady);
         queueInterface(new IIDHabboHelp(),onHabboHelpReady);
         queueInterface(new IIDHabboFriendList(),onFriendListReady);
         queueInterface(new IIDHabboGroupsManager(),onGroupsManagerReady);
         HabboGamesCom.log("SnowWarEngine initialized: " + param4);
         _SafeStr_5096 = new GamesMainViewController(this);
      }
      
      public static function playSound(param1:String, param2:int = 0) : void
      {
         if(_soundManager != null)
         {
            _soundManager.playSound(param1,param2);
         }
      }
      
      public static function stopSound(param1:String) : void
      {
         if(_soundManager != null)
         {
            _soundManager.stopSound(param1);
         }
      }
      
      public function get gameCenterEnabled() : Boolean
      {
         return _gameManager.gameCenterEnabled;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get communication() : _SafeCls_73
      {
         return _communication;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      public function get config() : _SafeCls_49
      {
         return _SafeStr_5128;
      }
      
      public function get avatarManager() : _SafeCls_581
      {
         return _avatarManager;
      }
      
      public function get groupsManager() : _SafeCls_92
      {
         return _SafeStr_6331;
      }
      
      public function get roomUI() : IRoomUI
      {
         return _roomUI;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get friendList() : _SafeCls_66
      {
         return _friendList;
      }
      
      public function get gameArena() : SynchronizedGameArena
      {
         return _SafeStr_4646;
      }
      
      public function get currentSubTurn() : int
      {
         return _SafeStr_5014;
      }
      
      public function get stageLength() : int
      {
         return _stageLength;
      }
      
      public function get roomBeforeGame() : int
      {
         return _roomBeforeGame;
      }
      
      public function get isGhostEnabled() : Boolean
      {
         return _SafeStr_6104;
      }
      
      public function get isGhostVisualizationEnabled() : Boolean
      {
         return _SafeStr_8864;
      }
      
      public function getArenaName(param1:GameLobbyData) : String
      {
         var _loc2_:String = "snowwar.field.name." + param1.fieldType;
         return localization.getLocalization(_loc2_,_loc2_);
      }
      
      override public function dispose() : void
      {
         if(_communication)
         {
            _communication.release(new IIDHabboCommunicationManager());
            _communication = null;
         }
         if(_windowManager)
         {
            _windowManager.release(new IIDHabboWindowManager());
            _windowManager = null;
         }
         if(_SafeStr_5128)
         {
            _SafeStr_5128.release(new IIDHabboConfigurationManager());
            _SafeStr_5128 = null;
         }
         if(_localization)
         {
            _localization.release(new IIDHabboLocalizationManager());
            _localization = null;
         }
         if(_roomSessionManager)
         {
            _roomSessionManager.release(new IIDHabboRoomSessionManager());
            _roomSessionManager = null;
         }
         if(_sessionDataManager != null)
         {
            _sessionDataManager.release(new IIDSessionDataManager());
            _sessionDataManager = null;
         }
         if(_roomEngine != null)
         {
            _roomEngine.events.removeEventListener("REE_OBJECTS_INITIALIZED",onRoomObjectsInitialized);
            _roomEngine.release(new IIDRoomEngine());
            _roomEngine = null;
         }
         if(_soundManager != null)
         {
            _soundManager.release(new IIDHabboSoundManager());
            _soundManager = null;
         }
         if(_habboHelp != null)
         {
            _habboHelp.release(new IIDHabboHelp());
            _habboHelp = null;
         }
         if(_avatarManager != null)
         {
            _avatarManager.release(new IIDAvatarRenderManager());
            _avatarManager = null;
         }
         if(_SafeStr_6331 != null)
         {
            _SafeStr_6331.release(new IIDHabboGroupsManager());
            _SafeStr_6331 = null;
         }
         if(_roomUI != null)
         {
            _roomUI.release(new IIDHabboRoomUI());
            _roomUI = null;
         }
         if(_catalog != null)
         {
            _catalog.release(new IIDHabboCatalog());
            _catalog = null;
         }
         if(_friendList != null)
         {
            _friendList.release(new IIDHabboFriendList());
            _friendList = null;
         }
         if(_SafeStr_5478 != null)
         {
            _SafeStr_5478.dispose();
            _SafeStr_5478 = null;
         }
         if(_SafeStr_4613)
         {
            _SafeStr_4613.dispose();
            _SafeStr_4613 = null;
         }
         disposeLoadingView();
         if(_SafeStr_4646 != null)
         {
            _SafeStr_4646.dispose();
            _SafeStr_4646 = null;
         }
         if(_SafeStr_4668 != null)
         {
            _SafeStr_4668.dispose();
            _SafeStr_4668 = null;
         }
         if(_SafeStr_5096)
         {
            _SafeStr_5096.dispose();
            _SafeStr_5096 = null;
         }
         if(_incomingMessages)
         {
            _incomingMessages.dispose();
            _incomingMessages = null;
         }
         if(_SafeStr_6247)
         {
            _SafeStr_6247.dispose();
            _SafeStr_6247 = null;
         }
         super.dispose();
      }
      
      private function onWindowManagerReady(param1:IID, param2:IUnknown) : void
      {
         _windowManager = param2 as _SafeCls_63;
         WindowUtils.init(assets,_windowManager);
      }
      
      private function onHabboCommunicationReady(param1:IID, param2:IUnknown) : void
      {
         _communication = param2 as _SafeCls_73;
         _incomingMessages = new _SafeCls_1951(this);
      }
      
      private function onConfigurationReady(param1:IID, param2:IUnknown) : void
      {
         _SafeStr_5128 = param2 as _SafeCls_49;
         _SafeStr_6104 = _SafeStr_5128.getBoolean("snowwar.ghost.enabled");
         if(_SafeStr_6104)
         {
            _SafeStr_8864 = _SafeStr_5128.getBoolean("snowwar.ghost.visualization.enabled");
            _SafeStr_9676 = _SafeStr_5128.getBoolean("snowwar.ghost.immediate.enabled");
         }
         HabboGamesCom.logEnabled = _SafeStr_5128.getBoolean("snowwar.log.enabled");
      }
      
      private function onLocalizationReady(param1:IID, param2:IUnknown) : void
      {
         _localization = param2 as _SafeCls_85;
      }
      
      private function onSessionDataManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _sessionDataManager = param2 as ISessionDataManager;
      }
      
      private function onRoomSessionManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _roomSessionManager = param2 as IRoomSessionManager;
      }
      
      private function onAvatarRenderedReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _avatarManager = param2 as _SafeCls_581;
         _avatarManager.events.addEventListener("AVATAR_RENDER_READY",onAvatarReady);
      }
      
      private function onGroupsManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_6331 = param2 as _SafeCls_92;
      }
      
      private function onAvatarReady(param1:Event) : void
      {
         var _loc3_:XmlAsset = null;
         var _loc2_:Boolean = (context.assets as AssetLibraryCollection).hasAssetLibrary(assets.name);
         if(!_loc2_)
         {
            HabboGamesCom.log(assets.manifest);
            (context.assets as AssetLibraryCollection).addAssetLibrary(assets);
            _loc3_ = assets.getAssetByName("figure") as XmlAsset;
            _avatarManager.injectFigureData(_loc3_.content as XML);
            _avatarManager.resetAssetManager();
         }
      }
      
      private function onRoomEngineReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _roomEngine = param2 as IRoomEngine;
         _roomEngine.events.addEventListener("REE_OBJECTS_INITIALIZED",onRoomObjectsInitialized);
      }
      
      private function onRoomObjectsInitialized(param1:RoomEngineEvent) : void
      {
         if(_SafeStr_4646)
         {
            send(new Game2LoadStageReadyMessageComposer(100));
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         if(_communication)
         {
            _communication.connection.send(param1);
         }
      }
      
      private function onSoundManagerReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _soundManager = _SafeCls_95(param2);
      }
      
      private function onRoomUIReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _roomUI = param2 as IRoomUI;
      }
      
      private function onCatalogReady(param1:IID = null, param2:IUnknown = null) : void
      {
         _catalog = param2 as IHabboCatalog;
      }
      
      public function showGamesMainView() : void
      {
         _SafeStr_5096.toggleVisibility();
      }
      
      private function onHabboHelpReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _habboHelp = param2 as IHabboHelp;
      }
      
      private function onFriendListReady(param1:IID = null, param2:IUnknown = null) : void
      {
         if(disposed)
         {
            return;
         }
         _friendList = param2 as _SafeCls_66;
      }
      
      public function onGameDirectoryAvailable(param1:Boolean) : void
      {
         if(param1)
         {
            showGamesMainView();
         }
      }
      
      public function initArena(param1:int, param2:int, param3:int, param4:Array) : void
      {
         if(!_SafeStr_4646)
         {
            _SafeStr_4646 = new SynchronizedGameArena();
            _SafeStr_4646.setExtension(new _SafeCls_3122());
            _SafeStr_4646.initialize(this,param3);
            _SafeStr_4668 = new GameArenaView(this);
            _roomSessionManager.disposeSession(-1,false);
            _roomSessionManager.startGameSession();
            registerUpdateReceiver(this,1);
            _timeSinceLastUpdate = 0;
            _SafeStr_5014 = 0;
            _SafeStr_5866 = 0;
         }
      }
      
      public function startServerGame(param1:String) : void
      {
         initGameDirectoryConnection();
         send(new _SafeCls_2092(param1));
      }
      
      public function initGameDirectoryConnection() : void
      {
         send(new Game2CheckGameDirectoryStatusMessageComposer());
      }
      
      public function startQuickServerGame() : void
      {
         send(new _SafeCls_2129());
      }
      
      private function getCurrentStage() : _SafeCls_2604
      {
         if(!_SafeStr_4646)
         {
            return null;
         }
         return _SafeStr_4646.getCurrentStage() as _SafeCls_2604;
      }
      
      public function getCurrentPlayer() : HumanGameObject
      {
         return getPlayer(_SafeStr_6156);
      }
      
      public function getPlayer(param1:int) : HumanGameObject
      {
         var _loc2_:_SafeCls_2603 = getCurrentStage();
         if(!_loc2_)
         {
            return null;
         }
         return _loc2_.getGameObject(param1) as HumanGameObject;
      }
      
      public function handleClickOnTile(param1:RoomObjectTileMouseEvent) : void
      {
         if(_SafeStr_4601 != 4)
         {
            return;
         }
         var _loc2_:int = _SafeCls_3057.getClickTypeOnTile(param1.altKey,param1.shiftKey);
         if(_loc2_ == 0)
         {
            moveOwnAvatarTo(param1.tileXAsInt,param1.tileYAsInt);
         }
         else
         {
            throwSnowballAt(param1.tileXAsInt,param1.tileYAsInt,getTrajectoryFromClickType(_loc2_));
         }
      }
      
      public function handleClickOnHuman(param1:int, param2:Boolean, param3:Boolean) : void
      {
         var _loc7_:HumanGameObject = null;
         var _loc4_:HumanGameObject = null;
         var _loc6_:int = 0;
         if(_SafeStr_4601 != 4)
         {
            return;
         }
         var _loc5_:HumanGameObject = getGhostPlayer();
         if(param1 == _SafeStr_6156 || _SafeStr_6104 && _loc5_ && param1 == _loc5_.gameObjectId)
         {
            if(makeSnowball() && _SafeStr_4668)
            {
               _SafeStr_4668.startWaitingForSnowball();
            }
         }
         else
         {
            _loc7_ = getCurrentPlayer();
            _loc4_ = getPlayer(param1);
            if(_loc7_ && _loc4_ && _loc7_.team != _loc4_.team)
            {
               _loc6_ = _SafeCls_3057.getClickTypeOnOpponent(param2,param3);
               throwSnowballAtHuman(param1,getTrajectoryFromClickType(_loc6_));
            }
         }
      }
      
      public function handleMouseOverOnHuman(param1:int, param2:Boolean, param3:Boolean) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:HumanGameObject = getPlayer(param1);
         if(!_loc6_)
         {
            return;
         }
         if(_SafeStr_5128.getBoolean("snowstorm.settings.show_user_names"))
         {
            _loc4_ = _loc6_.team == 1 ? 4281310921 : 4290988872;
            _loc5_ = 500;
            _roomUI.showGamePlayerName(_loc6_.gameObjectId,_loc6_.name,_loc4_,_loc5_);
         }
         if(_SafeStr_4601 == 4)
         {
            _SafeStr_4668.updateTileCursor(_loc6_.team);
         }
      }
      
      public function moveOwnAvatarTo(param1:int, param2:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_2604 = null;
         if(_SafeStr_4601 != 4)
         {
            return;
         }
         var _loc4_:HumanGameObject = getCurrentPlayer();
         if(_loc4_)
         {
            _loc6_ = param1 * 3200;
            _loc5_ = param2 * 3200;
            _loc3_ = getCurrentStage();
            if(_loc3_)
            {
               send(new Game2SetUserMoveTargetMessageComposer(_loc6_,_loc5_,_SafeStr_4646.getTurnNumber(),_SafeStr_4646.subturn));
               walkGhost(_loc4_,_loc6_,_loc5_);
            }
         }
      }
      
      public function getGhostPlayer() : HumanGameObject
      {
         var _loc1_:HumanGameObject = getCurrentPlayer();
         if(_loc1_)
         {
            return getPlayer(_loc1_.ghostObjectId);
         }
         return null;
      }
      
      private function throwSnowballAtHuman(param1:int, param2:int) : void
      {
         var _loc3_:HumanGameObject = getCurrentPlayer();
         if(_loc3_ && _loc3_.canThrowSnowballs())
         {
            send(new Game2ThrowSnowballAtHumanMessageComposer(param1,param2,_SafeStr_4646.getTurnNumber(),_SafeStr_4646.subturn));
            stopGhost();
         }
      }
      
      private function throwSnowballAt(param1:int, param2:int, param3:int) : void
      {
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         var _loc4_:HumanGameObject = getCurrentPlayer();
         if(_loc4_ && _loc4_.canThrowSnowballs())
         {
            _loc6_ = param1 * 3200;
            _loc5_ = param2 * 3200;
            send(new Game2ThrowSnowballAtPositionMessageComposer(_loc6_,_loc5_,param3,_SafeStr_4646.getTurnNumber(),_SafeStr_4646.subturn));
            stopGhost();
         }
      }
      
      private function getTrajectoryFromClickType(param1:int) : int
      {
         var _loc2_:int = 0;
         switch(param1 - 1)
         {
            case 0:
               _loc2_ = 0;
               break;
            case 1:
               _loc2_ = 2;
               break;
            case 2:
               _loc2_ = 1;
               break;
            default:
               _loc2_ = 3;
         }
         return _loc2_;
      }
      
      public function makeSnowball() : Boolean
      {
         if(_SafeStr_4601 != 4)
         {
            return false;
         }
         var _loc1_:HumanGameObject = getCurrentPlayer();
         if(_loc1_ && _loc1_.canMakeSnowballs())
         {
            send(new Game2MakeSnowballMessageComposer(_SafeStr_4646.getTurnNumber(),_SafeStr_4646.subturn));
            stopGhost();
            return true;
         }
         return false;
      }
      
      private function walkGhost(param1:HumanGameObject, param2:int, param3:int) : void
      {
         var _loc6_:Boolean = false;
         var _loc4_:HumanGameObject = null;
         var _loc5_:ISynchronizedGameEvent = null;
         if(_SafeStr_6104)
         {
            _loc6_ = param1 && param1.posture != "swdieback" && param1.posture != "swdiefront";
            _loc4_ = getGhostPlayer();
            if(_loc4_ && _loc6_)
            {
               _loc5_ = new NewMoveTargetEvent(_loc4_,param2,param3);
               if(_SafeStr_9676)
               {
                  _loc5_.apply(gameArena.getCurrentStage());
               }
               else
               {
                  gameArena.addGameEvent(gameArena.getTurnNumber(),gameArena.subturn,_loc5_);
               }
            }
         }
      }
      
      private function stopGhost() : void
      {
         var _loc1_:HumanGameObject = null;
         if(_SafeStr_6104)
         {
            _loc1_ = getGhostPlayer();
            if(_loc1_)
            {
               _loc1_.stopMovement();
            }
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc9_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:Boolean = false;
         var _loc10_:Boolean = false;
         var _loc2_:int = 0;
         var _loc4_:* = 0;
         if(!_SafeStr_4646 || !_SafeStr_4601 == 4 || !_SafeStr_4601 == 3)
         {
            return;
         }
         if(_SafeStr_4668 && _SafeStr_4601 == 3)
         {
            _SafeStr_4668.update(param1,_SafeStr_4646.subturn == 0);
         }
         _timeSinceLastUpdate += param1;
         var _loc8_:int = (_SafeStr_4646.getExtension() as _SafeCls_3122).getPulseInterval();
         if(!_SafeStr_8280 && _timeSinceLastUpdate > _loc8_ && _SafeStr_5014 < _SafeStr_5866)
         {
            _SafeStr_4646.pulse();
            _timeSinceLastUpdate -= _loc8_;
            _SafeStr_5014 = _SafeStr_5014 + 1;
            if(_timeSinceLastUpdate > _loc8_)
            {
               _timeSinceLastUpdate = 0;
            }
            _loc9_ = _SafeStr_5866 - currentSubTurn;
            while(_loc9_-- > 3)
            {
               _SafeStr_4646.pulse();
               _SafeStr_5014 = _SafeStr_5014 + 1;
            }
            if(_SafeStr_4668 && _SafeStr_4601 == 4)
            {
               _SafeStr_4668.update(param1,_SafeStr_4646.subturn == 0);
            }
            if(_SafeStr_5014 % _SafeStr_4646.getNumberOfSubTurns() == 0)
            {
               _loc5_ = gameArena.getTurnNumber() - 1;
               _loc6_ = gameArena.getCheckSum(_loc5_);
               _loc7_ = int(_serverChecksums[_loc5_]);
               checkGhostLocation(_loc5_);
               _loc3_ = _loc5_ < _SafeStr_7398 - 3;
               _loc10_ = _loc7_ != _loc6_;
               if(_loc3_ || _loc10_ || _SafeStr_8274)
               {
                  HabboGamesCom.log("Turn: " + [_loc5_,_SafeStr_7398] + " currentSubTurn:" + _SafeStr_5014 + " maxSubTurn:" + _SafeStr_5866 + " serverChecksum:" + _loc7_ + " clientChecksum:" + _loc6_);
                  if(_loc3_)
                  {
                     _loc2_ = 0;
                     _loc4_ = 16711935;
                     HabboGamesCom.log("CLIENT TOO MUCH BEHIND, requesting full status!");
                  }
                  else if(_loc10_)
                  {
                     _loc2_ = 1;
                     _loc4_ = 16711680;
                     HabboGamesCom.log("CHECKSUM MISMATCH, requesting full status!");
                  }
                  else
                  {
                     _loc2_ = -1;
                     _loc4_ = 255;
                     HabboGamesCom.log("ERROR WAS GENERATED! Requesting full status!");
                  }
                  _SafeStr_4668.showChecksumError(_loc4_);
                  requestFullStatus(_loc2_);
                  _SafeStr_8274 = false;
                  _SafeStr_8280 = true;
               }
            }
         }
      }
      
      private function checkGhostLocation(param1:int) : void
      {
         var _loc3_:HumanGameObject = null;
         var _loc6_:Location3D = null;
         var _loc2_:HumanGameObject = null;
         var _loc5_:Boolean = false;
         var _loc4_:int = 0;
         if(_SafeStr_6104)
         {
            _loc3_ = getCurrentPlayer();
            _loc6_ = _loc3_.currentLocation;
            _loc2_ = getGhostPlayer();
            _loc5_ = false;
            _loc4_ = -3;
            while(_loc4_ < 3)
            {
               _loc5_ = _loc2_.isInGhostDistance(param1 + _loc4_,_loc6_);
               if(_loc5_)
               {
                  break;
               }
               _loc4_++;
            }
            _loc2_.removeGhostLocation(param1 - 3);
            if(!_loc5_ && param1 > 3)
            {
               HabboGamesCom.log("GHOST CHECKSUM MISMATCH, checksumTurn:" + param1 + " currentLocation:" + _loc6_);
               _loc2_.reinitGhost(_loc3_);
               _loc2_.addGhostLocation(param1);
               _SafeStr_4668.showChecksumError(65280);
            }
         }
      }
      
      public function nextTurn(param1:int, param2:int, param3:Boolean = false) : void
      {
         _SafeStr_7398 = param1;
         _serverChecksums[_SafeStr_7398] = param2;
         _SafeStr_5866 = (param1 + 1) * gameArena.getNumberOfSubTurns();
         if(param3)
         {
            _SafeStr_5014 = _SafeStr_5866 - gameArena.getNumberOfSubTurns();
            _timeSinceLastUpdate = (gameArena.getExtension() as _SafeCls_3122).getPulseInterval();
            _SafeStr_8280 = false;
            if(_SafeStr_6104)
            {
               getGhostPlayer().addGhostLocation(_SafeStr_7398);
            }
         }
      }
      
      public function requestFullStatus(param1:int) : void
      {
         send(new Game2RequestFullStatusUpdateMessageComposer(param1));
      }
      
      public function alert(param1:String) : void
      {
         removeOldAlert();
         if(!_SafeStr_5478)
         {
            _SafeStr_5478 = _windowManager.alert("SnowWar Alert",param1,0,onAlertClose);
         }
         else
         {
            _SafeStr_5478.summary = param1;
         }
         HabboGamesCom.log("[HabboGameManager.alert] " + param1);
      }
      
      public function disposeLoadingView() : void
      {
         if(_SafeStr_5805)
         {
            _SafeStr_5805.dispose();
            _SafeStr_5805 = null;
         }
      }
      
      public function removeOldAlert() : void
      {
         if(_SafeStr_5478)
         {
            _SafeStr_5478.dispose();
            _SafeStr_5478 = null;
         }
      }
      
      public function generateChecksumMismatch() : void
      {
         if(_SafeStr_4601 != 4)
         {
            return;
         }
         _SafeStr_8274 = true;
      }
      
      private function onAlertClose(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         removeOldAlert();
      }
      
      public function set ownId(param1:int) : void
      {
         _SafeStr_6156 = param1;
      }
      
      public function get ownId() : int
      {
         return _SafeStr_6156;
      }
      
      public function initView() : void
      {
         if(_SafeStr_4668)
         {
            _SafeStr_4668.init();
         }
      }
      
      public function get mainView() : GamesMainViewController
      {
         return _SafeStr_5096;
      }
      
      public function get lobbyView() : GameLobbyWindowCtrl
      {
         if(_SafeStr_5096)
         {
            return _SafeStr_5096.lobbyView;
         }
         return null;
      }
      
      public function stageLoading(param1:int, param2:Array) : void
      {
         if(_SafeStr_5805 != null)
         {
            _SafeStr_4601 = 2;
            _SafeStr_5805.showReadyPlayers(param2);
         }
      }
      
      public function startStage(param1:int) : void
      {
         if(_SafeStr_4668)
         {
            _roomUI.visible = true;
            disposeLoadingView();
            playSound("HBSTG_ig_countdown");
            _SafeStr_4668.initGameUI(param1);
            _SafeStr_4601 = 3;
         }
      }
      
      public function stageRunning(param1:int) : void
      {
         if(param1 > 0)
         {
            _stageLength = param1;
            _SafeStr_4601 = 4;
         }
         else
         {
            _SafeStr_4601 = 5;
         }
         _SafeStr_5014 = 0;
         _SafeStr_5866 = 0;
      }
      
      public function resetGameSession() : void
      {
         _roomEngine.isGameMode = false;
         _SafeStr_4601 = 5;
         removeUpdateReceiver(this);
         if(_SafeStr_4646)
         {
            _SafeStr_4646.dispose();
            _SafeStr_4646 = null;
         }
         stopSound("HBSTG_snowwar_walk");
         send(new Game2GetAccountGameStatusMessageComposer(0));
      }
      
      public function resetRoomSession() : void
      {
         _roomSessionManager.disposeGameSession();
         if(_SafeStr_4668)
         {
            _SafeStr_4668.dispose();
            _SafeStr_4668 = null;
         }
      }
      
      public function gameOver(param1:int, param2:Array, param3:Game2SnowWarGameStats, param4:Game2GameResult) : void
      {
         _SafeStr_4601 = 6;
         _SafeStr_5096.close(false);
         if(_SafeStr_4613)
         {
            _SafeStr_4613.dispose();
            _SafeStr_4613 = null;
         }
         if(_SafeStr_4668)
         {
            _SafeStr_4668.removeGameUI();
         }
         _SafeStr_4613 = new GameEndingViewController(this,param2,param3,param4,param1);
      }
      
      public function gameStarted(param1:GameLobbyData) : void
      {
         _SafeStr_4601 = 1;
         _SafeStr_5007 = false;
         _players = new _SafeCls_481();
         _serverChecksums = new _SafeCls_481();
         for each(var _loc2_ in param1.players)
         {
            _players.add(_loc2_.userId,_loc2_);
         }
         if(_SafeStr_4613)
         {
            _SafeStr_4613.dispose();
            _SafeStr_4613 = null;
         }
         if(!_SafeStr_5805)
         {
            _SafeStr_5805 = new GameLoadingViewController(this);
         }
         _SafeStr_5805.show(param1);
      }
      
      public function rejoinGame(param1:int) : void
      {
         _SafeStr_4601 = _SafeStr_5007 ? 7 : 6;
         _roomBeforeGame = param1;
         if(_SafeStr_4613)
         {
            _SafeStr_4613.changeToWaitState(_SafeStr_5007);
            _SafeStr_5007 = false;
         }
      }
      
      public function playerRematches(param1:int) : void
      {
         if(_SafeStr_4613)
         {
            _SafeStr_4613.playerRematches(param1);
         }
      }
      
      public function startLobbyCounter(param1:int) : void
      {
         if(_SafeStr_4601 == 7 && _SafeStr_4613 != null)
         {
            _SafeStr_4613.startLobbyCountDown(param1);
         }
         else if(lobbyView)
         {
            lobbyView.startCountdown(param1);
         }
      }
      
      public function sendRejoinGame() : void
      {
         _SafeStr_5007 = true;
         send(new Game2PlayAgainMessageComposer());
      }
      
      public function addChatMessage(param1:int, param2:String, param3:Boolean = false) : void
      {
         if(_players == null)
         {
            return;
         }
         var _loc6_:GameLobbyPlayerData = _players.getValue(param1);
         if(_loc6_ == null)
         {
            return;
         }
         var _loc5_:int = _loc6_.teamId == 1 ? -300 : 300;
         var _loc4_:uint = _loc6_.teamId == 1 ? 255 : 16711680;
         _gameManager.events.dispatchEvent(new GameChatEvent("gce_game_chat",param1,param2,_loc5_,_loc4_,_loc6_.figure,_loc6_.gender,_loc6_.name,_loc6_.teamId,param3));
      }
      
      public function stopLobbyCounter() : void
      {
         if(_SafeStr_4601 == 7 && _SafeStr_4613 != null)
         {
            _SafeStr_5007 = true;
            _SafeStr_4613.changeToWaitState(_SafeStr_5007);
         }
         else if(lobbyView)
         {
            lobbyView.stopCountdown();
         }
      }
      
      public function createLobby(param1:GameLobbyData) : void
      {
         var _loc2_:* = null;
         if(_SafeStr_4601 == 6)
         {
            _SafeStr_5007 = true;
         }
         if(_SafeStr_4613 != null && _SafeStr_4601 != 7)
         {
            _SafeStr_4613.changeToWaitState(_SafeStr_5007);
            _SafeStr_4601 = 7;
            _SafeStr_5007 = false;
         }
         if(_SafeStr_4601 == 7 && _SafeStr_4613 != null)
         {
            _SafeStr_4613.changeToLobbyState(param1);
            for each(_loc2_ in param1.players)
            {
               _SafeStr_4613.playerJoined(_loc2_);
            }
         }
         else
         {
            _SafeStr_4601 = 0;
            mainView.openGameLobbyWindow(getArenaName(param1),param1.numberOfTeams,param1.maximumPlayers);
            for each(_loc2_ in param1.players)
            {
               lobbyView.playerJoined(_loc2_);
            }
         }
      }
      
      public function userJoined(param1:GameLobbyPlayerData) : void
      {
         if(_SafeStr_4601 == 7 && _SafeStr_4613 != null)
         {
            _SafeStr_4613.playerJoined(param1);
         }
         else
         {
            _SafeStr_4601 = 0;
            if(lobbyView)
            {
               lobbyView.playerJoined(param1);
            }
         }
      }
      
      public function userLeft(param1:int) : void
      {
         if(_SafeStr_4601 == 7 && _SafeStr_4613 != null)
         {
            _SafeStr_4613.playerLeft(param1);
         }
         else
         {
            _SafeStr_4601 = 0;
            if(lobbyView)
            {
               lobbyView.playerLeft(param1);
            }
         }
      }
      
      public function gamesLeft(param1:int, param2:Boolean, param3:int) : void
      {
         if(param1 == 0)
         {
            _hasUnlimitedGames = param2;
            _SafeStr_8462 = param3;
            if(_SafeStr_4613)
            {
               _SafeStr_4613.updateGamesLeft();
            }
            if(_SafeStr_5096)
            {
               _SafeStr_5096.updateGameStartingStatus();
            }
         }
      }
      
      public function get isGameStarting() : Boolean
      {
         return _SafeStr_4601 == 1 || _SafeStr_4601 == 7;
      }
      
      public function resetSession() : void
      {
         resetGameSession();
         resetRoomSession();
         if(_SafeStr_4613)
         {
            _SafeStr_4613.dispose();
            _SafeStr_4613 = null;
         }
         if(_SafeStr_5096)
         {
            _SafeStr_5096.openMainWindow(false);
         }
      }
      
      public function gameCancelled(param1:Boolean) : void
      {
         resetSession();
         if(param1)
         {
            _gameManager.onSnowWarArenaSessionEnded();
         }
      }
      
      public function get hasUnlimitedGames() : Boolean
      {
         return _hasUnlimitedGames;
      }
      
      public function get freeGamesLeft() : int
      {
         return _SafeStr_8462;
      }
      
      public function stopWaitingForSnowball(param1:int) : void
      {
         if(_SafeStr_4668 != null && param1 == _SafeStr_6156)
         {
            _SafeStr_4668.stopWaitingForSnowball();
         }
      }
      
      public function openGetMoreGames(param1:String) : void
      {
         _catalog.buySnowWarTokensOffer("GET_SNOWWAR_TOKENS");
         logGameEvent(param1);
      }
      
      public function openClubCenter(param1:String) : void
      {
         _catalog.openClubCenter();
         logGameEvent(param1);
      }
      
      public function logGameEvent(param1:String) : void
      {
         send(new _SafeCls_2175("GameFramework","SnowStorm",param1,"",freeGamesLeft));
      }
      
      public function registerHit(param1:HumanGameObject, param2:HumanGameObject) : void
      {
         if(_SafeStr_6156 == param1.gameObjectId)
         {
            _SafeStr_4668.flashOwnScore(false);
         }
         else if(_SafeStr_6156 == param2.gameObjectId)
         {
            _SafeStr_4668.flashOwnScore(true);
         }
      }
      
      public function set gamesPlayed(param1:int) : void
      {
         _SafeStr_9061 = param1;
      }
      
      public function promoteGame() : void
      {
         if(_SafeStr_9149 || _SafeStr_9061 != 0)
         {
            return;
         }
         _SafeStr_9149 = true;
         var _loc2_:Boolean = _SafeStr_5128.getInteger("new.identity",0) > 0;
         var _loc1_:String = _SafeStr_5128.getProperty("new.user.wing");
         if(_loc2_ && _loc1_ != "game")
         {
            return;
         }
         _habboHelp.showWelcomeScreen("HTIE_ICON_GAMES","snowwar.promotion",0,"GAMES");
      }
      
      public function showLeaderboard() : void
      {
         leaderboard.selectedGame = 0;
         leaderboard.showFriendsAllTime();
      }
      
      public function get leaderboard() : LeaderboardViewController
      {
         if(!_SafeStr_6247 && !gameCenterEnabled)
         {
            _SafeStr_6247 = new LeaderboardViewController(this);
         }
         return _SafeStr_6247;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_92 = "_-m0"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_2092 = "_-v1p"
 * @identifier _SafeCls_2129 = "_-H1D"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2603 = "_-32R"
 * @identifier _SafeCls_2604 = "_-41J"
 * @identifier _SafeCls_3057 = "_-CO"
 * @identifier _SafeCls_3122 = "_-uy"
 * @identifier _SafePkg_2093 = "_-gv"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafePkg_2386 = "_-Fi"
 * @identifier _SafePkg_3158 = "_-T1U"
 * @identifier _SafeStr_4601 = "_-G25"
 * @identifier _SafeStr_4613 = "_-X2h"
 * @identifier _SafeStr_4646 = "_-K1L"
 * @identifier _SafeStr_4668 = "_-DM"
 * @identifier _SafeStr_5007 = "_-Gz"
 * @identifier _SafeStr_5014 = "_-J2p"
 * @identifier _SafeStr_5096 = "_-D1c"
 * @identifier _SafeStr_5128 = "_-f1i"
 * @identifier _SafeStr_5478 = "_-8M"
 * @identifier _SafeStr_5805 = "_-t1x"
 * @identifier _SafeStr_5866 = "_-I8"
 * @identifier _SafeStr_6104 = "_-KB"
 * @identifier _SafeStr_6156 = "_-E2e"
 * @identifier _SafeStr_6247 = "_-Vd"
 * @identifier _SafeStr_6331 = "_-A2f"
 * @identifier _SafeStr_7398 = "_-Tj"
 * @identifier _SafeStr_8274 = "_-9B"
 * @identifier _SafeStr_8280 = "_-Hd"
 * @identifier _SafeStr_8462 = "_-N1T"
 * @identifier _SafeStr_8864 = "_-B1N"
 * @identifier _SafeStr_9061 = "_-X2z"
 * @identifier _SafeStr_9149 = "_-6z"
 * @identifier _SafeStr_9676 = "_-RT"
 */
