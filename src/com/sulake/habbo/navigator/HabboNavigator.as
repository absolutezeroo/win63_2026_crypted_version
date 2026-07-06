package com.sulake.habbo.navigator
{
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_2008._SafeCls_2307;
   import _SafePkg_1804._SafeCls_2158;
   import _SafePkg_1804._SafeCls_1803;
   import _SafePkg_1804._SafeCls_2162;
   import _SafePkg_1804._SafeCls_1889;
   import com.sulake.core.assets.AssetLibraryCollection;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.navigator.domain.NavigatorData;
   import com.sulake.habbo.navigator.domain.Tabs;
   import com.sulake.habbo.navigator.inroom.*;
   import com.sulake.habbo.navigator.mainview.ITransitionalMainViewCtrl;
   import com.sulake.habbo.navigator.mainview.MainViewCtrl;
   import com.sulake.habbo.navigator.mainview.OfficialRoomEntryManager;
   import com.sulake.habbo.navigator.roomsettings.EnforceCategoryCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomCreateViewCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomFilterCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomSettingsCtrl;
   import com.sulake.habbo.navigator.toolbar.ToolbarHoverCtrl;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.PerksUpdatedEvent;
   import com.sulake.habbo.session.events.RoomSessionEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.display.BitmapData;
   import flash.external.ExternalInterface;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class HabboNavigator extends _SafeCls_50 implements _SafeCls_93, _SafeCls_94, ILinkEventTracker
   {
      
      private var _communication:_SafeCls_73;
      
      private var _roomSessionManager:IRoomSessionManager;
      
      private var _windowManager:_SafeCls_63;
      
      private var _localization:_SafeCls_85;
      
      private var _sessionData:ISessionDataManager;
      
      private var _tracking:_SafeCls_72;
      
      private var _catalog:IHabboCatalog;
      
      private var _habboHelp:IHabboHelp;
      
      private var _avatarManager:_SafeCls_581;
      
      private var _SafeStr_4654:MainViewCtrl;
      
      private var _SafeStr_5440:RoomInfoViewCtrl;
      
      private var _SafeStr_5840:RoomCreateViewCtrl;
      
      private var _SafeStr_4556:NavigatorData;
      
      private var _SafeStr_5431:Tabs;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _incomingMessages:_SafeCls_1951;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_6886:RoomSettingsCtrl;
      
      private var _passwordInput:GuestRoomPasswordInput;
      
      private var _SafeStr_5212:GuestRoomDoorbell;
      
      private var _officialRoomEntryManager:OfficialRoomEntryManager;
      
      private var _SafeStr_6672:RoomEventViewCtrl;
      
      private var _SafeStr_8653:RoomEventInfoCtrl;
      
      private var _SafeStr_6801:RoomFilterCtrl;
      
      private var _SafeStr_5581:ToolbarHoverCtrl;
      
      private var _SafeStr_7806:EnforceCategoryCtrl;
      
      private var _SafeStr_9205:Boolean = true;
      
      private var _webRoomReportedName:String = null;
      
      public function HabboNavigator(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _SafeStr_5517 = new AssetLibraryCollection("NavigatorComponent");
         _SafeStr_4556 = new NavigatorData(this);
         _SafeStr_4654 = new MainViewCtrl(this);
         _SafeStr_5440 = new RoomInfoViewCtrl(this);
         _SafeStr_5840 = new RoomCreateViewCtrl(this);
         _passwordInput = new GuestRoomPasswordInput(this);
         _SafeStr_5212 = new GuestRoomDoorbell(this);
         _SafeStr_5431 = new Tabs(this);
         _officialRoomEntryManager = new OfficialRoomEntryManager(this);
         _SafeStr_6672 = new RoomEventViewCtrl(this);
         _SafeStr_8653 = new RoomEventInfoCtrl(this);
         _SafeStr_6801 = new RoomFilterCtrl(this);
         _SafeStr_7806 = new EnforceCategoryCtrl(this);
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get data() : NavigatorData
      {
         return _SafeStr_4556;
      }
      
      public function get mainViewCtrl() : ITransitionalMainViewCtrl
      {
         return _SafeStr_4654;
      }
      
      public function get tabs() : Tabs
      {
         return _SafeStr_5431;
      }
      
      public function get roomInfoViewCtrl() : RoomInfoViewCtrl
      {
         return _SafeStr_5440;
      }
      
      public function get roomCreateViewCtrl() : RoomCreateViewCtrl
      {
         return _SafeStr_5840;
      }
      
      public function get assetLibrary() : _SafeCls_76
      {
         return _SafeStr_5517;
      }
      
      public function get communication() : _SafeCls_73
      {
         return _communication;
      }
      
      public function get roomSettingsCtrl() : RoomSettingsCtrl
      {
         return _SafeStr_6886;
      }
      
      public function get sessionData() : ISessionDataManager
      {
         return _sessionData;
      }
      
      public function get passwordInput() : GuestRoomPasswordInput
      {
         return _passwordInput;
      }
      
      public function get doorbell() : GuestRoomDoorbell
      {
         return _SafeStr_5212;
      }
      
      public function get roomEventViewCtrl() : RoomEventViewCtrl
      {
         return _SafeStr_6672;
      }
      
      public function get officialRoomEntryManager() : OfficialRoomEntryManager
      {
         return _officialRoomEntryManager;
      }
      
      public function get toolbar() : IHabboToolbar
      {
         return _toolbar;
      }
      
      public function get habboHelp() : IHabboHelp
      {
         return _habboHelp;
      }
      
      public function get roomEventInfoCtrl() : RoomEventInfoCtrl
      {
         return _SafeStr_8653;
      }
      
      public function get roomFilterCtrl() : RoomFilterCtrl
      {
         return _SafeStr_6801;
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
      }
      
      public function get enforceCategoryCtrl() : EnforceCategoryCtrl
      {
         return _SafeStr_7806;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communication = param1;
         }),new ComponentDependency(new IIDHabboRoomSessionManager(),function(param1:IRoomSessionManager):void
         {
            _roomSessionManager = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         },false,[{
            "type":"HTE_TOOLBAR_CLICK",
            "callback":onHabboToolbarEvent
         }]),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         },false),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionData = param1;
         },true,[{
            "type":"PUE_perks_updated",
            "callback":onPerksUpdated
         }]),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboTracking(),function(param1:_SafeCls_72):void
         {
            _tracking = param1;
         }),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarManager = param1;
         }),new ComponentDependency(new IIDHabboHelp(),function(param1:IHabboHelp):void
         {
            _habboHelp = param1;
         },false),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _incomingMessages = new _SafeCls_1951(this);
         _roomSessionManager.events.addEventListener("RSE_CREATED",onRoomSessionCreatedEvent);
         if(!_sessionData.isPerkAllowed("NAVIGATOR_PHASE_TWO_2014"))
         {
            context.addLinkEventTracker(this);
         }
         var _loc1_:String = getProperty("navigator.default_tab");
         if(getInteger("new.identity",0) > 0)
         {
            _loc1_ = getProperty("new.identity.navigator.default_tab");
         }
         tabs.setSelectedTab(Tabs.tabIdFromName(_loc1_,2));
         _SafeStr_6886 = new RoomSettingsCtrl(this);
         if(ExternalInterface.available)
         {
            ExternalInterface.addCallback("openroom",enterRoomWebRequest);
         }
      }
      
      public function enterRoomWebRequest(param1:String, param2:Boolean = false, param3:String = null) : void
      {
         _SafeStr_9205 = param2;
         _webRoomReportedName = param3;
         send(new _SafeCls_1889(param1));
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_4654)
         {
            _SafeStr_4654.dispose();
            _SafeStr_4654 = null;
         }
         if(_roomSessionManager != null)
         {
            _roomSessionManager.events.removeEventListener("RSE_CREATED",onRoomSessionCreatedEvent);
         }
         context.removeLinkEventTracker(this);
         if(_toolbar != null && _toolbar.events != null)
         {
            _toolbar.events.removeEventListener("HTE_TOOLBAR_CLICK",onHabboToolbarEvent);
         }
         if(_SafeStr_5440)
         {
            _SafeStr_5440.dispose();
            _SafeStr_5440 = null;
         }
         if(_SafeStr_6801)
         {
            _SafeStr_6801.dispose();
            _SafeStr_6801 = null;
         }
         if(_SafeStr_5840)
         {
            _SafeStr_5840.dispose();
            _SafeStr_5840 = null;
         }
         if(_officialRoomEntryManager)
         {
            _officialRoomEntryManager.dispose();
            _officialRoomEntryManager = null;
         }
         if(_SafeStr_6672)
         {
            _SafeStr_6672.dispose();
            _SafeStr_6672 = null;
         }
         if(_SafeStr_6886)
         {
            _SafeStr_6886.dispose();
            _SafeStr_6886 = null;
         }
         if(_SafeStr_5581)
         {
            _SafeStr_5581.dispose();
            _SafeStr_5581 = null;
         }
         super.dispose();
      }
      
      public function startRoomCreation() : void
      {
         _SafeStr_5840.show();
      }
      
      public function goToPrivateRoom(param1:int) : void
      {
         send(new _SafeCls_2162(param1,false,true));
      }
      
      public function removeRoomRights(param1:int) : void
      {
         send(new _SafeCls_2158(param1));
      }
      
      public function hasRoomRightsButIsNotOwner(param1:int) : Boolean
      {
         var _loc2_:IRoomSession = null;
         if(_roomSessionManager)
         {
            _loc2_ = _roomSessionManager.getSession(param1);
            return _loc2_.roomControllerLevel == 1 && !_loc2_.isRoomOwner;
         }
         return false;
      }
      
      public function goToRoomNetwork(param1:int, param2:Boolean) : void
      {
         var _loc3_:int = 0;
         if(_roomSessionManager)
         {
            _SafeStr_5440.close();
            _loc3_ = 0;
            if(param2 && _SafeStr_4556.homeRoomId > 0)
            {
               _loc3_ = _SafeStr_4556.homeRoomId;
            }
            _roomSessionManager.gotoRoomNetwork(param1,_loc3_);
         }
      }
      
      public function goToRoom(param1:int, param2:Boolean, param3:String = "", param4:int = -1, param5:Boolean = false) : void
      {
         var _loc6_:int = 0;
         if(_roomSessionManager)
         {
            _SafeCls_51.log("[HabboNavigator] Go to room: " + param1);
            if(param2)
            {
               _SafeStr_4654.close();
            }
            _roomSessionManager.gotoRoom(param1,param3,"",param5);
            if(tabs.getSelected())
            {
               _loc6_ = param4 > -1 ? param4 + 1 : 0;
               switch(tabs.getSelected().id - 1)
               {
                  case 0:
                     trackNavigationDataPoint("Events","go.events",String(param1),_loc6_);
                     break;
                  case 1:
                     trackNavigationDataPoint(tabs.getSelected().tabPageDecorator.filterCategory,"go.rooms",String(param1),_loc6_);
                     break;
                  case 2:
                     trackNavigationDataPoint(tabs.getSelected().tabPageDecorator.filterCategory,"go.me",String(param1),_loc6_);
                     break;
                  case 3:
                     trackNavigationDataPoint(tabs.getSelected().tabPageDecorator.filterCategory,"go.official",String(param1),_loc6_);
                     break;
                  case 4:
                     trackNavigationDataPoint("Search","go.search",String(param1),_loc6_);
               }
            }
         }
         else
         {
            _SafeCls_51.log("[HabboNavigator] Room Session Manager is not initialized. Can not enter: " + param1);
         }
      }
      
      public function goToHomeRoom() : Boolean
      {
         if(this._SafeStr_4556.homeRoomId < 1)
         {
            _SafeCls_51.log("No home room set while attempting to go to home room");
            return false;
         }
         this.goToRoom(this._SafeStr_4556.homeRoomId,true);
         return true;
      }
      
      public function send(param1:IMessageComposer, param2:Boolean = false) : void
      {
         _communication.connection.send(param1);
      }
      
      public function getXmlWindow(param1:String, param2:uint = 1) : _SafeCls_1728
      {
         var _loc5_:_SafeCls_1742 = null;
         var _loc3_:XmlAsset = null;
         var _loc4_:_SafeCls_1728 = null;
         try
         {
            _loc5_ = assets.getAssetByName(param1 + "_xml");
            _loc3_ = XmlAsset(_loc5_);
            _loc4_ = _windowManager.buildFromXML(XML(_loc3_.content),param2);
         }
         catch(e:Error)
         {
            ErrorReportStorage.addDebugData("HabboNavigator","Failed to build window " + param1 + "_xml, " + _loc5_ + ", " + _windowManager + "!");
            throw e;
         }
         return _loc4_;
      }
      
      public function getText(param1:String) : String
      {
         var _loc2_:String = _localization.getLocalization(param1);
         if(_loc2_ == null || _loc2_ == "")
         {
            _loc2_ = param1;
         }
         return _loc2_;
      }
      
      public function registerParameter(param1:String, param2:String, param3:String) : String
      {
         return _localization.registerParameter(param1,param2,param3);
      }
      
      public function getButton(param1:String, param2:String, param3:Function, param4:int = 0, param5:int = 0, param6:int = 0) : _SafeCls_2133
      {
         var _loc8_:BitmapData = getButtonImage(param2);
         var _loc7_:_SafeCls_2133 = _SafeCls_2133(_windowManager.createWindow(param1,"",21,0,1 | 0x10,new Rectangle(param4,param5,_loc8_.width,_loc8_.height),param3,param6));
         _loc7_.bitmap = _loc8_;
         _loc7_.disposesBitmap = false;
         return _loc7_;
      }
      
      public function refreshButton(param1:_SafeCls_1828, param2:String, param3:Boolean, param4:Function, param5:int, param6:String = null) : void
      {
         if(!param6)
         {
            param6 = param2;
         }
         var _loc7_:_SafeCls_2133 = param1.findChildByName(param2) as _SafeCls_2133;
         if(!_loc7_)
         {
            _SafeCls_51.log("Could not locate button in navigator: " + param2);
         }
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
         param1.disposesBitmap = false;
         param1.width = param1.bitmap.width;
         param1.height = param1.bitmap.height;
      }
      
      public function getButtonImage(param1:String, param2:String = "_png") : BitmapData
      {
         var _loc4_:String = param1 + param2;
         var _loc7_:_SafeCls_1742 = assets.getAssetByName(_loc4_);
         var _loc5_:BitmapDataAsset = BitmapDataAsset(_loc7_);
         return BitmapData(_loc5_.content);
      }
      
      private function onRoomSessionCreatedEvent(param1:RoomSessionEvent) : void
      {
         if(_roomSessionManager && _SafeStr_5440)
         {
            _SafeStr_5440.close();
         }
      }
      
      public function openCatalogClubPage(param1:String) : void
      {
         if(_catalog == null)
         {
            return;
         }
         _catalog.openClubCenter();
      }
      
      public function openCatalogRoomAdsPage() : void
      {
         if(_catalog == null)
         {
            return;
         }
         _catalog.openCatalogPage("room_ad");
      }
      
      public function openCatalogRoomAdsExtendPage(param1:String, param2:String, param3:Date, param4:int) : void
      {
         if(_catalog == null)
         {
            return;
         }
         var _loc5_:String = _SafeStr_4556.enteredGuestRoom.roomName;
         _catalog.openRoomAdCatalogPageInExtendedMode("room_ad",param1,param2,_loc5_,param3,param4);
      }
      
      private function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type == "HTE_TOOLBAR_CLICK")
         {
            switch(param1.iconId)
            {
               case "HTIE_ICON_ROOMINFO":
                  toggleRoomInfoVisibility();
                  break;
               case "HTIE_ICON_NAVIGATOR_ME_TAB":
                  showOwnRooms();
                  break;
               case "HTIE_ICON_GAMES":
                  if(getBoolean("game.center.enabled"))
                  {
                     closeNavigator();
                  }
                  break;
               case "HTIE_ICON_HOME":
                  goToHomeRoom();
            }
         }
      }
      
      public function toggleRoomInfoVisibility() : void
      {
         if(_SafeStr_5840)
         {
            _SafeStr_5440.toggle();
         }
      }
      
      public function performTagSearch(param1:String) : void
      {
         if(_SafeStr_4654 == null)
         {
            return;
         }
         if(param1.indexOf(" ") != -1)
         {
            param1 = "\"" + param1 + "\"";
         }
         _SafeStr_4654.startSearch(5,9,param1);
         trackNavigationDataPoint("Search","search.tag",param1);
         _SafeStr_4654.mainWindow.activate();
      }
      
      public function performTextSearch(param1:String) : void
      {
         if(_SafeStr_4654 == null)
         {
            return;
         }
         _SafeStr_4654.startSearch(5,8,param1);
         trackNavigationDataPoint("Search","search",param1);
         _SafeStr_4654.mainWindow.activate();
         _SafeStr_4654.searchInput.searchStr.setText(param1);
      }
      
      public function performCompetitionRoomsSearch(param1:int, param2:int) : void
      {
         if(_SafeStr_4654 == null || _SafeStr_4556 != null && _SafeStr_4556.isLoading())
         {
            return;
         }
         _SafeStr_4556.competitionRoomsData = new _SafeCls_2307(null,param1,param2);
         _SafeStr_4654.startSearch(5,15,"");
         _SafeStr_4654.mainWindow.activate();
         _SafeStr_4654.searchInput.searchStr.setText("");
      }
      
      public function performGuildBaseSearch() : void
      {
         if(_SafeStr_4654 == null)
         {
            return;
         }
         _SafeStr_4654.startSearch(5,14,"");
         _SafeStr_4654.mainWindow.activate();
         _SafeStr_4654.searchInput.searchStr.setText("");
      }
      
      public function showOwnRooms() : void
      {
         if(_SafeStr_4654 == null)
         {
            return;
         }
         _SafeStr_4654.startSearch(3,5);
         _SafeStr_5431.getTab(3).tabPageDecorator.tabSelected();
      }
      
      public function showFavouriteRooms() : void
      {
         showMeTab(6);
      }
      
      public function showHistoryRooms() : void
      {
         showMeTab(7);
      }
      
      public function showFrequentRooms() : void
      {
         showMeTab(23);
      }
      
      private function showMeTab(param1:int) : void
      {
         if(_SafeStr_4654 == null)
         {
            return;
         }
         _SafeStr_4654.startSearch(3,param1);
         _SafeStr_5431.getTab(3).tabPageDecorator.setSubSelection(param1);
      }
      
      public function trackNavigationDataPoint(param1:String, param2:String, param3:String = "", param4:int = 0) : void
      {
         if(_tracking)
         {
            _tracking.trackEventLog("Navigation",param1,param2,param3,param4);
         }
      }
      
      public function trackGoogle(param1:String, param2:String, param3:int = -1) : void
      {
         if(_tracking)
         {
            _tracking.trackGoogle(param1,param2,param3);
         }
      }
      
      public function get tracking() : _SafeCls_72
      {
         return _tracking;
      }
      
      public function openNavigator(param1:Point = null) : void
      {
      }
      
      public function closeNavigator() : void
      {
         _SafeStr_4654.close();
      }
      
      public function goToMainView() : void
      {
         _SafeStr_5840.hide();
         _SafeStr_5440.close();
      }
      
      public function get homeRoomId() : int
      {
         return _SafeStr_4556 ? _SafeStr_4556.homeRoomId : -1;
      }
      
      public function get webRoomReport() : Boolean
      {
         return _SafeStr_9205;
      }
      
      public function get webRoomReportedName() : String
      {
         return _webRoomReportedName;
      }
      
      public function get enteredGuestRoomData() : _SafeCls_2172
      {
         if(_SafeStr_4556)
         {
            return _SafeStr_4556.enteredGuestRoom;
         }
         return null;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      public function get linkPattern() : String
      {
         return "navigator/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         switch(_loc2_[1])
         {
            case "goto":
               if(_loc2_.length > 2)
               {
                  var _loc4_:* = _loc2_[2];
                  if("home" !== _loc4_)
                  {
                     _loc3_ = int(_loc2_[2]);
                     if(_loc3_ > 0)
                     {
                        goToPrivateRoom(_loc3_);
                        break;
                     }
                     send(new _SafeCls_1803(_loc2_[2]));
                     break;
                  }
                  goToHomeRoom();
               }
               break;
            case "search":
               if(_loc2_.length > 2)
               {
                  performTextSearch(_loc2_[2]);
               }
               break;
            case "tag":
               if(_loc2_.length > 2)
               {
                  performTagSearch(_loc2_[2]);
               }
               break;
            case "tab":
               if(_loc2_.length > 2)
               {
                  tabs.setSelectedTab(Tabs.tabIdFromName(_loc2_[2],2));
                  openNavigator(null);
               }
               break;
            case "report":
               if(_loc2_.length > 3)
               {
                  enterRoomWebRequest(_loc2_[2],true,_loc2_[3]);
               }
               break;
            default:
               _SafeCls_51.log("Navigator unknown link-type received: " + _loc2_[1]);
         }
      }
      
      private function onPerksUpdated(param1:PerksUpdatedEvent) : void
      {
         if(!_sessionData.isPerkAllowed("NAVIGATOR_PHASE_TWO_2014"))
         {
            if(_SafeStr_4654 && _SafeStr_4654.isPhaseOneNavigator != isPerkAllowed("NAVIGATOR_PHASE_ONE_2014"))
            {
               _SafeStr_4654.close();
            }
            context.addLinkEventTracker(this);
         }
         else
         {
            context.removeLinkEventTracker(this);
         }
      }
      
      public function showToolbarHover(param1:Point) : void
      {
         if(!_SafeStr_5581)
         {
            _SafeStr_5581 = new ToolbarHoverCtrl(this);
         }
         _SafeStr_5581.show(param1);
      }
      
      public function hideToolbarHover(param1:Boolean) : void
      {
         if(!_SafeStr_5581)
         {
            return;
         }
         if(param1)
         {
            _SafeStr_5581.hideDelayed();
         }
         else
         {
            _SafeStr_5581.hide();
         }
      }
      
      public function isPerkAllowed(param1:String) : Boolean
      {
         if(_sessionData)
         {
            return _sessionData.isPerkAllowed(param1);
         }
         return false;
      }
      
      public function canRateRoom() : Boolean
      {
         if(!data)
         {
            return false;
         }
         return data.canRate;
      }
      
      public function isRoomFavorite(param1:int) : Boolean
      {
         if(!data)
         {
            return false;
         }
         return data.isRoomFavourite(param1);
      }
      
      public function isRoomHome(param1:int) : Boolean
      {
         if(!data)
         {
            return false;
         }
         return data.isRoomHome(param1);
      }
      
      public function get visibleEventCategories() : Array
      {
         if(!data)
         {
            return [];
         }
         return data.visibleEventCategories;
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
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1803 = "_-Fo"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1889 = "_-z7"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2158 = "_-C2u"
 * @identifier _SafeCls_2162 = "_-oR"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2307 = "_-G2W"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4654 = "_-8u"
 * @identifier _SafeStr_5212 = "_-TM"
 * @identifier _SafeStr_5431 = "_-v4"
 * @identifier _SafeStr_5440 = "_-K1k"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_5581 = "_-S2n"
 * @identifier _SafeStr_5840 = "_-u1Z"
 * @identifier _SafeStr_6672 = "_-HW"
 * @identifier _SafeStr_6801 = "_-IJ"
 * @identifier _SafeStr_6886 = "_-p1S"
 * @identifier _SafeStr_7806 = "_-81x"
 * @identifier _SafeStr_8653 = "_-mN"
 * @identifier _SafeStr_9205 = "_-mf"
 */
