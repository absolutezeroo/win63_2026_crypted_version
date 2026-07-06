package com.sulake.habbo.session
{
   import _SafePkg_2260._SafeCls_2259;
   import _SafePkg_2102._SafeCls_2101;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.freeflowchat._SafeCls_70;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.session.handler.AvatarEffectsHandler;
   import com.sulake.habbo.session.handler.BaseHandler;
   import com.sulake.habbo.session.handler.GenericErrorHandler;
   import com.sulake.habbo.session.handler.PetPackageHandler;
   import com.sulake.habbo.session.handler.PollHandler;
   import com.sulake.habbo.session.handler.PresentHandler;
   import com.sulake.habbo.session.handler.RoomChatHandler;
   import com.sulake.habbo.session.handler.RoomDataHandler;
   import com.sulake.habbo.session.handler.RoomDimmerPresetsHandler;
   import com.sulake.habbo.session.handler.RoomPermissionsHandler;
   import com.sulake.habbo.session.handler.RoomSessionHandler;
   import com.sulake.habbo.session.handler.RoomUsersHandler;
   import com.sulake.habbo.session.handler.WordQuizHandler;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.iid.*;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.Vector3d;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.system.System;
   
   public class RoomSessionManager extends _SafeCls_50 implements IRoomSessionManager, IRoomHandlerListener
   {
      
      public static const _SafeStr_9614:uint = 2;
      
      public static const SETUP_WITHOUT_TRACKING:uint = 3;
      
      public static const _SafeStr_10752:uint = 4;
      
      private static const _SafeStr_11550:Number = 0.26;
      
      private var _communication:_SafeCls_73 = null;
      
      private var _handlers:Array = null;
      
      private var _SafeStr_8656:Boolean = false;
      
      private var _SafeStr_4916:_SafeCls_481 = null;
      
      private var _SafeStr_7440:RoomSession;
      
      private var _SafeStr_6524:Boolean = false;
      
      private var _habboTracking:_SafeCls_72;
      
      private var _roomEngine:IRoomEngine;
      
      private var _freeFlowChat:_SafeCls_70;
      
      private var _SafeStr_9634:Boolean;
      
      private var _avatarRenderer:_SafeCls_581;
      
      private var _roomViewerMode:Boolean;
      
      private var _pendingResources:Array;
      
      private var _SafeStr_9977:RoomSession;
      
      public function RoomSessionManager(param1:_SafeCls_54, param2:uint = 0)
      {
         super(param1,param2);
         _roomViewerMode = (param2 & 1) != 0;
         _handlers = [];
         _SafeStr_4916 = new _SafeCls_481();
      }
      
      public function get initialized() : Boolean
      {
         return allRequiredDependenciesInjected && _SafeStr_8656;
      }
      
      public function get sessionStarting() : Boolean
      {
         return _SafeStr_6524;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         },(flags & 2) == 0),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_72):void
         {
            _habboTracking = param1;
         },(flags & 3) == 0),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_70):void
         {
            _freeFlowChat = param1;
         },false),new ComponentDependency(new IIDHabboConfigurationManager(),null),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },(flags & 4) == 0,[{
            "type":"REE_ENGINE_INITIALIZED",
            "callback":onRoomEngineInitialized
         }]),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarRenderer = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         createHandlers();
         if(_roomViewerMode && _communication != null)
         {
            _communication.addHabboConnectionMessageEvent(new _SafeCls_2101(onRoomVisualizationSettings));
         }
         executePendingSessionRequest();
      }
      
      override public function dispose() : void
      {
         var _loc4_:String = null;
         var _loc2_:RoomSession = null;
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_47 = null;
         if(disposed)
         {
            return;
         }
         if(_SafeStr_4916)
         {
            while(_SafeStr_4916.length > 0)
            {
               _loc4_ = _SafeStr_4916.getKey(0) as String;
               _loc2_ = _SafeStr_4916.remove(_loc4_) as RoomSession;
               if(_loc2_ != null)
               {
                  _loc2_.dispose();
               }
            }
            _SafeStr_4916.dispose();
            _SafeStr_4916 = null;
         }
         if(_handlers)
         {
            _loc3_ = 0;
            while(_loc3_ < _handlers.length)
            {
               _loc1_ = _handlers[_loc3_] as _SafeCls_47;
               if(_loc1_)
               {
                  _loc1_.dispose();
               }
               _loc3_++;
            }
            _handlers = null;
         }
         super.dispose();
      }
      
      private function onRoomEngineInitialized(param1:RoomEngineEvent) : void
      {
         _SafeStr_8656 = true;
         executePendingSessionRequest();
      }
      
      private function createHandlers() : void
      {
         var _loc1_:IConnection = null;
         if(_communication)
         {
            _loc1_ = _communication.connection;
            _handlers.push(new RoomSessionHandler(_loc1_,this));
            _handlers.push(new RoomChatHandler(_loc1_,this));
            _handlers.push(new RoomUsersHandler(_loc1_,this));
            _handlers.push(new RoomPermissionsHandler(_loc1_,this));
            _handlers.push(new AvatarEffectsHandler(_loc1_,this));
            _handlers.push(new RoomDataHandler(_loc1_,this));
            _handlers.push(new PresentHandler(_loc1_,this));
            _handlers.push(new GenericErrorHandler(_loc1_,this));
            _handlers.push(new PollHandler(_loc1_,this));
            _handlers.push(new WordQuizHandler(_loc1_,this));
            _handlers.push(new RoomDimmerPresetsHandler(_loc1_,this));
            _handlers.push(new PetPackageHandler(_loc1_,this));
         }
      }
      
      private function executePendingSessionRequest() : void
      {
         if(initialized && _SafeStr_7440 != null)
         {
            createSession(_SafeStr_7440);
            _SafeStr_7440 = null;
         }
      }
      
      private function onRoomVisualizationSettings(param1:_SafeCls_2101) : void
      {
         var _loc3_:int = 0;
         var _loc8_:int = 0;
         var _loc2_:int = 0;
         var _loc6_:int = 0;
         var _loc9_:int = 0;
         var _loc4_:DisplayObject = null;
         var _loc7_:IRoomGeometry = null;
         if(_SafeStr_9634 || !_roomViewerMode)
         {
            return;
         }
         _SafeStr_9634 = true;
         var _loc5_:IRoomSession = getSession(0);
         if(_loc5_ != null)
         {
            _loc3_ = 1;
            _loc8_ = 2;
            _loc2_ = 2;
            _loc6_ = 1024;
            _loc9_ = 768;
            _loc4_ = _roomEngine.createRoomCanvas(_loc5_.roomId,_loc3_,_loc6_,_loc9_,64);
            if(_loc4_ != null)
            {
               context.displayObjectContainer.addChild(_loc4_);
               context.displayObjectContainer.addEventListener("resize",onResize);
               _roomEngine.setRoomCanvasMask(_loc5_.roomId,_loc3_,true);
               _loc7_ = _roomEngine.getRoomCanvasGeometry(_loc5_.roomId,_loc3_);
               if(_loc7_ != null)
               {
                  _loc7_.adjustLocation(new Vector3d(_loc8_,_loc2_,0),30);
               }
               _roomEngine.setRoomCanvasScreenOffset(_loc5_.roomId,_loc3_,new Point(0,-400));
            }
            if(_freeFlowChat != null && _freeFlowChat.displayObject)
            {
               context.displayObjectContainer.addChild(_freeFlowChat.displayObject);
            }
         }
      }
      
      private function onResize(param1:Event) : void
      {
         if(!_roomViewerMode)
         {
            return;
         }
         var _loc2_:IRoomSession = getSession(0);
         if(_loc2_ == null)
         {
            return;
         }
         _roomEngine.modifyRoomCanvas(_loc2_.roomId,1,context.displayObjectContainer.width,context.displayObjectContainer.height);
      }
      
      public function gotoRoom(param1:int, param2:String = "", param3:String = "", param4:Boolean = false) : Boolean
      {
         var _loc5_:RoomSession = new RoomSession();
         _loc5_.roomId = param1;
         _loc5_.roomPassword = param2;
         _loc5_.roomResources = param3;
         _loc5_.skipOpc = param4;
         _loc5_.habboTracking = _habboTracking;
         return createSession(_loc5_);
      }
      
      public function gotoRoomNetwork(param1:int, param2:int) : Boolean
      {
         var _loc3_:RoomSession = new RoomSession();
         _loc3_.roomId = 1;
         _loc3_.roomPassword = "";
         _loc3_.habboTracking = _habboTracking;
         _loc3_.openConnectionComposer = new _SafeCls_2259(param1,param2);
         return createSession(_loc3_);
      }
      
      private function createSession(param1:RoomSession) : Boolean
      {
         if(!initialized)
         {
            _SafeCls_51.log("[RoomSessionManager] Not initialized, crating pending session for room: " + param1.roomId + ". Room Engine Initialized: " + _SafeStr_8656);
            _SafeStr_7440 = param1;
            return false;
         }
         var _loc2_:String = getRoomIdentifier(param1.roomId);
         _SafeStr_6524 = true;
         if(_SafeStr_4916.getValue(_loc2_) != null)
         {
            disposeSession(param1.roomId,false);
         }
         param1.connection = _communication ? _communication.connection : null;
         _SafeStr_4916.add(_loc2_,param1);
         events.dispatchEvent(new RoomSessionEvent("RSE_CREATED",param1));
         if(_roomViewerMode)
         {
            _roomEngine.events.addEventListener("RCLE_SUCCESS",onRoomContentLoaded);
            _pendingResources = [];
            _SafeStr_9977 = param1;
            if(_pendingResources.length == 0)
            {
               startSession(param1);
            }
         }
         return true;
      }
      
      private function onRoomContentLoaded(param1:Event) : void
      {
         if(_pendingResources == null || _pendingResources.length == 0)
         {
            return;
         }
         var _loc2_:int = _pendingResources.indexOf(param1["contentType"]);
         if(_loc2_ != -1)
         {
            _pendingResources.splice(_loc2_,1);
         }
         if(_pendingResources.length == 0)
         {
            startSession(_SafeStr_9977);
         }
      }
      
      public function startSession(param1:IRoomSession) : Boolean
      {
         if(param1.state == "RSE_STARTED")
         {
            return false;
         }
         if(param1.isGameSession)
         {
            return true;
         }
         if(param1.start())
         {
            _SafeStr_6524 = false;
            events.dispatchEvent(new RoomSessionEvent("RSE_STARTED",param1));
            updateHandlers(param1);
            return true;
         }
         disposeSession(param1.roomId);
         _SafeStr_6524 = false;
         return false;
      }
      
      public function startGameSession() : void
      {
         var _loc1_:RoomSession = new RoomSession();
         _loc1_.roomId = 1;
         _loc1_.habboTracking = _habboTracking;
         _loc1_.isGameSession = true;
         _loc1_.connection = _communication.connection;
         _SafeStr_4916.add(getRoomIdentifier(_loc1_.roomId),_loc1_);
         events.dispatchEvent(new RoomSessionEvent("RSE_CREATED",_loc1_));
      }
      
      public function disposeGameSession() : void
      {
         var _loc2_:String = getRoomIdentifier(1);
         var _loc1_:RoomSession = _SafeStr_4916.getValue(_loc2_);
         if(_loc1_ && _loc1_.isGameSession)
         {
            disposeSession(1,false);
         }
      }
      
      public function sessionUpdate(param1:int, param2:String) : void
      {
         var _loc3_:IRoomSession = getSession(param1);
         if(_loc3_ != null)
         {
            switch(param2)
            {
               case "RS_DISCONNECTED":
                  disposeSession(param1);
                  break;
               case "RS_CONNECTED":
               case "RS_READY":
            }
         }
      }
      
      public function sessionReinitialize(param1:int, param2:int) : void
      {
         var _loc5_:String = getRoomIdentifier(param1);
         var _loc3_:RoomSession = _SafeStr_4916.remove(_loc5_) as RoomSession;
         if(_loc3_ == null)
         {
            _loc3_ = new RoomSession();
            _loc3_.roomId = param1;
            _loc3_.skipOpc = true;
            _loc3_.habboTracking = _habboTracking;
            createSession(_loc3_);
         }
         _loc3_.reset(param2);
         _loc5_ = getRoomIdentifier(param2);
         var _loc4_:RoomSession = _SafeStr_4916.remove(_loc5_);
         if(_loc4_ != null)
         {
         }
         _SafeStr_4916.add(_loc5_,_loc3_);
         updateHandlers(_loc3_);
      }
      
      public function getSession(param1:int) : IRoomSession
      {
         var _loc2_:String = getRoomIdentifier(param1);
         return _SafeStr_4916.getValue(_loc2_) as IRoomSession;
      }
      
      public function disposeSession(param1:int, param2:Boolean = true) : void
      {
         var _loc4_:String = getRoomIdentifier(param1);
         var _loc3_:RoomSession = _SafeStr_4916.remove(_loc4_) as RoomSession;
         if(_loc3_ != null)
         {
            events.dispatchEvent(new RoomSessionEvent("RSE_ENDED",_loc3_,param2));
            _loc3_.dispose();
            _roomEngine.purgeRoomContent();
            if(!_avatarRenderer)
            {
            }
            System.pauseForGCIfCollectionImminent(0.26);
         }
      }
      
      private function updateHandlers(param1:IRoomSession) : void
      {
         var _loc3_:int = 0;
         var _loc2_:BaseHandler = null;
         if(param1 != null && _handlers != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _handlers.length)
            {
               _loc2_ = _handlers[_loc3_] as BaseHandler;
               if(_loc2_ != null)
               {
                  _loc2_._SafeStr_4591 = param1.roomId;
               }
               _loc3_++;
            }
         }
      }
      
      private function getRoomIdentifier(param1:int) : String
      {
         return "hard_coded_room_id";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_2101 = "_-r1q"
 * @identifier _SafeCls_2259 = "_-b1M"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2260 = "_-F7"
 * @identifier _SafeStr_4591 = "_-Ce"
 * @identifier _SafeStr_4916 = "_-C2n"
 * @identifier _SafeStr_6524 = "_-q1c"
 * @identifier _SafeStr_7440 = "_-3m"
 * @identifier _SafeStr_8656 = "_-v1J"
 * @identifier _SafeStr_9614 = "_-61T"
 * @identifier _SafeStr_9634 = "_-68"
 * @identifier _SafeStr_9977 = "_-D1i"
 * @identifier _SafeStr_10752 = "_-W1f"
 * @identifier _SafeStr_11550 = "_-a2v"
 */
