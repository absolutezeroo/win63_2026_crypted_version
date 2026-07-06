package com.sulake.habbo.navigator
{
   import _SafePkg_1731._SafeCls_2185;
   import _SafePkg_1845._SafeCls_2107;
   import _SafePkg_1845._SafeCls_1844;
   import _SafePkg_1845._SafeCls_2012;
   import _SafePkg_1845._SafeCls_2049;
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_2091._SafeCls_2113;
   import _SafePkg_1814._SafeCls_2232;
   import _SafePkg_1814._SafeCls_2204;
   import _SafePkg_1814._SafeCls_1856;
   import _SafePkg_1814._SafeCls_1813;
   import _SafePkg_1789._SafeCls_1949;
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_1804._SafeCls_1803;
   import _SafePkg_1804._SafeCls_2162;
   import _SafePkg_1733._SafeCls_1999;
   import _SafePkg_1733._SafeCls_1732;
   import _SafePkg_1733._SafeCls_1897;
   import _SafePkg_1733._SafeCls_1863;
   import _SafePkg_1733._SafeCls_1915;
   import _SafePkg_1733._SafeCls_1833;
   import _SafePkg_1733._SafeCls_2203;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.navigator.cache.NavigatorCache;
   import com.sulake.habbo.navigator.context.ContextContainer;
   import com.sulake.habbo.navigator.context.SearchContext;
   import com.sulake.habbo.navigator.context.SearchContextHistoryManager;
   import com.sulake.habbo.navigator.domain.NavigatorData;
   import com.sulake.habbo.navigator.lift.LiftDataContainer;
   import com.sulake.habbo.navigator.transitional.LegacyNavigator;
   import com.sulake.habbo.navigator.view.NavigatorView;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.PerksUpdatedEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.utils.Base64;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboRoomSessionManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboTracking;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.geom.Point;
   
   public class HabboNewNavigator extends _SafeCls_50 implements IHabboNewNavigator, ILinkEventTracker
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
      
      private var _incomingMessages:_SafeCls_2208;
      
      private var _toolbar:IHabboToolbar;
      
      private var _SafeStr_4588:HabboNavigator;
      
      private var _legacyNavigator:LegacyNavigator;
      
      private var _SafeStr_5267:Boolean = false;
      
      private var _SafeStr_4740:NavigatorView;
      
      private var _SafeStr_6196:ContextContainer;
      
      private var _SafeStr_8369:LiftDataContainer;
      
      private var _SafeStr_7172:SearchContextHistoryManager;
      
      private var _currentResults:_SafeCls_1844;
      
      private var _groupDetails:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_7163:_SafeCls_481 = new _SafeCls_481();
      
      private var _collapsedCategories:Vector.<String> = new Vector.<String>(0);
      
      private var _navigatorCache:NavigatorCache;
      
      private var _lastSearchCode:String = "official_view";
      
      private var _SafeStr_8179:String = "";
      
      private var _SafeStr_9057:String = "";
      
      private var _SafeStr_6813:int = -1;
      
      private var _SafeStr_7647:Boolean = false;
      
      private var _noPushToHistoryDueToNavigation:Boolean = false;
      
      public function HabboNewNavigator(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _legacyNavigator = new LegacyNavigator(this,_SafeStr_4588);
      }
      
      public static function getEventLogExtraStringFromSearch(param1:String, param2:String) : String
      {
         return param1 + (param2 == "" ? "" : ":" + param2);
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get communication() : _SafeCls_73
      {
         return _communication;
      }
      
      public function get sessionData() : ISessionDataManager
      {
         return _sessionData;
      }
      
      public function get roomSessionManager() : IRoomSessionManager
      {
         return _roomSessionManager;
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
         }),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_93):void
         {
            _SafeStr_4588 = HabboNavigator(param1);
            if(_legacyNavigator)
            {
               _legacyNavigator.oldNavigator = _SafeStr_4588;
            }
         },true)]);
      }
      
      override protected function initComponent() : void
      {
         _incomingMessages = new _SafeCls_2208(this);
         context.addLinkEventTracker(this);
         _SafeStr_4740 = new NavigatorView(this);
         _SafeStr_6196 = new ContextContainer(this);
         _SafeStr_7172 = new SearchContextHistoryManager(this);
         _SafeStr_8369 = new LiftDataContainer(this);
         _navigatorCache = new NavigatorCache();
         _communication.connection.send(new _SafeCls_1833());
         _SafeStr_5267 = true;
      }
      
      private function onHabboToolbarEvent(param1:HabboToolbarEvent) : void
      {
         if(param1.type == "HTE_TOOLBAR_CLICK")
         {
            var _loc2_:String = param1.iconId;
            if("HTIE_ICON_NAVIGATOR" === _loc2_)
            {
               toggle();
            }
         }
      }
      
      public function initialize(param1:_SafeCls_2232) : void
      {
         _SafeStr_6196.initialize(param1);
      }
      
      public function onSearchResult(param1:_SafeCls_1844) : void
      {
         _SafeStr_7647 = false;
         _currentResults = param1;
         extractRoomNamesFromResults(param1.resultSet);
         if(!_noPushToHistoryDueToNavigation)
         {
            _SafeStr_7172.addSearchContextAtCurrentOffset(new SearchContext(param1.searchCodeOriginal,param1.filteringData));
         }
         _navigatorCache.put(param1.searchCodeOriginal + "/" + param1.filteringData,param1);
         _noPushToHistoryDueToNavigation = false;
         if(_SafeStr_4740.visible)
         {
            _SafeStr_4740.onSearchResults(param1,_SafeStr_9057);
         }
      }
      
      private function extractRoomNamesFromResults(param1:_SafeCls_2107) : void
      {
         _SafeStr_7163 = new _SafeCls_481();
         for each(var _loc2_ in param1.blocks)
         {
            for each(var _loc3_ in _loc2_.guestRooms)
            {
               _SafeStr_7163.add(_loc3_.flatId,_loc3_.roomName);
            }
         }
      }
      
      public function get newResultsRendered() : Boolean
      {
         return _SafeStr_7647;
      }
      
      public function set newResultsRendered(param1:Boolean) : void
      {
         _SafeStr_7647 = param1;
      }
      
      public function onLiftedRooms(param1:_SafeCls_1813) : void
      {
         _SafeStr_8369.setLiftedRooms(param1.liftedRooms);
         _SafeStr_4740.refreshLiftedRooms();
      }
      
      public function onPreferences(param1:_SafeCls_1856) : void
      {
         _SafeStr_4740.setInitialWindowDimensions(param1.windowX,param1.windowY,param1.windowHeight,param1.leftPaneHidden,param1.resultsMode);
      }
      
      public function onSavedSearches(param1:_SafeCls_2204) : void
      {
         _SafeStr_6196.savedSearches = param1.savedSearches.concat(new Vector.<_SafeCls_2049>(0));
         _SafeStr_4740.onSavedSearches(_SafeStr_6196.savedSearches);
      }
      
      public function onGroupDetails(param1:_SafeCls_2185) : void
      {
         if(_groupDetails.hasKey(param1.groupId))
         {
            _groupDetails.remove(param1.groupId);
         }
         _groupDetails.add(param1.groupId,param1);
         _SafeStr_4740.onGroupDetailsArrived(param1.groupId);
      }
      
      public function onCollapsedCategories(param1:Vector.<String>) : void
      {
         _collapsedCategories = param1.concat();
      }
      
      public function get collapsedCategories() : Vector.<String>
      {
         return _collapsedCategories;
      }
      
      public function getCachedGroupDetails(param1:int) : _SafeCls_2185
      {
         return _groupDetails.getValue(param1);
      }
      
      public function goBack() : void
      {
         if(_SafeStr_7172.hasPrevious)
         {
            _noPushToHistoryDueToNavigation = true;
            performSearchByContext(_SafeStr_7172.getPreviousSearchContextAndGoBack());
         }
         trackEventLog("browse.back","Results");
      }
      
      public function performLastSearch() : void
      {
         if(_lastSearchCode != null && _SafeStr_8179 != null)
         {
            _navigatorCache.removeEntry(_lastSearchCode + "/" + _SafeStr_8179);
            performSearch(_lastSearchCode,_SafeStr_8179);
         }
      }
      
      public function performSearch(param1:String, param2:String = "", param3:String = "") : void
      {
         _SafeStr_4740.isBusy = true;
         _SafeStr_9057 = param3;
         var _loc4_:_SafeCls_1844 = _navigatorCache.getEntry(param1 + "/" + param2);
         if(_loc4_ != null)
         {
            onSearchResult(_loc4_);
         }
         else
         {
            _lastSearchCode = param1;
            _SafeStr_8179 = param2;
            _communication.connection.send(new _SafeCls_1897(param1,param2));
            trackEventLog("search","Search",getEventLogExtraStringFromSearch(param1,param2));
         }
         open();
      }
      
      public function performSearchByContext(param1:SearchContext) : void
      {
         performSearch(param1.searchCode,param1.filtering);
      }
      
      public function addSavedSearch(param1:String, param2:String) : void
      {
         if(_currentResults != null)
         {
            _communication.connection.send(new _SafeCls_1915(param1,param2));
         }
         trackEventLog("savedsearch.add","SavedSearch",getEventLogExtraStringFromSearch(param1,param2));
         _SafeStr_4740.setLeftPaneVisibility(true);
      }
      
      public function deleteSavedSearch(param1:int) : void
      {
         _communication.connection.send(new _SafeCls_1999(param1));
         trackEventLog("savedsearch.delete","SavedSearch");
      }
      
      private function onPerksUpdated(param1:PerksUpdatedEvent) : void
      {
         if(!_sessionData.isPerkAllowed("NAVIGATOR_PHASE_TWO_2014"))
         {
            context.removeLinkEventTracker(this);
            if(_SafeStr_5267)
            {
               _incomingMessages.removeLegacyMessageListeners();
               close();
            }
            return;
         }
         if(!_SafeStr_5267)
         {
            initComponent();
         }
         else if(_sessionData.isPerkAllowed("NAVIGATOR_PHASE_TWO_2014"))
         {
            _incomingMessages.addMessageListeners();
         }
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
                        _legacyNavigator.goToPrivateRoom(_loc3_);
                        break;
                     }
                     communication.connection.send(new _SafeCls_1803(_loc2_[2]));
                     break;
                  }
                  _legacyNavigator.goToHomeRoom();
               }
               break;
            case "search":
               if(_loc2_.length > 2)
               {
                  performSearch("hotel_view",_loc2_[2]);
               }
               break;
            case "tag":
               if(_loc2_.length > 2)
               {
                  performSearch("hotel_view",_loc2_[2]);
               }
               break;
            case "tab":
               if(_loc2_.length > 2)
               {
                  performSearch(getSearchCodeForTabLink(_loc2_[2]));
               }
               break;
            case "report":
               if(_loc2_.length > 3)
               {
                  _legacyNavigator.reportRoomFromWeb(_loc2_[2],Base64.decode(_loc2_[3]));
               }
               break;
            case "ask_forward":
               if(_loc2_.length > 2)
               {
                  _SafeStr_6813 = int(_loc2_[2]);
                  _communication.connection.send(new _SafeCls_2162(_SafeStr_6813,false,false));
               }
               break;
            default:
               _SafeCls_51.log("Navigator unknown link-type received: " + _loc2_[1]);
         }
      }
      
      private function getSearchCodeForTabLink(param1:String) : String
      {
         var _loc2_:String = param1;
         if("me" !== _loc2_)
         {
            return param1;
         }
         return "myworld_view";
      }
      
      public function onRoomInfo(param1:_SafeCls_2172) : void
      {
         var text:String;
         var roomData:_SafeCls_2172 = param1;
         if(_SafeStr_6813 != -1 && roomData.flatId == _SafeStr_6813)
         {
            _SafeStr_6813 = -1;
            text = _localization.getLocalizationWithParams("navigator.forward_confirmation.desc","","room_name",roomData.roomName);
            _windowManager.confirm("${navigator.forward_confirmation.title}",text,0,function(param1:_SafeCls_1786, param2:_SafeCls_1884):void
            {
               param1.dispose();
               if(param2.type == "WE_OK")
               {
                  _legacyNavigator.goToPrivateRoom(roomData.flatId);
               }
            });
         }
      }
      
      public function showOwnRooms() : void
      {
      }
      
      public function showToolbarHover(param1:Point) : void
      {
      }
      
      public function hideToolbarHover(param1:Boolean) : void
      {
      }
      
      public function get isReady() : Boolean
      {
         return _SafeStr_6196 != null && _SafeStr_6196.isReady();
      }
      
      public function get contextContainer() : ContextContainer
      {
         return _SafeStr_6196;
      }
      
      public function get searchContextHistoryManager() : SearchContextHistoryManager
      {
         return _SafeStr_7172;
      }
      
      public function get liftDataContainer() : LiftDataContainer
      {
         return _SafeStr_8369;
      }
      
      public function get currentResults() : _SafeCls_1844
      {
         return _currentResults;
      }
      
      public function goToRoom(param1:int, param2:String = "mainview") : void
      {
         communication.connection.send(new _SafeCls_2162(param1,false,true));
         _SafeStr_4740.visible = false;
         var _loc3_:String = _SafeStr_7163.getValue(param1);
         trackEventLog("go",param2,!_loc3_ ? "" : _loc3_,param1);
      }
      
      public function getExtendedProfile(param1:int) : void
      {
         communication.connection.send(new _SafeCls_2154(param1));
      }
      
      public function get imageLibraryBaseUrl() : String
      {
         return context.configuration.getProperty("image.library.url");
      }
      
      public function performTagSearch(param1:String) : void
      {
         performSearch("hotel_view","tag:" + param1);
      }
      
      public function createRoom() : void
      {
         _legacyNavigator.roomCreateViewCtrl.show();
      }
      
      public function open() : void
      {
         if(_SafeStr_4740 == null)
         {
            return;
         }
         if(!_SafeStr_4740.visible)
         {
            _SafeStr_4740.visible = true;
         }
      }
      
      public function close() : void
      {
         if(_SafeStr_4740.visible)
         {
            _SafeStr_4740.visible = false;
         }
      }
      
      public function toggle() : void
      {
         if(_SafeStr_4740 == null)
         {
            return;
         }
         _SafeStr_4740.visible = !_SafeStr_4740.visible;
         if(_SafeStr_4740.visible)
         {
            performLastSearch();
         }
      }
      
      public function get mainWindow() : _SafeCls_2110
      {
         return _SafeStr_4740.mainWindow;
      }
      
      public function refresh() : void
      {
         if(_currentResults)
         {
            _SafeStr_4740.onSearchResults(_currentResults);
         }
      }
      
      public function get legacyNavigator() : _SafeCls_93
      {
         return _legacyNavigator;
      }
      
      public function get data() : NavigatorData
      {
         return _legacyNavigator.data;
      }
      
      public function sendWindowPreferences(param1:int, param2:int, param3:int, param4:int, param5:Boolean, param6:int) : void
      {
         _communication.connection.send(new _SafeCls_2113(param1,param2,param3,param4,param5,param6));
      }
      
      public function getGuildInfo(param1:int, param2:Boolean = true) : void
      {
         _communication.connection.send(new _SafeCls_1949(param1,param2));
      }
      
      public function sendAddCollapsedCategory(param1:String) : void
      {
         _communication.connection.send(new _SafeCls_2203(param1));
      }
      
      public function sendRemoveCollapsedCategory(param1:String) : void
      {
         _communication.connection.send(new _SafeCls_1863(param1));
      }
      
      public function goToHomeRoom() : void
      {
         goToRoom(_legacyNavigator.data.homeRoomId,"external");
      }
      
      public function trackEventLog(param1:String, param2:String, param3:String = "", param4:int = 0) : void
      {
         if(_tracking)
         {
            _tracking.trackEventLog("NewNavigator",param2,param1,param3,param4);
         }
      }
      
      public function get view() : NavigatorView
      {
         return _SafeStr_4740;
      }
      
      public function toggleSearchCodeViewMode(param1:String, param2:int) : void
      {
         _communication.connection.send(new _SafeCls_1732(param1,param2));
         trackEventLog("browse.toggleviewmode","ViewMode","",param2);
      }
      
      public function get habboHelp() : IHabboHelp
      {
         return _habboHelp;
      }
      
      public function performTextSearch(param1:String) : void
      {
      }
      
      public function performGuildBaseSearch() : void
      {
      }
      
      public function performCompetitionRoomsSearch(param1:int, param2:int) : void
      {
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
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1732 = "_-G2O"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1803 = "_-Fo"
 * @identifier _SafeCls_1813 = "_-jw"
 * @identifier _SafeCls_1833 = "_-s1a"
 * @identifier _SafeCls_1844 = "_-G2D"
 * @identifier _SafeCls_1856 = "_-M5"
 * @identifier _SafeCls_1863 = "_-Q1e"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1897 = "_-JJ"
 * @identifier _SafeCls_1915 = "_-R1d"
 * @identifier _SafeCls_1949 = "_-1S"
 * @identifier _SafeCls_1999 = "_-1T"
 * @identifier _SafeCls_2012 = "_-N1i"
 * @identifier _SafeCls_2049 = "_-YH"
 * @identifier _SafeCls_2107 = "_-22j"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2113 = "_-e1I"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2162 = "_-oR"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2185 = "_-R1x"
 * @identifier _SafeCls_2203 = "_-t5"
 * @identifier _SafeCls_2204 = "_-EX"
 * @identifier _SafeCls_2208 = "_-u13"
 * @identifier _SafeCls_2232 = "_-E1Q"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1733 = "_-sI"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_1814 = "_-N2n"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2091 = "_-M1e"
 * @identifier _SafeStr_4588 = "_-PH"
 * @identifier _SafeStr_4740 = "_-E28"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_6196 = "_-jQ"
 * @identifier _SafeStr_6813 = "_-Yr"
 * @identifier _SafeStr_7163 = "_-B2w"
 * @identifier _SafeStr_7172 = "_-P17"
 * @identifier _SafeStr_7647 = "_-L2o"
 * @identifier _SafeStr_8179 = "_-g1G"
 * @identifier _SafeStr_8369 = "_-A2s"
 * @identifier _SafeStr_9057 = "_-F1r"
 */
