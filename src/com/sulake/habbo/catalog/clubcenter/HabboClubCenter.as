package com.sulake.habbo.catalog.clubcenter
{
   import _SafePkg_1731._SafeCls_2820;
   import _SafePkg_1731._SafeCls_3294;
   import _SafePkg_3206._SafeCls_3564;
   import _SafePkg_2020._SafeCls_2849;
   import _SafePkg_1749._SafeCls_2457;
   import _SafePkg_1891._SafeCls_2645;
   import _SafePkg_1789._SafeCls_3597;
   import _SafePkg_1716._SafeCls_2115;
   import _SafePkg_2931._SafeCls_3926;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.clubcenter.util.BadgeResolver;
   import com.sulake.habbo.catalog.offers.IOfferCenter;
   import com.sulake.habbo.catalog.offers.IOfferExtension;
   import com.sulake.habbo.catalog.purse._SafeCls_2006;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.BadgeImageReadyEvent;
   import com.sulake.habbo.toolbar.IHabboToolbar;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboToolbar;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.display.Stage;
   import flash.utils.getTimer;
   
   public class HabboClubCenter extends _SafeCls_50 implements ILinkEventTracker, IOfferExtension
   {
      
      private static const USE_FAKE_DATA:Boolean = false;
      
      private static const DATA_UPDATE_INTERVAL_MSEC:int = 10000;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _avatarRenderManager:_SafeCls_581;
      
      private var _windowManager:_SafeCls_63;
      
      private var _catalog:IHabboCatalog;
      
      private var _toolbar:IHabboToolbar;
      
      private var _offerCenter:IOfferCenter;
      
      private var _SafeStr_8121:Boolean = false;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_4550:ClubCenterView;
      
      private var _SafeStr_6696:ClubSpecialInfoBubbleView;
      
      private var _SafeStr_4556:_SafeCls_2820;
      
      private var _SafeStr_10094:int = -10000;
      
      private var _SafeStr_6497:Boolean = false;
      
      private var _SafeStr_5053:String;
      
      private var _SafeStr_7456:int;
      
      private var _SafeStr_7439:Vector.<_SafeCls_481>;
      
      public function HabboClubCenter(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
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
         }),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarRenderManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         }),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         }),new ComponentDependency(new IIDHabboToolbar(),function(param1:IHabboToolbar):void
         {
            _toolbar = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         addMessageEvent(new _SafeCls_2115(onClubGiftInfo));
         addMessageEvent(new _SafeCls_3294(onKickbackInfoMessageEvent));
         addMessageEvent(new _SafeCls_3926(onBadges));
         context.addLinkEventTracker(this);
         if(getBoolean("offers.enabled") && getBoolean("offers.habboclub.enabled"))
         {
            _offerCenter = catalog.getOfferCenter(this);
         }
      }
      
      override public function dispose() : void
      {
         if(_messageEvents != null && _communicationManager != null)
         {
            for each(var _loc1_ in _messageEvents)
            {
               _communicationManager.removeHabboConnectionMessageEvent(_loc1_);
            }
         }
         if(_sessionDataManager != null && _sessionDataManager.events)
         {
            _sessionDataManager.events.removeEventListener("BIRE_BADGE_IMAGE_READY",onBadgeReady);
         }
         if(_offerCenter != null)
         {
            _offerCenter = null;
         }
         removeView();
         _SafeStr_4556 = null;
         _messageEvents = null;
         super.dispose();
      }
      
      public function get linkPattern() : String
      {
         return "habboUI/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 3)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            var _loc3_:* = _loc2_[2];
            if("hccenter" === _loc3_)
            {
               showClubCenter();
            }
         }
      }
      
      private function showClubCenter() : void
      {
         if(!_SafeStr_4550)
         {
            _SafeStr_4550 = new ClubCenterView(this,_windowManager,_sessionDataManager.figure);
         }
         if(updateNeeded())
         {
            updateData();
         }
         else
         {
            populate();
         }
         if(_offerCenter && _SafeStr_4550 && _SafeStr_8121)
         {
            _SafeStr_8121 = false;
            indicateVideoAvailable(true);
         }
      }
      
      public function removeView() : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         removeBreakdown();
         _SafeStr_6497 = false;
      }
      
      public function removeBreakdown() : void
      {
         if(_SafeStr_6696)
         {
            _SafeStr_6696.dispose();
            _SafeStr_6696 = null;
         }
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         if(!_communicationManager)
         {
            return;
         }
         _messageEvents.push(_communicationManager.addHabboConnectionMessageEvent(param1));
      }
      
      private function onKickbackInfoMessageEvent(param1:_SafeCls_3294) : void
      {
         var _loc2_:_SafeCls_2645 = param1.getParser();
         _SafeStr_4556 = _loc2_.data;
         _SafeStr_6497 = false;
         _SafeStr_10094 = getTimer();
         populate();
      }
      
      private function onClubGiftInfo(param1:_SafeCls_2115) : void
      {
         _SafeStr_7456 = param1.getParser().giftsAvailable;
         populate();
      }
      
      private function onBadgeReady(param1:BadgeImageReadyEvent) : void
      {
         if(param1.badgeId != _SafeStr_5053 || !_sessionDataManager)
         {
            return;
         }
         _sessionDataManager.events.removeEventListener("BIRE_BADGE_IMAGE_READY",onBadgeReady);
         populate();
      }
      
      public function onBadges(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_3564 = (param1 as _SafeCls_3926).getParser();
         if(_SafeStr_7439 == null)
         {
            _SafeStr_7439 = new Vector.<_SafeCls_481>(_loc3_.totalFragments,true);
         }
         var _loc4_:_SafeCls_481 = new _SafeCls_481();
         _loc4_.concatenate(_loc3_.currentFragment);
         var _loc2_:_SafeCls_481 = addMessageFragment(_loc4_,_loc3_.totalFragments,_loc3_.fragmentNo,_SafeStr_7439);
         if(!_loc2_)
         {
            return;
         }
         _SafeStr_7439 = null;
         _SafeStr_5053 = BadgeResolver.resolveClubBadgeId(_loc2_.getKeys());
      }
      
      private function updateNeeded() : Boolean
      {
         return !_SafeStr_6497 && getTimer() - _SafeStr_10094 > 10000;
      }
      
      private function updateData() : void
      {
         _SafeStr_6497 = true;
         _communicationManager.connection.send(new _SafeCls_2849());
         _communicationManager.connection.send(new _SafeCls_2457());
         _communicationManager.connection.send(new _SafeCls_3597());
      }
      
      private function populate() : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dataReceived(_SafeStr_4556,getPurse(),getGiftsAvailable(),BadgeResolver.resolveBadgeBitmap(_SafeStr_5053,onBadgeReady,_sessionDataManager));
         }
      }
      
      private function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      private function getPurse() : _SafeCls_2006
      {
         return catalog != null ? catalog.getPurse() : null;
      }
      
      private function getGiftsAvailable() : int
      {
         return _SafeStr_7456;
      }
      
      public function get localization() : _SafeCls_85
      {
         return catalog != null ? catalog.localization : null;
      }
      
      public function get avatarRenderManager() : _SafeCls_581
      {
         return _avatarRenderManager;
      }
      
      public function resolveClubStatus() : String
      {
         if(!catalog)
         {
            return "none";
         }
         var _loc1_:_SafeCls_2006 = getPurse();
         if(_loc1_.clubDays > 0)
         {
            return "active";
         }
         if(_loc1_.pastClubDays > 0 || _loc1_.pastVipDays > 0)
         {
            return "expired";
         }
         return "none";
      }
      
      public function openPurchasePage() : void
      {
         if(catalog)
         {
            catalog.openCatalogPage("hc_membership","NORMAL");
         }
      }
      
      public function openClubGiftPage() : void
      {
         if(catalog)
         {
            catalog.openCatalogPage("club_gifts","NORMAL");
         }
      }
      
      public function showPaydayBreakdownView() : void
      {
         if(_SafeStr_6696)
         {
            removeBreakdown();
            return;
         }
         _SafeStr_6696 = new ClubSpecialInfoBubbleView(this,_windowManager,_SafeStr_4556,_SafeStr_4550.getSpecialCalloutAnchor());
      }
      
      public function openPaydayHelpPage() : void
      {
         context.createLinkEvent("habbopages/hcpayday");
      }
      
      public function openHelpPage() : void
      {
         context.createLinkEvent("habbopages/habboclub");
      }
      
      public function processHotelLink(param1:String) : void
      {
         context.createLinkEvent(param1);
      }
      
      public function isKickbackEnabled() : Boolean
      {
         var _loc1_:String = getProperty("hccenter.activity.enabled");
         if(_loc1_ == null || _loc1_ == "")
         {
            return true;
         }
         return _loc1_ == "1" || _loc1_ == "true";
      }
      
      public function get stage() : Stage
      {
         return context && context.displayObjectContainer ? context.displayObjectContainer.stage : null;
      }
      
      public function getOffers() : void
      {
         _catalog.getHabboClubOffers(3);
      }
      
      public function get offerCenter() : IOfferCenter
      {
         return _offerCenter;
      }
      
      public function indicateRewards() : void
      {
      }
      
      public function indicateVideoAvailable(param1:Boolean) : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.setVideoOfferButtonVisibility(param1,_offerCenter != null && !_offerCenter.showingVideo);
         }
         else
         {
            _SafeStr_8121 = param1;
         }
      }
      
      private function addMessageFragment(param1:_SafeCls_481, param2:int, param3:int, param4:Vector.<_SafeCls_481>) : _SafeCls_481
      {
         if(param2 == 1)
         {
            return param1;
         }
         param4[param3] = param1;
         for each(var _loc5_ in param4)
         {
            if(_loc5_ == null)
            {
               return null;
            }
         }
         var _loc6_:_SafeCls_481 = new _SafeCls_481();
         for each(var _loc7_ in param4)
         {
            _loc6_.concatenate(_loc7_);
            _loc7_.dispose();
         }
         param4 = null;
         return _loc6_;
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
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_2006 = "_-G6"
 * @identifier _SafeCls_2115 = "_-5h"
 * @identifier _SafeCls_2457 = "_-22A"
 * @identifier _SafeCls_2645 = "_-C4"
 * @identifier _SafeCls_2820 = "_-1K"
 * @identifier _SafeCls_2849 = "_-Hq"
 * @identifier _SafeCls_3294 = "_-z1"
 * @identifier _SafeCls_3564 = "_-8g"
 * @identifier _SafeCls_3597 = "_-01h"
 * @identifier _SafeCls_3926 = "_-4y"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1749 = "_-I1r"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafePkg_2020 = "_-G5"
 * @identifier _SafePkg_2931 = "_-a2A"
 * @identifier _SafePkg_3206 = "_-A27"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_5053 = "_-oP"
 * @identifier _SafeStr_6497 = "_-J2E"
 * @identifier _SafeStr_6696 = "_-Lh"
 * @identifier _SafeStr_7439 = "_-i1L"
 * @identifier _SafeStr_7456 = "_-J2I"
 * @identifier _SafeStr_8121 = "_-81Z"
 * @identifier _SafeStr_10094 = "_-Rq"
 */
