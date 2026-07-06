package com.sulake.habbo.roomevents
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents._SafeCls_2111;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.ISelectedRoomObjectData;
   import com.sulake.habbo.room._SafeCls_87;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.room.events.RoomEngineObjectEvent;
   import com.sulake.habbo.roomevents.misc.SelfDonationTool;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.roomevents.wired_setup.UserDefinedRoomEventsCtrl;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2147;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.newvariablepicker.NewVariablePickerHelper;
   import com.sulake.habbo.roomevents.wired_trading.chests.WiredChestController;
   import com.sulake.habbo.roomevents.wired_trading.contracts.WiredContractController;
   import com.sulake.habbo.roomevents.wired_trading.reward_notification.RewardNotificationController;
   import com.sulake.habbo.roomevents.wired_trading.transactions.details.WiredTransactionDetailsController;
   import com.sulake.habbo.roomevents.wired_trading.transactions.overview.WiredTransactionLogsController;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.ui.IRoomDesktop;
   import com.sulake.habbo.ui.IRoomUI;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboRoomUI;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRewardNotificationController;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSelfDonationTool;
   import com.sulake.iid.IIDSessionDataManager;
   import com.sulake.iid.IIDTransactionDetailsController;
   import com.sulake.iid.IIDTransactionLogsController;
   import com.sulake.iid.IIDWiredChestController;
   import com.sulake.iid.IIDWiredMenuController;
   import flash.display.BitmapData;
   
   public class HabboUserDefinedRoomEvents extends _SafeCls_50 implements IHabboUserDefinedRoomEvents
   {
      
      private var _windowManager:_SafeCls_63;
      
      private var _communication:_SafeCls_73;
      
      private var _toolbar:IHabboToolbar;
      
      private var _localization:_SafeCls_85;
      
      private var _notifications:_SafeCls_180;
      
      private var _SafeStr_5997:_SafeCls_2147;
      
      private var _incomingMessages:_SafeCls_1951;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_5616:IRoomSession;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _userName:String;
      
      private var _SafeStr_4855:WiredMenuController;
      
      private var _SafeStr_6781:WiredChestController;
      
      private var _SafeStr_6527:WiredTransactionLogsController;
      
      private var _transactionDetails:WiredTransactionDetailsController;
      
      private var _SafeStr_7480:WiredContractController;
      
      private var _SafeStr_6764:RewardNotificationController;
      
      private var _selfDonationTool:SelfDonationTool;
      
      private var _roomUI:IRoomUI;
      
      private var _SafeStr_6350:WiredVariablesSynchronizer;
      
      private var _SafeStr_5459:WiredEnvironment;
      
      private var _SafeStr_9035:NewVariablePickerHelper;
      
      public function HabboUserDefinedRoomEvents(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _SafeStr_5997 = new UserDefinedRoomEventsCtrl(this);
         _SafeStr_6350 = new WiredVariablesSynchronizer(this);
         _SafeStr_5459 = new WiredEnvironment(this);
         _SafeStr_4855 = new WiredMenuController(this,param1,0,param3);
         _SafeStr_6781 = new WiredChestController(this,param1,0,param3);
         _SafeStr_6527 = new WiredTransactionLogsController(this,param1,0,param3);
         _transactionDetails = new WiredTransactionDetailsController(this,param1,0,param3);
         _SafeStr_9035 = new NewVariablePickerHelper(this);
         _SafeStr_7480 = new WiredContractController(this);
         _SafeStr_6764 = new RewardNotificationController(this,param1,0,param3);
         _selfDonationTool = new SelfDonationTool(this,param1,0,param3);
         param1.attachComponent(_SafeStr_4855,[new IIDWiredMenuController()]);
         param1.attachComponent(_SafeStr_6781,[new IIDWiredChestController()]);
         param1.attachComponent(_SafeStr_6527,[new IIDTransactionLogsController()]);
         param1.attachComponent(_transactionDetails,[new IIDTransactionDetailsController()]);
         param1.attachComponent(_SafeStr_6764,[new IIDRewardNotificationController()]);
         param1.attachComponent(_selfDonationTool,[new IIDSelfDonationTool()]);
      }
      
      public function get communication() : _SafeCls_73
      {
         return _communication;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_180):void
         {
            _notifications = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },true,[{
            "type":"REOE_ADDED",
            "callback":roomObjectAddedHandler
         }]),new ComponentDependency(new IIDHabboRoomSessionManager(),null,false,[{
            "type":"RSE_CREATED",
            "callback":roomSessionStateEventHandler
         },{
            "type":"RSE_STARTED",
            "callback":roomSessionStateEventHandler
         },{
            "type":"RSE_ENDED",
            "callback":roomSessionStateEventHandler
         }]),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboRoomUI(),function(param1:IRoomUI):void
         {
            _roomUI = param1;
         },false),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         },false,[{
            "type":"HTE_TOOLBAR_CLICK",
            "callback":onHabboToolbarEvent
         }])]);
      }
      
      private function roomObjectAddedHandler(param1:RoomEngineObjectEvent) : void
      {
         var _loc2_:int = param1.objectId;
         var _loc3_:int = param1.category;
         switch(_loc3_ - 10)
         {
            case 0:
               _SafeStr_5997.stuffAdded(_loc2_);
               break;
            case 10:
               _SafeStr_5997.stuffAdded(-_loc2_);
         }
      }
      
      override protected function initComponent() : void
      {
         _incomingMessages = new _SafeCls_1951(this);
         _roomEngine.events.addEventListener("REE_DISPOSED",onRoomEngineEvent);
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_incomingMessages != null)
         {
            _incomingMessages.dispose();
            _incomingMessages = null;
         }
         if(_SafeStr_6350 != null)
         {
            _SafeStr_6350.dispose();
            _SafeStr_6350 = null;
         }
         if(_SafeStr_5459 != null)
         {
            _SafeStr_5459.dispose();
            _SafeStr_5459 = null;
         }
         _SafeStr_4855.dispose();
         _SafeStr_6781.dispose();
         _SafeStr_6527.dispose();
         _transactionDetails.dispose();
         _SafeStr_7480.dispose();
         _SafeStr_6764.dispose();
         _selfDonationTool.dispose();
         _SafeStr_4855 = null;
         _SafeStr_6781 = null;
         _SafeStr_6527 = null;
         _transactionDetails = null;
         _SafeStr_7480 = null;
         _SafeStr_6764 = null;
         _selfDonationTool = null;
         super.dispose();
      }
      
      public function stuffSelected(param1:int) : void
      {
         var _loc2_:ISelectedRoomObjectData = (_roomEngine as _SafeCls_87).getPlacedObjectData(roomId);
         if(_loc2_ && _loc2_.id == -param1)
         {
            (_roomEngine as _SafeCls_87).setPlacedObjectData(roomId,null);
            return;
         }
         _SafeStr_5997.stuffSelected(param1);
         _SafeStr_4855.furniSelected(param1);
      }
      
      public function userSelected(param1:int) : void
      {
         if(hasClickUserWired())
         {
            send(new _SafeCls_2111(param1));
         }
         _SafeStr_4855.userSelected(param1);
      }
      
      public function showInspectButton() : Boolean
      {
         return _SafeStr_4855.isEnabled && _SafeStr_4855.hasReadPermission && wiredMenu.wiredInspectButton;
      }
      
      public function showToolbarMenuButton() : Boolean
      {
         return _SafeStr_4855.isEnabled && _SafeStr_4855.hasReadPermission && wiredMenu.wiredMenuButton;
      }
      
      public function get wiredWhisperDisabled() : Boolean
      {
         return _SafeStr_4855.wiredWhisperDisabled;
      }
      
      public function set wiredWhisperDisabled(param1:Boolean) : void
      {
         _SafeStr_4855.wiredWhisperDisabled = param1;
      }
      
      private function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type != "HTE_TOOLBAR_CLICK")
         {
            return;
         }
         if(param1.iconId == "HTIE_ICON_WIRED_MENU")
         {
            _SafeStr_4855.toggleView();
         }
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communication.connection.send(param1);
      }
      
      public function getXmlWindow(param1:String) : _SafeCls_1728
      {
         var _loc4_:_SafeCls_1742 = null;
         var _loc2_:XmlAsset = null;
         var _loc3_:_SafeCls_1728 = null;
         try
         {
            _loc4_ = assets.getAssetByName(param1 + "_xml");
            _loc2_ = XmlAsset(_loc4_);
            _loc3_ = _windowManager.buildFromXML(XML(_loc2_.content));
         }
         catch(e:Error)
         {
         }
         return _loc3_;
      }
      
      public function refreshButton(param1:_SafeCls_1828, param2:String, param3:Boolean, param4:Function, param5:int, param6:String = null) : void
      {
         if(!param6)
         {
            param6 = param2;
         }
         var _loc7_:_SafeCls_2133 = param1.findChildByName(param2) as _SafeCls_2133;
         if(!param3)
         {
            _loc7_.visible = false;
         }
         else
         {
            prepareButton(_loc7_,param6,param4,param5);
            _loc7_.visible = true;
         }
      }
      
      private function prepareButton(param1:_SafeCls_2133, param2:String, param3:Function, param4:int) : void
      {
         param1.id = param4;
         param1.procedure = param3;
         if(param1.bitmap != null)
         {
            return;
         }
         param1.bitmap = getButtonImage(param2);
         param1.width = param1.bitmap.width;
         param1.height = param1.bitmap.height;
      }
      
      public function getButtonImage(param1:String, param2:String = "_png") : BitmapData
      {
         var _loc4_:String = param1 + param2;
         var _loc6_:_SafeCls_1742 = assets.getAssetByName(_loc4_);
         var _loc5_:BitmapDataAsset = BitmapDataAsset(_loc6_);
         var _loc3_:BitmapData = BitmapData(_loc5_.content);
         return _loc3_.clone();
      }
      
      public function get wiredCtrl() : _SafeCls_2147
      {
         return _SafeStr_5997;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      private function roomSessionStateEventHandler(param1:RoomSessionEvent) : void
      {
         if(_roomEngine == null)
         {
            return;
         }
         switch(param1.type)
         {
            case "RSE_CREATED":
               _SafeStr_5616 = param1.session;
               break;
            case "RSE_STARTED":
               _SafeStr_5616 = param1.session;
               break;
            case "RSE_ENDED":
               _SafeStr_5616 = param1.session;
               _SafeStr_5459.leaveRoom();
         }
      }
      
      public function get roomId() : int
      {
         return _SafeStr_5616 ? _SafeStr_5616.roomId : 0;
      }
      
      public function get roomSession() : IRoomSession
      {
         return _SafeStr_5616;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function set userName(param1:String) : void
      {
         _userName = param1;
      }
      
      public function get wiredMenu() : WiredMenuController
      {
         return _SafeStr_4855;
      }
      
      public function get wiredChest() : WiredChestController
      {
         return _SafeStr_6781;
      }
      
      public function get transactionLogs() : WiredTransactionLogsController
      {
         return _SafeStr_6527;
      }
      
      public function get rewardNotificationController() : RewardNotificationController
      {
         return _SafeStr_6764;
      }
      
      public function get selfDonationTool() : SelfDonationTool
      {
         return _selfDonationTool;
      }
      
      public function get transactionDetails() : WiredTransactionDetailsController
      {
         return _transactionDetails;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      private function onRoomEngineEvent(param1:RoomEngineEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.type == "REE_DISPOSED")
         {
            _SafeStr_6350.clear();
            _SafeStr_5459.clear();
            _SafeStr_5997.close();
            _SafeStr_7480.clear();
         }
      }
      
      public function get roomUI() : IRoomUI
      {
         return _roomUI;
      }
      
      public function get roomDesktop() : IRoomDesktop
      {
         return _roomUI.desktop;
      }
      
      public function get notifications() : _SafeCls_180
      {
         return _notifications;
      }
      
      public function get variablesSynchronizer() : WiredVariablesSynchronizer
      {
         return _SafeStr_6350;
      }
      
      public function hasClickUserWired() : Boolean
      {
         return _SafeStr_5459.hasClickUserWired;
      }
      
      public function get achievementsInRoom() : Vector.<String>
      {
         return _SafeStr_5459?.achievements;
      }
      
      public function switchPlayTestMode() : void
      {
         _SafeStr_4855.setPlayTestMode(!_SafeStr_4855.playTestMode,true,true);
      }
      
      public function resetCache() : void
      {
         _SafeStr_5997.clearCache();
      }
      
      public function hasWiredUIOpen() : Boolean
      {
         return _SafeStr_5997.hasUIOpen() || _SafeStr_4855.hasUIOpen();
      }
      
      public function get isGameMode() : Boolean
      {
         return _SafeStr_5459.clickUserOption == 1;
      }
      
      public function get variablePickerHelper() : NewVariablePickerHelper
      {
         return _SafeStr_9035;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_87 = "_-K1G"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_2111 = "_-42X"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2147 = "_-u1o"
 * @identifier _SafeStr_4855 = "_-42b"
 * @identifier _SafeStr_5459 = "_-yI"
 * @identifier _SafeStr_5616 = "_-Wp"
 * @identifier _SafeStr_5997 = "_-G1a"
 * @identifier _SafeStr_6350 = "_-iK"
 * @identifier _SafeStr_6527 = "_-8P"
 * @identifier _SafeStr_6764 = "_-O1v"
 * @identifier _SafeStr_6781 = "_-02E"
 * @identifier _SafeStr_7480 = "_-FH"
 * @identifier _SafeStr_9035 = "_-a2x"
 */
