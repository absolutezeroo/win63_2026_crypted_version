package com.sulake.habbo.discord.habbo_activity
{
   import _SafePkg_2008._SafeCls_2099;
   import _SafePkg_2064._SafeCls_2063;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2398;
   import com.sulake.habbo.communication.messages.incoming.userdefinedroomevents._SafeCls_2958;
   import com.sulake.habbo.discord.HabboDiscordManager;
   import com.sulake.habbo.freeflowchat._SafeCls_70;
   import com.sulake.habbo.inventory._SafeCls_588;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.room.events.RoomEngineObjectPlacedEvent;
   import com.sulake.habbo.roomevents.IHabboUserDefinedRoomEvents;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.events.RoomSessionChatEvent;
   import com.sulake.habbo.session.events.RoomSessionDanceEvent;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboFreeFlowChat;
   import com.sulake.iid.IIDHabboInventory;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboUserDefinedRoomEvents;
   import com.sulake.iid.IIDRoomEngine;
   import flash.utils.getTimer;
   
   public class HabboActivityDetection extends _SafeCls_50 implements _SafeCls_1964
   {
      
      private static const ACTIVITY_VOLUME_WINDOW_MS:int = 300000;
      
      private static const ACTIVITY_MIN_WINDOW_MS:int = 30000;
      
      private static const ACTIVITY_MAX_WINDOW_MS:int = 300000;
      
      private static const ACTIVITY_MAX_COUNT:int = 30;
      
      private var _SafeStr_4571:HabboDiscordManager;
      
      private var _navigator:_SafeCls_93;
      
      private var _inventory:_SafeCls_588;
      
      private var _SafeStr_5616:IRoomSession;
      
      private var _roomEngine:IRoomEngine;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _wired:IHabboUserDefinedRoomEvents;
      
      private var _freeFlowChat:_SafeCls_70;
      
      private var _toolbar:IHabboToolbar;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_6898:int = 0;
      
      private var _SafeStr_7727:Boolean = false;
      
      private var _SafeStr_6690:int = 0;
      
      private var _SafeStr_5812:int = 0;
      
      private var _roomNameFast:String = null;
      
      private var _inHiddenRoomFast:Boolean = false;
      
      private var _categoryFast:int = 0;
      
      private var _SafeStr_6722:int = -1;
      
      private var _SafeStr_7194:Array = [];
      
      private var _SafeStr_6818:Array = [];
      
      private var _SafeStr_7343:Array = [];
      
      public function HabboActivityDetection(param1:HabboDiscordManager, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _SafeStr_4571 = param1;
         _messageEvents = new Vector.<IMessageEvent>();
         addMessageEvent(new _SafeCls_2398(onModifyingWired));
         addMessageEvent(new _SafeCls_2958(onModifyingWired));
         addMessageEvent(new _SafeCls_2099(onGetGuestRoomResult));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_93):void
         {
            _navigator = param1;
         }),new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_588):void
         {
            _inventory = param1;
         },false),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false,[{
            "type":"REOE_PLACED",
            "callback":onRoomEngineObjectPlaced
         },{
            "type":"REOE_REQUEST_MOVE",
            "callback":onRoomEngineObjectActivity
         },{
            "type":"REOE_REQUEST_ROTATE",
            "callback":onRoomEngineObjectActivity
         }]),new ComponentDependency(new IIDHabboRoomSessionManager(),null,false,[{
            "type":"RSE_STARTED",
            "callback":onRoomSessionEvent
         },{
            "type":"RSE_ENDED",
            "callback":onRoomSessionEvent
         },{
            "type":"RSCE_CHAT_EVENT",
            "callback":onRoomSessionChat
         },{
            "type":"RSDE_DANCE",
            "callback":onRoomSessionDance
         }]),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         }),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_70):void
         {
            _freeFlowChat = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         }),new ComponentDependency(new IIDHabboUserDefinedRoomEvents(),function(param1:IHabboUserDefinedRoomEvents):void
         {
            _wired = param1;
         })]);
      }
      
      public function isInRoom() : Boolean
      {
         return _roomNameFast != null && _toolbar.getToolbarState() == "HTE_STATE_ROOM_VIEW";
      }
      
      public function isInHiddenRoom() : Boolean
      {
         return _inHiddenRoomFast;
      }
      
      public function getCurrentRoomActivity() : HabboActivityState
      {
         if(!isInRoom())
         {
            return null;
         }
         var _loc3_:HabboActivityState = HabboActivityState.CHILLING;
         var _loc1_:Vector.<HabboActivityState> = getAllCurrentRoomActivities();
         for each(var _loc2_ in _loc1_)
         {
            if(_loc2_.rank > _loc3_.rank)
            {
               _loc3_ = _loc2_;
            }
         }
         return _loc3_;
      }
      
      public function getCurrentRoomName() : String
      {
         if(!isInRoom())
         {
            return null;
         }
         return _roomNameFast;
      }
      
      private function onGetGuestRoomResult(param1:_SafeCls_2099) : void
      {
         var _loc2_:_SafeCls_2063 = param1.getParser();
         if(_loc2_.openingConnection || _loc2_.enterRoom)
         {
            _roomNameFast = _loc2_.data.roomName;
            _inHiddenRoomFast = _loc2_.data.doorMode == 3;
            _SafeStr_6722 = _loc2_.data.flatId;
            _categoryFast = _loc2_.data.categoryId;
            _SafeStr_4571.tryUpdatePresence(_loc2_.enterRoom);
         }
      }
      
      private function getAllCurrentRoomActivities() : Vector.<HabboActivityState>
      {
         var _loc5_:HabboActivityState = null;
         var _loc6_:int = 0;
         var _loc4_:int = 0;
         var _loc1_:Vector.<HabboActivityState> = new Vector.<HabboActivityState>(0);
         if(_SafeStr_5616 == null || !isInRoom())
         {
            return _loc1_;
         }
         if(_SafeStr_5616.isGameSession)
         {
            _loc1_.push(HabboActivityState.GAMING);
         }
         else
         {
            _loc5_ = activityStateByRoomCategory(_categoryFast);
            if(_loc5_ != null)
            {
               _loc1_.push(_loc5_);
            }
         }
         if(_inventory != null && _inventory.tradingActive)
         {
            _loc1_.push(HabboActivityState.TRADING);
         }
         if(_SafeStr_5616.isUserDecorating)
         {
            _loc1_.push(HabboActivityState.BUILDING);
         }
         else
         {
            _loc6_ = getTimer();
            _loc4_ = getDynamicWindowMs(_SafeStr_6818,_loc6_);
            if(_SafeStr_5812 > 0 && _loc6_ - _SafeStr_5812 <= _loc4_)
            {
               _loc1_.push(HabboActivityState.BUILDING);
            }
         }
         var _loc7_:int = getTimer();
         if(_SafeStr_7727)
         {
            _loc1_.push(HabboActivityState.DANCING);
         }
         var _loc2_:int = getDynamicWindowMs(_SafeStr_7194,_loc7_);
         if(_SafeStr_6898 > 0 && _loc7_ - _SafeStr_6898 <= _loc2_)
         {
            _loc1_.push(HabboActivityState.CHATTING);
         }
         var _loc3_:int = getDynamicWindowMs(_SafeStr_7343,_loc7_);
         if(_wired != null && _wired.hasWiredUIOpen() || _SafeStr_6690 > 0 && _loc7_ - _SafeStr_6690 <= _loc3_)
         {
            _loc1_.push(HabboActivityState.CREATING_WIRED);
         }
         return _loc1_;
      }
      
      private function onRoomSessionEvent(param1:RoomSessionEvent) : void
      {
         switch(param1.type)
         {
            case "RSE_STARTED":
               _SafeStr_5616 = param1.session;
               resetRecents();
               _SafeStr_4571.tryUpdatePresence(false,true);
               break;
            case "RSE_ENDED":
               resetRecents();
               _SafeStr_4571.tryUpdatePresence(false,true);
         }
      }
      
      private function onRoomSessionChat(param1:RoomSessionChatEvent) : void
      {
         if(_SafeStr_5616 == null || param1 == null)
         {
            return;
         }
         if(param1.userId == _SafeStr_5616.ownUserRoomId && !_freeFlowChat.isNotificationStyle(param1.style))
         {
            _SafeStr_6898 = getTimer();
            recordActivity(_SafeStr_7194,_SafeStr_6898);
            _SafeStr_4571.tryUpdatePresence();
         }
      }
      
      private function onRoomSessionDance(param1:RoomSessionDanceEvent) : void
      {
         if(_SafeStr_5616 == null || param1 == null)
         {
            return;
         }
         if(param1.userId == _SafeStr_5616.ownUserRoomId)
         {
            _SafeStr_7727 = param1.danceStyle > 0;
            _SafeStr_4571.tryUpdatePresence();
         }
      }
      
      private function onModifyingWired(param1:IMessageEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_6690 = getTimer();
         recordActivity(_SafeStr_7343,_SafeStr_6690);
         _SafeStr_4571.tryUpdatePresence();
      }
      
      private function onRoomEngineObjectPlaced(param1:RoomEngineObjectPlacedEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.type == "REOE_PLACED" && param1.placementSource == "inventory" && param1.placedInRoom)
         {
            _SafeStr_5812 = getTimer();
            recordActivity(_SafeStr_6818,_SafeStr_5812);
            _SafeStr_4571.tryUpdatePresence();
         }
      }
      
      private function onRoomEngineObjectActivity(param1:RoomEngineObjectEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.type == "REOE_REQUEST_MOVE" || param1.type == "REOE_REQUEST_ROTATE")
         {
            _SafeStr_5812 = getTimer();
            recordActivity(_SafeStr_6818,_SafeStr_5812);
            _SafeStr_4571.tryUpdatePresence();
         }
      }
      
      private function recordActivity(param1:Array, param2:int) : void
      {
         if(!param1)
         {
            return;
         }
         param1.push(param2);
         pruneOld(param1,param2);
      }
      
      private function pruneOld(param1:Array, param2:int) : void
      {
         if(!param1)
         {
            return;
         }
         while(param1.length > 0 && param2 - int(param1[0]) > 300000)
         {
            param1.shift();
         }
      }
      
      private function getDynamicWindowMs(param1:Array, param2:int) : int
      {
         if(!param1)
         {
            return 0;
         }
         pruneOld(param1,param2);
         var _loc3_:int = int(param1.length);
         if(_loc3_ <= 0)
         {
            return 0;
         }
         if(_loc3_ > 30)
         {
            _loc3_ = 30;
         }
         var _loc4_:Number = (_loc3_ - 1) / (30 - 1);
         if(_loc4_ < 0)
         {
            _loc4_ = 0;
         }
         if(_loc4_ > 1)
         {
            _loc4_ = 1;
         }
         return int(30000 + _loc4_ * (300000 - 30000));
      }
      
      private function activityStateByRoomCategory(param1:int) : HabboActivityState
      {
         if(isCategoryMatch(param1,"rpg"))
         {
            return HabboActivityState.RPG;
         }
         if(isCategoryMatch(param1,"agency"))
         {
            return HabboActivityState.WORKING;
         }
         if(isCategoryMatch(param1,"games"))
         {
            return HabboActivityState.GAMING;
         }
         return null;
      }
      
      private function isCategoryMatch(param1:int, param2:String) : Boolean
      {
         var _loc4_:String = getProperty("discord.room_category." + param2);
         if(_loc4_ == null || _loc4_.length == 0)
         {
            return false;
         }
         var _loc3_:Array = _loc4_.split(",");
         return _loc3_.indexOf(String(param1)) != -1;
      }
      
      private function resetRecents() : void
      {
         _SafeStr_6898 = 0;
         _SafeStr_7727 = false;
         _SafeStr_6690 = 0;
         _SafeStr_5812 = 0;
         _SafeStr_7194 = [];
         _SafeStr_6818 = [];
         _SafeStr_7343 = [];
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
      
      override public function dispose() : void
      {
         super.dispose();
         _navigator = null;
         _inventory = null;
         _SafeStr_5616 = null;
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_1964 = "_-rx"
 * @identifier _SafeCls_2063 = "_-S1a"
 * @identifier _SafeCls_2099 = "_-Cb"
 * @identifier _SafeCls_2398 = "_-3k"
 * @identifier _SafeCls_2958 = "_-4X"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_5616 = "_-Wp"
 * @identifier _SafeStr_5812 = "_-u1x"
 * @identifier _SafeStr_6690 = "_-51w"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_6818 = "_-G24"
 * @identifier _SafeStr_6898 = "_-Lf"
 * @identifier _SafeStr_7194 = "_-Xp"
 * @identifier _SafeStr_7343 = "_-31b"
 * @identifier _SafeStr_7727 = "_-xv"
 */
