package com.sulake.habbo.campaign
{
   import _SafePkg_3360._SafeCls_3359;
   import _SafePkg_3360._SafeCls_3674;
   import _SafePkg_3317._SafeCls_3336;
   import _SafePkg_3317._SafeCls_3459;
   import _SafePkg_3317._SafeCls_3316;
   import _SafePkg_2707._SafeCls_3782;
   import _SafePkg_2707._SafeCls_2706;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.campaign.calendar.CalendarView;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   
   public class HabboCampaigns extends _SafeCls_50 implements ILinkEventTracker
   {
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _windowManager:_SafeCls_63;
      
      private var _catalog:IHabboCatalog;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_5697:CalendarView;
      
      private var _SafeStr_5139:_SafeCls_3459;
      
      private var _SafeStr_6732:int = -1;
      
      private var _SafeStr_8611:Boolean = false;
      
      public function HabboCampaigns(param1:_SafeCls_54, param2:uint, param3:_SafeCls_76)
      {
         super(param1,param2,param3);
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
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         if(false)
         {
            _SafeStr_5139 = new _SafeCls_3459();
            _SafeStr_5139.campaignDays = 24;
            _SafeStr_5139.currentDay = 5;
            _SafeStr_5139.campaignName = "summer";
            _SafeStr_5139.openedDays = new <int>[0,1];
            _SafeStr_5139.missedDays = new <int>[2,3];
            showCalendar();
         }
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_3782(onCampaignCalendarDataMessageEvent));
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2706(onCampaignCalendarDoorOpenedMessageEvent));
         context.addLinkEventTracker(this);
      }
      
      private function onCampaignCalendarDataMessageEvent(param1:_SafeCls_3782) : void
      {
         if(false)
         {
            return;
         }
         var _loc2_:_SafeCls_3316 = param1.getParser();
         _SafeStr_5139 = _loc2_.cloneData();
      }
      
      private function onCampaignCalendarDoorOpenedMessageEvent(param1:_SafeCls_2706) : void
      {
         var _loc2_:_SafeCls_3336 = param1.getParser();
         if(_loc2_.doorOpened)
         {
            showProductNotification(_loc2_.productName,_loc2_.customImage,_loc2_.furnitureClassName);
         }
      }
      
      public function openPackage(param1:int) : void
      {
         _SafeStr_6732 = param1;
         if(false)
         {
            showProductNotification("A1 KUMIANKKA","","duck");
         }
         else
         {
            _communicationManager.connection.send(new _SafeCls_3674(_SafeStr_5139.campaignName,param1));
         }
      }
      
      public function openPackageAsStaff(param1:int) : void
      {
         _SafeStr_6732 = param1;
         if(false)
         {
            showProductNotification("hween_c15_evilcrystal2","targetedoffers/web_offer_credits_small.png","hween_c15_evilcrystal2");
         }
         else
         {
            _communicationManager.connection.send(new _SafeCls_3359(_SafeStr_5139.campaignName,param1));
         }
      }
      
      private function showProductNotification(param1:String, param2:String, param3:String) : void
      {
         var _loc4_:_SafeCls_1908 = _sessionDataManager.getProductData(param1);
         if(_loc4_ != null)
         {
            _SafeStr_5139.openedDays.push(_SafeStr_6732);
            _SafeStr_6732 = -1;
            if(param2 && param2 != "")
            {
               _SafeStr_5697.setReceivedProduct(_loc4_,getImageGalleryUrl() + param2);
            }
            else if(param3 && param3 != "")
            {
               _SafeStr_5697.setReceivedProduct(_loc4_);
               requestIconFromRoomEngine(_SafeStr_5697,param3);
            }
         }
      }
      
      private function requestIconFromRoomEngine(param1:_SafeCls_1739, param2:String) : _SafeCls_2163
      {
         var _loc3_:_SafeCls_2163 = null;
         var _loc4_:_SafeCls_2302 = null;
         _loc4_ = _sessionDataManager.getFloorItemDataByName(param2);
         if(_loc4_)
         {
            _loc3_ = _roomEngine.getFurnitureIcon(_loc4_.id,param1);
         }
         else
         {
            _loc4_ = _sessionDataManager.getWallItemDataByName(param2);
            if(_loc4_)
            {
               _loc3_ = _roomEngine.getWallItemIcon(_loc4_.id,param1);
            }
         }
         if(_loc3_ && _loc3_.data)
         {
            param1.imageReady(_loc3_.id,_loc3_.data);
         }
         return _loc3_;
      }
      
      public function get linkPattern() : String
      {
         return "openView/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         if(_loc2_[1] == "calendar")
         {
            showCalendar();
         }
      }
      
      private function showCalendar() : void
      {
         if(!_SafeStr_5697 && _SafeStr_5139)
         {
            _SafeStr_5697 = new CalendarView(this,_windowManager);
         }
      }
      
      public function hideCalendar() : void
      {
         if(_SafeStr_5697)
         {
            _SafeStr_5697.dispose();
            _SafeStr_5697 = null;
         }
      }
      
      private function getImageGalleryUrl() : String
      {
         return getProperty("image.library.url");
      }
      
      public function get calendarData() : _SafeCls_3459
      {
         return _SafeStr_5139;
      }
      
      public function get isAnyRoomController() : Boolean
      {
         return _sessionDataManager.isAnyRoomController;
      }
      
      public function get localizationManager() : _SafeCls_85
      {
         return _localizationManager;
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
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2706 = "_-a1M"
 * @identifier _SafeCls_3316 = "_-od"
 * @identifier _SafeCls_3336 = "_-32a"
 * @identifier _SafeCls_3359 = "_-X22"
 * @identifier _SafeCls_3459 = "_-9k"
 * @identifier _SafeCls_3674 = "_-Y2c"
 * @identifier _SafeCls_3782 = "_-21Y"
 * @identifier _SafePkg_2707 = "_-wv"
 * @identifier _SafePkg_3317 = "_-N2E"
 * @identifier _SafePkg_3360 = "_-81E"
 * @identifier _SafeStr_5139 = "_-Vg"
 * @identifier _SafeStr_5697 = "_-6U"
 * @identifier _SafeStr_6732 = "_-128"
 * @identifier _SafeStr_8611 = "_-D2Q"
 */
