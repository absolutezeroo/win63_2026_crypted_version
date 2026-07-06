package com.sulake.habbo.roomevents.wired_trading.chests
{
   import _SafePkg_2417._SafeCls_2597;
   import _SafePkg_2417._SafeCls_3068;
   import _SafePkg_2478._SafeCls_3156;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.chests._SafeCls_2476;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.CoinChestSubController;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.FurniChestSubController;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers._SafeCls_3430;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import com.sulake.room.object.IRoomObject;
   
   public class WiredChestController extends _SafeCls_50 implements _SafeCls_2148, _SafeCls_2149
   {
      
      public static var STATUS_CLOSED:int = 0;
      
      public static var STATUS_OPENING:int = 1;
      
      public static var STATUS_OPEN:int = 2;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_63;
      
      private var _roomEngine:IRoomEngine;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _catalog:IHabboCatalog;
      
      private var _disposed:Boolean;
      
      private var _status:int;
      
      private var _SafeStr_4749:WiredChestWrapperView;
      
      private var _subControllers:Vector.<_SafeCls_3430>;
      
      private var _SafeStr_5996:int;
      
      private var _SafeStr_5239:int;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      public function WiredChestController(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _roomEvents = param1;
         _status = STATUS_CLOSED;
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_3156(onOpenChest));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
         _subControllers = new Vector.<_SafeCls_3430>();
         _subControllers.push(new FurniChestSubController(this));
         _subControllers.push(new CoinChestSubController(this));
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),setWindowManager),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false,[{
            "type":"REE_DISPOSED",
            "callback":roomEventHandler
         },{
            "type":"REOE_REMOVED",
            "callback":roomObjectRemovedHandler
         },{
            "type":"REOE_UPDATED",
            "callback":roomObjectUpdatedHandler
         }]),new ComponentDependency(new IIDHabboRoomSessionManager(),null,false,[{
            "type":"RSE_STARTED",
            "callback":roomSessionEventHandler
         }])]);
      }
      
      private function setWindowManager(param1:_SafeCls_63) : void
      {
         _windowManager = param1;
         if(param1 != null)
         {
            _SafeStr_4749 = new WiredChestWrapperView(this,param1);
         }
      }
      
      private function onOpenChest(param1:_SafeCls_3156) : void
      {
         var _loc2_:_SafeCls_2476 = param1.getParser();
         open(_loc2_.chestId);
      }
      
      public function open(param1:int) : void
      {
         _SafeStr_5996 = param1;
         _communicationManager.connection.send(new _SafeCls_2597(param1));
      }
      
      public function close() : void
      {
         _SafeStr_4749.hide();
         setClosedStatus();
      }
      
      public function setClosedStatus() : void
      {
         if(_SafeStr_5239 != 0)
         {
            _communicationManager.connection.send(new _SafeCls_3068(_SafeStr_5239));
         }
         _SafeStr_5239 = 0;
         _status = STATUS_CLOSED;
      }
      
      public function setOpeningStatus(param1:int) : void
      {
         _SafeStr_5996 = 0;
         _SafeStr_5239 = param1;
         _status = STATUS_OPENING;
      }
      
      public function setOpenStatus(param1:int, param2:_SafeCls_3430) : void
      {
         _SafeStr_5996 = 0;
         _SafeStr_5239 = param1;
         _status = STATUS_OPEN;
         var _loc4_:IRoomObject = _roomEngine.getRoomObject(_roomEngine.activeRoomId,_SafeStr_5239,10);
         if(_loc4_ == null || _loc4_.getModel() == null)
         {
            _SafeCls_51.log("Tried to open chest, but it\'s not in the room");
            _SafeStr_4749.hide();
            return;
         }
         var _loc6_:Number = _loc4_.getModel().getNumber("furniture_owner_id");
         var _loc5_:Boolean = _loc6_ == _roomEvents.sessionDataManager.userId;
         var _loc3_:Boolean = _roomEvents.roomSession.isRoomOwner;
         _SafeStr_4749.show(param2,_loc4_,_SafeStr_5239,_loc5_,_loc3_);
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get chestWrapperView() : WiredChestWrapperView
      {
         return _SafeStr_4749;
      }
      
      private function roomObjectRemovedHandler(param1:RoomEngineObjectEvent) : void
      {
         var _loc2_:int = param1.objectId;
         var _loc3_:int = param1.category;
         if(_loc2_ == _SafeStr_4749.viewingChestId && _status == STATUS_OPEN && _loc3_ == 10)
         {
            _SafeStr_4749.hide();
         }
      }
      
      private function roomObjectUpdatedHandler(param1:RoomEngineObjectEvent) : void
      {
         var _loc2_:int = param1.objectId;
         var _loc3_:int = param1.category;
         if(_loc2_ == _SafeStr_4749.viewingChestId && _status == STATUS_OPEN && _loc3_ == 10)
         {
            _SafeStr_4749.viewingChestUpdated();
         }
      }
      
      public function get activeChestId() : int
      {
         return _SafeStr_5239;
      }
      
      public function get requestedChestId() : int
      {
         return _SafeStr_5996;
      }
      
      public function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.addHabboConnectionMessageEvent(param1);
      }
      
      public function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _communicationManager.removeHabboConnectionMessageEvent(param1);
      }
      
      private function roomEventHandler(param1:RoomEngineEvent) : void
      {
         if(_roomEngine == null)
         {
            return;
         }
         var _loc2_:String = param1.type;
         if("REE_DISPOSED" === _loc2_)
         {
            if(_SafeStr_4749 != null)
            {
               _SafeStr_4749.hide();
            }
         }
      }
      
      public function onPermissionsChanged() : void
      {
         if(_SafeStr_4749.isShowing() && !_SafeStr_4749.canRead && !_SafeStr_4749.isVisibleForEveryone)
         {
            _SafeStr_4749.hide();
         }
         if(_SafeStr_4749 != null && _SafeStr_4749.isShowing())
         {
            _SafeStr_4749.updateLayout();
            _SafeStr_4749.updateUI();
         }
      }
      
      private function roomSessionEventHandler(param1:RoomSessionEvent) : void
      {
      }
      
      private function subControllerByType(param1:int) : _SafeCls_3430
      {
         for each(var _loc2_ in _subControllers)
         {
            if(_loc2_.type == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communicationManager.connection.send(param1);
      }
      
      public function get communicationManager() : _SafeCls_73
      {
         return _communicationManager;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      override public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      override public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         for each(var _loc1_ in _subControllers)
         {
            _loc1_.dispose();
         }
         _subControllers = null;
         for each(var _loc2_ in _messageEvents)
         {
            removeMessageEvent(_loc2_);
         }
         _messageEvents = null;
         _SafeStr_5996 = 0;
         _SafeStr_5239 = 0;
         _status = STATUS_CLOSED;
         _SafeStr_4749.dispose();
         _SafeStr_4749 = null;
         _communicationManager = null;
         _localizationManager = null;
         _sessionDataManager = null;
         _windowManager = null;
         _roomEngine = null;
         _roomEvents = null;
         _catalog = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_2148 = "_-s1Z"
 * @identifier _SafeCls_2149 = "_-iI"
 * @identifier _SafeCls_2476 = "_-i1V"
 * @identifier _SafeCls_2597 = "_-61w"
 * @identifier _SafeCls_3068 = "_-t1s"
 * @identifier _SafeCls_3156 = "_-nY"
 * @identifier _SafeCls_3430 = "_-D2P"
 * @identifier _SafePkg_2417 = "_-I2R"
 * @identifier _SafePkg_2478 = "_-V1N"
 * @identifier _SafeStr_4749 = "_-C1U"
 * @identifier _SafeStr_5239 = "_-DR"
 * @identifier _SafeStr_5996 = "_-31H"
 */
