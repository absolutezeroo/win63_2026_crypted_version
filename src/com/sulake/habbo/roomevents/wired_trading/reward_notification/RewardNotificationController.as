package com.sulake.habbo.roomevents.wired_trading.reward_notification
{
   import _SafePkg_3177._SafeCls_3244;
   import _SafePkg_2640.WiredTransactionSuccessContents;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_trading.UbuntuPresetManager;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   
   public class RewardNotificationController extends _SafeCls_50 implements ILinkEventTracker, IRewardNotification, _SafeCls_47
   {
      
      private static const MAX_OPEN_REWARD_NOTIFICATIONS:int = 10;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _windowManager:_SafeCls_63;
      
      private var _roomEngine:IRoomEngine;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_6996:_SafeCls_481;
      
      private var _SafeStr_4962:Vector.<RewardNotificationView>;
      
      private var _SafeStr_4640:PresetManager;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function RewardNotificationController(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _roomEvents = param1;
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_3244(onTransactionSuccess));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
         _SafeStr_6996 = new _SafeCls_481();
         _SafeStr_4962 = new Vector.<RewardNotificationView>();
         _SafeStr_4640 = new UbuntuPresetManager(param1);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false,[{
            "type":"REE_DISPOSED",
            "callback":roomEventHandler
         }])]);
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
      }
      
      public function get linkPattern() : String
      {
         return "wiredrewards/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = param1.split("/");
         if(_loc3_.length < 2)
         {
            return;
         }
         if(_loc3_[1] == "open")
         {
            if(_loc3_.length < 3)
            {
               return;
            }
            _loc2_ = int(_loc3_[2]);
            openRewardView(_loc2_);
         }
      }
      
      private function onTransactionSuccess(param1:_SafeCls_3244) : void
      {
         var _loc2_:WiredTransactionSuccessContents = param1.getParser().contents;
         if(_loc2_.rewardContents == null)
         {
            return;
         }
         _SafeStr_6996.add(_loc2_.internalId,_loc2_);
         if(_loc2_.openByDefault)
         {
            openRewardView(_loc2_.internalId);
         }
      }
      
      public function openRewardView(param1:int) : void
      {
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         if(_SafeStr_5769)
         {
            return;
         }
         for each(var _loc4_ in _SafeStr_4962)
         {
            if(_loc4_.contents != null && _loc4_.contents.internalId == param1)
            {
               _loc4_.window.activate();
               return;
            }
         }
         while(_SafeStr_4962.length >= 10)
         {
            closeRewardView(_SafeStr_4962[0]);
         }
         var _loc7_:WiredTransactionSuccessContents = _SafeStr_6996[param1];
         var _loc2_:RewardNotificationView = new RewardNotificationView(this,_SafeStr_4640);
         var _loc5_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         if(_SafeStr_4962.length > 0)
         {
            _loc9_ = (_SafeStr_4962[_SafeStr_4962.length - 1].viewIndex + 1) % 10;
         }
         if(_loc9_ > 0)
         {
            _loc6_ = 25;
            _loc8_ = (_loc9_ + 1) / 2;
            if((_loc9_ + 1) % 2 == 0)
            {
               _loc5_ = _loc6_ * _loc8_;
               _loc3_ = _loc6_ * _loc8_;
            }
            else
            {
               _loc5_ = -_loc6_ * _loc8_;
               _loc3_ = -_loc6_ * _loc8_;
            }
         }
         _loc2_.show(_loc7_,_loc5_,_loc3_,_loc9_);
         _SafeStr_4962.push(_loc2_);
      }
      
      public function closeRewardView(param1:RewardNotificationView) : void
      {
         var _loc2_:int = _SafeStr_4962.indexOf(param1);
         if(_loc2_ != -1)
         {
            _SafeStr_4962.splice(_loc2_,1);
         }
         param1.dispose();
      }
      
      private function roomEventHandler(param1:RoomEngineEvent) : void
      {
         var _loc2_:* = undefined;
         if(_roomEngine == null)
         {
            return;
         }
         var _loc5_:String = param1.type;
         if("REE_DISPOSED" === _loc5_)
         {
            _loc2_ = _SafeStr_4962;
            _SafeStr_4962 = new Vector.<RewardNotificationView>();
            for each(var _loc3_ in _loc2_)
            {
               _loc3_.dispose();
            }
         }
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
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_5769 = true;
         for each(var _loc2_ in _messageEvents)
         {
            removeMessageEvent(_loc2_);
         }
         _messageEvents = null;
         for each(var _loc1_ in _SafeStr_4962)
         {
            _loc1_.dispose();
         }
         _SafeStr_4962 = null;
         _SafeStr_6996 = null;
         _communicationManager = null;
         _windowManager = null;
         _localizationManager = null;
         _roomEngine = null;
         _SafeStr_4640 = null;
         super.dispose();
      }
      
      override public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get communicationManager() : _SafeCls_73
      {
         return _communicationManager;
      }
      
      public function get localizationManager() : _SafeCls_85
      {
         return _localizationManager;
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3244 = "_-or"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafePkg_3177 = "_-EO"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_4962 = "_-f1f"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6996 = "_-M2k"
 */
