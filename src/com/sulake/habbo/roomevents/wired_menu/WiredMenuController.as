package com.sulake.habbo.roomevents.wired_menu
{
   import _SafePkg_2140._SafeCls_2139;
   import _SafePkg_3891._SafeCls_3890;
   import _SafePkg_2538._SafeCls_3768;
   import _SafePkg_2737._SafeCls_3125;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_3700;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_2783;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.events.RoomEngineEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.WiredVariablesSynchronizer;
   import com.sulake.habbo.roomevents.events.WiredMenuEvent;
   import com.sulake.habbo.roomevents.wired_menu.roomlogs.WiredRoomLogListController;
   import com.sulake.habbo.roomevents.wired_menu.roomlogs.WiredRoomLogsConfig;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuTabConfigs;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_inspection.WiredMenuInspectionTab;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_settings.WiredMenuSettingsTab;
   import com.sulake.habbo.roomevents.wired_menu.tabs.tab_variable_overview.WiredMenuOverviewTab;
   import com.sulake.habbo.roomevents.wired_menu.variables_management.detail.VariableManagementDetailController;
   import com.sulake.habbo.roomevents.wired_menu.variables_management.overview.VariableManagementOverviewController;
   import com.sulake.habbo.roomevents.wired_setup.inputsources.WiredInputSourcePicker;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class WiredMenuController extends _SafeCls_50 implements ILinkEventTracker, _SafeCls_1885, _SafeCls_47
   {
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _avatarRenderManager:_SafeCls_581;
      
      private var _windowManager:_SafeCls_63;
      
      private var _roomEngine:IRoomEngine;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_4550:WiredMenuView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_7662:Boolean;
      
      private var _SafeStr_8145:Boolean;
      
      private var _SafeStr_7192:VariableManagementOverviewController;
      
      private var _SafeStr_7345:VariableManagementDetailController;
      
      private var _SafeStr_5525:WiredRoomLogListController;
      
      private var _SafeStr_7790:Boolean;
      
      private var _SafeStr_7904:Boolean;
      
      private var _playTestMode:Boolean;
      
      private var _SafeStr_7751:Boolean;
      
      private var _SafeStr_8158:Boolean;
      
      private var _SafeStr_7179:String = "illumina";
      
      private var _SafeStr_5769:Boolean = false;
      
      public function WiredMenuController(param1:HabboUserDefinedRoomEvents, param2:_SafeCls_54, param3:uint = 0, param4:_SafeCls_76 = null)
      {
         super(param2,param3,param4);
         _roomEvents = param1;
         _messageEvents = new Vector.<IMessageEvent>();
         _messageEvents.push(new _SafeCls_3768(onWiredPermissions));
         _messageEvents.push(new _SafeCls_2139(onAccountPreferences));
         _messageEvents.push(new _SafeCls_3125(onControllerMessageEvent));
         for each(var _loc5_ in _messageEvents)
         {
            addMessageEvent(_loc5_);
         }
         _SafeStr_7192 = new VariableManagementOverviewController(param1,param2,0,param4);
         _SafeStr_7345 = new VariableManagementDetailController(param1,param2,0,param4);
         _SafeStr_5525 = new WiredRoomLogListController(param1,param2,0,param4);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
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
         }]),new ComponentDependency(new IIDHabboRoomSessionManager(),null,false,[{
            "type":"RSE_STARTED",
            "callback":roomSessionEventHandler
         }]),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarRenderManager = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         context.addLinkEventTracker(this);
      }
      
      public function get linkPattern() : String
      {
         return "wiredmenu/";
      }
      
      public function linkReceived(param1:String) : void
      {
         if(!isEnabled || !hasReadPermission)
         {
            windowManager.alert("${wiredmenu.invalid_room.title}","${wiredmenu.invalid_room.desc}",0,null);
            return;
         }
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            showView();
            if(_loc2_.length >= 3)
            {
               view.selectTab(_loc2_[2]);
               if(_loc2_[2] == WiredMenuTabConfigs.TAB_INSPECTION_ID)
               {
                  routeInspectionLink(param1);
               }
               else if(_loc2_[2] == WiredMenuTabConfigs.TAB_OVERVIEW_ID)
               {
                  routeOverviewLink(param1);
               }
            }
         }
         if(_loc2_[1] == "logs")
         {
            if(!isShowing())
            {
               showView();
               view.selectTab(WiredMenuTabConfigs.TAB_MONITOR_ID);
            }
            if(_SafeStr_5525.view == null || !_SafeStr_5525.view.isShowing())
            {
               _SafeStr_5525.send(new _SafeCls_3890(1,WiredRoomLogsConfig.PAGE_SIZE,-1,-1,""));
            }
            else
            {
               _SafeStr_5525.view.activate();
            }
         }
      }
      
      public function routeInspectionLink(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 5)
         {
            return;
         }
         var _loc3_:WiredMenuInspectionTab = view.activeTab as WiredMenuInspectionTab;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:int = parseInt(_loc2_[4]);
         if(_loc2_[3] == String(WiredInputSourcePicker._SafeStr_4603))
         {
            _loc3_.inspectFurni(_loc4_,true);
         }
         else if(_loc2_[3] == String(WiredInputSourcePicker.USER_SOURCE))
         {
            _loc3_.inspectUser(_loc4_,true);
         }
      }
      
      public function routeOverviewLink(param1:String) : void
      {
         var _loc3_:Array = param1.split("/");
         if(_loc3_.length < 4)
         {
            return;
         }
         var _loc2_:WiredMenuOverviewTab = view.activeTab as WiredMenuOverviewTab;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:String = _loc3_[3];
         _loc2_.jumpToVariableByName(_loc4_);
      }
      
      public function toggleView() : void
      {
         if(isShowing())
         {
            hideView();
         }
         else
         {
            showView();
         }
      }
      
      private function showView() : void
      {
         if(!isEnabled || !hasReadPermission)
         {
            return;
         }
         if(!_SafeStr_4550 || _SafeStr_4550.disposed)
         {
            _SafeStr_4550 = new WiredMenuView(this,_windowManager);
            _SafeStr_4550.initialize();
         }
         _SafeStr_4550.show();
      }
      
      private function hideView() : void
      {
         if(!_SafeStr_4550 || _SafeStr_4550.disposed)
         {
            return;
         }
         _SafeStr_4550.hide();
      }
      
      private function isShowing() : Boolean
      {
         return _SafeStr_4550 != null && !_SafeStr_4550.disposed && _SafeStr_4550.isShowing();
      }
      
      public function get isEnabled() : Boolean
      {
         return getBoolean("wired.menu.enabled");
      }
      
      public function isRoomOwnerOrStaff() : Boolean
      {
         var _loc3_:IRoomSession = _roomEvents.roomSession;
         if(_loc3_ == null)
         {
            return false;
         }
         var _loc2_:Boolean = _sessionDataManager.hasSecurity(4);
         var _loc1_:Boolean = _roomEvents.roomSession.isRoomOwner;
         return _loc2_ || _loc1_;
      }
      
      public function get hasReadPermission() : Boolean
      {
         if(isRoomOwnerOrStaff())
         {
            return true;
         }
         return _SafeStr_8145;
      }
      
      public function get hasWritePermission() : Boolean
      {
         if(isRoomOwnerOrStaff())
         {
            return true;
         }
         return _SafeStr_7662;
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communicationManager.connection.send(param1);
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
            if(_SafeStr_4550 != null)
            {
               _SafeStr_4550.dispose();
               _SafeStr_4550 = null;
            }
         }
      }
      
      private function onWiredPermissions(param1:_SafeCls_3768) : void
      {
         var _loc2_:_SafeCls_2783 = param1.getParser();
         _SafeStr_7662 = _loc2_.canModify;
         _SafeStr_8145 = _loc2_.canRead;
         if(_SafeStr_4550 != null && !_SafeStr_4550.disposed)
         {
            if(!_SafeStr_8145)
            {
               _SafeStr_4550.dispose();
               _SafeStr_4550 = null;
            }
            else
            {
               _SafeStr_4550.permissionsUpdated();
            }
         }
         _roomEvents.wiredChest.onPermissionsChanged();
      }
      
      private function onAccountPreferences(param1:_SafeCls_2139) : void
      {
         _SafeStr_7790 = param1.getParser().wiredMenuButton;
         _SafeStr_7904 = param1.getParser().wiredInspectButton;
         setPlayTestMode(param1.getParser().playTestMode);
         _SafeStr_7751 = param1.getParser().wiredWhisperDisabled;
         _SafeStr_8158 = param1.getParser().showAllNotifications;
         uiStyle = param1.getParser().wiredUiStyle;
      }
      
      private function onControllerMessageEvent(param1:IMessageEvent) : void
      {
         var _loc2_:IRoomSession = roomEvents.roomSession;
         if(_loc2_ != null && _playTestMode)
         {
            roomEvents.notifications.addItem(localizationManager.getLocalization("wiredmenu.settings.preferences.notification.playtest"),"info","icon_wired_notification_png","wiredmenu/open/settings");
         }
      }
      
      private function roomSessionEventHandler(param1:RoomSessionEvent) : void
      {
         if(param1.type != "RSE_STARTED")
         {
            return;
         }
         param1.session.playTestMode = _playTestMode;
      }
      
      public function get wiredMenuButton() : Boolean
      {
         return _SafeStr_7790;
      }
      
      public function set wiredMenuButton(param1:Boolean) : void
      {
         _SafeStr_7790 = param1;
         roomEvents.events.dispatchEvent(new WiredMenuEvent("WIRED_MENU_BUTTON_PREFERENCE_CHANGED"));
      }
      
      public function get wiredInspectButton() : Boolean
      {
         return _SafeStr_7904;
      }
      
      public function get showAllNotifications() : Boolean
      {
         return _SafeStr_8158;
      }
      
      public function get uiStyle() : String
      {
         return _SafeStr_7179;
      }
      
      public function get wiredWhisperDisabled() : Boolean
      {
         return _SafeStr_7751;
      }
      
      public function set wiredWhisperDisabled(param1:Boolean) : void
      {
         _SafeStr_7751 = param1;
         sendPreferences();
      }
      
      public function set wiredInspectButton(param1:Boolean) : void
      {
         _SafeStr_7904 = param1;
      }
      
      public function set showAllNotifications(param1:Boolean) : void
      {
         _SafeStr_8158 = param1;
      }
      
      public function set uiStyle(param1:String) : void
      {
         if(param1 == _SafeStr_7179)
         {
            return;
         }
         _SafeStr_7179 = param1;
         if(getBoolean("wired.ui_picker_enabled"))
         {
            _roomEvents.wiredCtrl.setPreferredWiredStyleByName(_SafeStr_7179 == "" ? "illumina" : _SafeStr_7179);
         }
      }
      
      public function get playTestMode() : Boolean
      {
         return _playTestMode;
      }
      
      public function setPlayTestMode(param1:Boolean, param2:Boolean = false, param3:Boolean = false) : void
      {
         var _loc5_:String = null;
         var _loc4_:WiredMenuSettingsTab = null;
         var _loc6_:IRoomSession = roomEvents.roomSession;
         if(_loc6_ != null)
         {
            _loc6_.playTestMode = param1;
         }
         if(_playTestMode != param1 && param2)
         {
            _playTestMode = param1;
            _loc5_ = "wiredmenu.settings.preferences.notification.playtest." + (param1 ? "enabled" : "disabled");
            roomEvents.notifications.addItem(localizationManager.getLocalization(_loc5_),"info","icon_wired_notification_png","wiredmenu/open/settings");
            if(param3)
            {
               sendPreferences();
               if(_SafeStr_4550 != null)
               {
                  _loc4_ = _SafeStr_4550.activeTab as WiredMenuSettingsTab;
                  if(_loc4_ == null)
                  {
                     return;
                  }
                  _loc4_.updatePreferencesUI();
               }
            }
         }
      }
      
      public function furniSelected(param1:int) : void
      {
         if(!isEnabled || _SafeStr_4550 == null || _SafeStr_4550.disposed)
         {
            return;
         }
         if(_SafeStr_4550.activeTabId == WiredMenuTabConfigs.TAB_INSPECTION_ID)
         {
            (_SafeStr_4550.activeTab as WiredMenuInspectionTab).inspectFurni(param1);
         }
      }
      
      public function userSelected(param1:int) : void
      {
         if(!isEnabled || _SafeStr_4550 == null || _SafeStr_4550.disposed)
         {
            return;
         }
         if(_SafeStr_4550.activeTabId == WiredMenuTabConfigs.TAB_INSPECTION_ID)
         {
            (_SafeStr_4550.activeTab as WiredMenuInspectionTab).inspectUser(param1);
         }
      }
      
      public function sendPreferences() : void
      {
         send(new _SafeCls_3700(wiredMenuButton,wiredInspectButton,playTestMode,wiredWhisperDisabled,showAllNotifications,uiStyle));
      }
      
      public function hasUIOpen() : Boolean
      {
         return _SafeStr_4550 != null && _SafeStr_4550.isShowing();
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_5769 = true;
         if(_SafeStr_7192)
         {
            _SafeStr_7192.dispose();
            _SafeStr_7192 = null;
         }
         if(_SafeStr_7345)
         {
            _SafeStr_7345.dispose();
            _SafeStr_7345 = null;
         }
         if(_SafeStr_5525)
         {
            _SafeStr_5525.dispose();
            _SafeStr_5525 = null;
         }
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         _messageEvents = null;
         _communicationManager = null;
         _sessionDataManager = null;
         _windowManager = null;
         _localizationManager = null;
         _roomEngine = null;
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
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get avatarRenderManager() : _SafeCls_581
      {
         return _avatarRenderManager;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      public function get view() : WiredMenuView
      {
         return _SafeStr_4550;
      }
      
      public function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function get variablesSynchronizer() : WiredVariablesSynchronizer
      {
         return _roomEvents.variablesSynchronizer;
      }
      
      public function get roomLogListController() : WiredRoomLogListController
      {
         return _SafeStr_5525;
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
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1885 = "_-J26"
 * @identifier _SafeCls_2139 = "_-L1L"
 * @identifier _SafeCls_2783 = "_-7d"
 * @identifier _SafeCls_3125 = "_-91H"
 * @identifier _SafeCls_3700 = "_-h1H"
 * @identifier _SafeCls_3768 = "_-d1K"
 * @identifier _SafeCls_3890 = "_-P1c"
 * @identifier _SafePkg_2140 = "_-G1B"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafePkg_2737 = "_-ub"
 * @identifier _SafePkg_3891 = "_-X1O"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4603 = "_-U2K"
 * @identifier _SafeStr_5525 = "_-i1P"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7179 = "_-x1F"
 * @identifier _SafeStr_7192 = "_-kS"
 * @identifier _SafeStr_7345 = "_-CY"
 * @identifier _SafeStr_7662 = "_-QJ"
 * @identifier _SafeStr_7751 = "_-VU"
 * @identifier _SafeStr_7790 = "_-bZ"
 * @identifier _SafeStr_7904 = "_-62j"
 * @identifier _SafeStr_8145 = "_-W1a"
 * @identifier _SafeStr_8158 = "_-W2g"
 */
