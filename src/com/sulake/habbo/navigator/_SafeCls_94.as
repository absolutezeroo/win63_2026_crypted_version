package com.sulake.habbo.navigator
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.navigator.domain.NavigatorData;
   import com.sulake.habbo.navigator.domain.Tabs;
   import com.sulake.habbo.navigator.inroom.RoomEventInfoCtrl;
   import com.sulake.habbo.navigator.inroom.RoomEventViewCtrl;
   import com.sulake.habbo.navigator.inroom.RoomInfoViewCtrl;
   import com.sulake.habbo.navigator.mainview.ITransitionalMainViewCtrl;
   import com.sulake.habbo.navigator.mainview.OfficialRoomEntryManager;
   import com.sulake.habbo.navigator.roomsettings.EnforceCategoryCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomCreateViewCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomFilterCtrl;
   import com.sulake.habbo.navigator.roomsettings.RoomSettingsCtrl;
   import com.sulake.habbo.session.IRoomSessionManager;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.utils.Dictionary;
   
   public interface _SafeCls_94 extends _SafeCls_93
   {
      
      function get assets() : _SafeCls_76;
      
      function get windowManager() : _SafeCls_63;
      
      function get data() : NavigatorData;
      
      function get mainViewCtrl() : ITransitionalMainViewCtrl;
      
      function get tabs() : Tabs;
      
      function get roomInfoViewCtrl() : RoomInfoViewCtrl;
      
      function get roomCreateViewCtrl() : RoomCreateViewCtrl;
      
      function get communication() : _SafeCls_73;
      
      function get roomSettingsCtrl() : RoomSettingsCtrl;
      
      function get sessionData() : ISessionDataManager;
      
      function get passwordInput() : GuestRoomPasswordInput;
      
      function get doorbell() : GuestRoomDoorbell;
      
      function get roomEventViewCtrl() : RoomEventViewCtrl;
      
      function get localization() : _SafeCls_85;
      
      function get officialRoomEntryManager() : OfficialRoomEntryManager;
      
      function get toolbar() : IHabboToolbar;
      
      function get habboHelp() : IHabboHelp;
      
      function get roomEventInfoCtrl() : RoomEventInfoCtrl;
      
      function get roomFilterCtrl() : RoomFilterCtrl;
      
      function get roomSessionManager() : IRoomSessionManager;
      
      function get enforceCategoryCtrl() : EnforceCategoryCtrl;
      
      function send(param1:IMessageComposer, param2:Boolean = false) : void;
      
      function getXmlWindow(param1:String, param2:uint = 1) : _SafeCls_1728;
      
      function getText(param1:String) : String;
      
      function registerParameter(param1:String, param2:String, param3:String) : String;
      
      function getButton(param1:String, param2:String, param3:Function, param4:int = 0, param5:int = 0, param6:int = 0) : _SafeCls_2133;
      
      function refreshButton(param1:_SafeCls_1828, param2:String, param3:Boolean, param4:Function, param5:int, param6:String = null) : void;
      
      function getButtonImage(param1:String, param2:String = "_png") : BitmapData;
      
      function openCatalogClubPage(param1:String) : void;
      
      function openCatalogRoomAdsPage() : void;
      
      function openCatalogRoomAdsExtendPage(param1:String, param2:String, param3:Date, param4:int) : void;
      
      function showFavouriteRooms() : void;
      
      function showHistoryRooms() : void;
      
      function showFrequentRooms() : void;
      
      function get tracking() : _SafeCls_72;
      
      function goToMainView() : void;
      
      function goToRoom(param1:int, param2:Boolean, param3:String = "", param4:int = -1, param5:Boolean = false) : void;
      
      function isPerkAllowed(param1:String) : Boolean;
      
      function trackGoogle(param1:String, param2:String, param3:int = -1) : void;
      
      function trackNavigationDataPoint(param1:String, param2:String, param3:String = "", param4:int = 0) : void;
      
      function getBoolean(param1:String) : Boolean;
      
      function getInteger(param1:String, param2:int) : int;
      
      function getProperty(param1:String, param2:Dictionary = null) : String;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 */
