package com.sulake.habbo.toolbar
{
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_1708._SafeCls_2301;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.localization._SafeCls_84;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_58;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.motion.Motion;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.campaign.HabboCampaigns;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.catalog.purse.PurseEvent;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.freeflowchat._SafeCls_70;
   import com.sulake.habbo.friendbar.groupforums.UnseenForumsCountUpdatedEvent;
   import com.sulake.habbo.help.IHabboHelp;
   import com.sulake.habbo.inventory._SafeCls_588;
   import com.sulake.habbo.inventory.events.HabboInventoryHabboClubEvent;
   import com.sulake.habbo.inventory.events.HabboUnseenItemsUpdatedEvent;
   import com.sulake.habbo.messenger._SafeCls_96;
   import com.sulake.habbo.messenger.events.MiniMailMessageEvent;
   import com.sulake.habbo.navigator.IHabboNewNavigator;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.nux.HabboNuxDialogs;
   import com.sulake.habbo.phonenumber.HabboPhoneNumber;
   import com.sulake.habbo.quest._SafeCls_75;
   import com.sulake.habbo.quest.events.UnseenAchievementsCountUpdateEvent;
   import com.sulake.habbo.quest.events.UnseenDailyTasksCountUpdateEvent;
   import com.sulake.habbo.quest.events.UnseenRewardTrackRewardsCountUpdateEvent;
   import com.sulake.habbo.roomevents.IHabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.events.WiredMenuEvent;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.events.PerksUpdatedEvent;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.toolbar.extensions.CitizenshipVipDiscountPromoExtension;
   import com.sulake.habbo.toolbar.extensions.CitizenshipVipQuestsPromoExtension;
   import com.sulake.habbo.toolbar.extensions.ClubDiscountPromoExtension;
   import com.sulake.habbo.toolbar.extensions.PurseAreaExtension;
   import com.sulake.habbo.toolbar.extensions.SettingsExtension;
   import com.sulake.habbo.toolbar.extensions.VideoOfferExtension;
   import com.sulake.habbo.toolbar.extensions.purse.indicators.SeasonalCurrencyIndicator;
   import com.sulake.habbo.toolbar.offers.OfferExtension;
   import com.sulake.habbo.ui.IRoomUI;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDCoreLocalizationManager;
   import com.sulake.iid.IIDHabboCampaigns;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboFreeFlowChat;
   import com.sulake.iid.IIDHabboGroupForumController;
   import com.sulake.iid.IIDHabboHelp;
   import com.sulake.iid.IIDHabboInventory;
   import com.sulake.iid.IIDHabboMessenger;
   import com.sulake.iid.IIDHabboNavigator;
   import com.sulake.iid.IIDHabboNewNavigator;
   import com.sulake.iid.IIDHabboNuxDialogs;
   import com.sulake.iid.IIDHabboPhoneNumber;
   import com.sulake.iid.IIDHabboQuestEngine;
   import com.sulake.iid.IIDHabboRoomUI;
   import com.sulake.iid.IIDHabboSoundManager;
   import com.sulake.iid.IIDHabboUserDefinedRoomEvents;
   import com.sulake.iid.IIDHabboWindowManager;
   import com.sulake.iid.IIDSessionDataManager;
   import com.sulake.room.utils.RoomEnterEffect;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class HabboToolbar extends _SafeCls_50 implements IHabboToolbar
   {
      
      private var _windowManager:_SafeCls_63;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _SafeStr_4550:BottomBarLeft;
      
      private var _SafeStr_10218:BottomBackgroundBorder;
      
      private var _SafeStr_4755:Boolean;
      
      private var _SafeStr_5094:PurseAreaExtension;
      
      private var _SafeStr_5760:SettingsExtension;
      
      private var _SafeStr_4568:IConnection;
      
      private var _catalog:IHabboCatalog;
      
      private var _messenger:_SafeCls_96;
      
      private var _navigator:_SafeCls_93;
      
      private var _newNavigator:IHabboNewNavigator;
      
      private var _roomEvents:IHabboUserDefinedRoomEvents;
      
      private var _SafeStr_6657:Vector.<SeasonalCurrencyIndicator>;
      
      private var _SafeStr_6377:ClubDiscountPromoExtension;
      
      private var _SafeStr_7353:CitizenshipVipQuestsPromoExtension;
      
      private var _SafeStr_6420:CitizenshipVipDiscountPromoExtension;
      
      private var _SafeStr_5948:VideoOfferExtension;
      
      private var _localization:_SafeCls_84;
      
      private var _inventory:_SafeCls_588;
      
      private var _SafeStr_4985:ExtensionView;
      
      private var _soundManager:_SafeCls_95;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _habboHelp:IHabboHelp;
      
      private var _avatarRenderManager:_SafeCls_581;
      
      private var _questEngine:_SafeCls_75;
      
      private var _freeFlowChat:_SafeCls_70;
      
      private var _roomUI:IRoomUI;
      
      private var _offerExtension:OfferExtension;
      
      private var _SafeStr_5272:Timer;
      
      private var _SafeStr_5728:Timer;
      
      private var _SafeStr_5786:Timer;
      
      public function HabboToolbar(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         param1.attachComponent(new HabboPhoneNumber(param1,0,param3),[new IIDHabboPhoneNumber()]);
         param1.attachComponent(new HabboNuxDialogs(param1,0,param3),[new IIDHabboNuxDialogs()]);
         param1.attachComponent(new HabboCampaigns(param1,0,param3),[new IIDHabboCampaigns()]);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboConfigurationManager(),null,true,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }]),new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         }),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         },true),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         },true,[{
            "type":"CATALOG_INITIALIZED",
            "callback":onCatalogEvent
         },{
            "type":"CATALOG_NOT_READY",
            "callback":onCatalogEvent
         },{
            "type":"CATALOG_NEW_ITEMS_SHOW",
            "callback":onCatalogEvent
         },{
            "type":"CATALOG_NEW_ITEMS_HIDE",
            "callback":onCatalogEvent
         }]),new ComponentDependency(new IIDCoreLocalizationManager(),function(param1:_SafeCls_84):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_588):void
         {
            _inventory = param1;
         },false,[{
            "type":"HUIUE_UNSEEN_ITEMS_CHANGED",
            "callback":onUnseenItemsUpdate
         },{
            "type":"HIHCE_HABBO_CLUB_CHANGED",
            "callback":onClubChanged
         }]),new ComponentDependency(new IIDHabboSoundManager(),function(param1:_SafeCls_95):void
         {
            _soundManager = param1;
         }),new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         },true,[{
            "type":"PUE_perks_updated",
            "callback":onPerksUpdated
         }]),new ComponentDependency(new IIDHabboHelp(),function(param1:IHabboHelp):void
         {
            _habboHelp = param1;
         },false),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_70):void
         {
            _freeFlowChat = param1;
         },false),new ComponentDependency(new IIDHabboRoomUI(),function(param1:IRoomUI):void
         {
            _roomUI = param1;
         },false),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarRenderManager = param1;
         },false),new ComponentDependency(new IIDHabboQuestEngine(),function(param1:_SafeCls_75):void
         {
            _questEngine = param1;
         },false,[{
            "type":"qe_uacue",
            "callback":onUnseenAchievementsCountUpdate
         },{
            "type":"qe_udtcue",
            "callback":onUnseenDailyTasksCountUpdate
         },{
            "type":"qe_urtrcue",
            "callback":onUnseenRewardTrackRewardsCountUpdate
         }]),new ComponentDependency(new IIDHabboMessenger(),function(param1:_SafeCls_96):void
         {
            _messenger = param1;
         },false,[{
            "type":"MMME_new",
            "callback":onMiniMailUpdate
         },{
            "type":"MMME_unread",
            "callback":onMiniMailUpdate
         },{
            "type":"HUIUE_UNSEEN_ITEMS_CHANGED",
            "callback":onUnseenItemsUpdate
         }]),new ComponentDependency(new IIDHabboGroupForumController(),null,false,[{
            "type":"UNSEEN_FORUMS_COUNT",
            "callback":onUnseenForumsCountUpdate
         }]),new ComponentDependency(new IIDHabboNavigator(),function(param1:_SafeCls_93):void
         {
            _navigator = param1;
         },false),new ComponentDependency(new IIDHabboNewNavigator(),function(param1:IHabboNewNavigator):void
         {
            _newNavigator = param1;
         },false),new ComponentDependency(new IIDHabboUserDefinedRoomEvents(),function(param1:IHabboUserDefinedRoomEvents):void
         {
            _roomEvents = param1;
         },false,[{
            "type":"WIRED_MENU_BUTTON_PREFERENCE_CHANGED",
            "callback":onWiredMenuEvent
         }])]);
      }
      
      override public function dispose() : void
      {
         _SafeStr_4755 = false;
         _SafeStr_4568 = null;
         destroyClientPromoTimer();
         destroyDimmerTimer();
         destroyOwnRoomPromoTimer();
         if(_SafeStr_4985)
         {
            _SafeStr_4985.dispose();
            _SafeStr_4985 = null;
         }
         if(_SafeStr_5094)
         {
            _SafeStr_5094.dispose();
            _SafeStr_5094 = null;
         }
         if(_SafeStr_5760)
         {
            _SafeStr_5760.dispose();
            _SafeStr_5760 = null;
         }
         if(_SafeStr_6657 != null)
         {
            for each(var _loc1_ in _SafeStr_6657)
            {
               _loc1_.dispose();
            }
            _SafeStr_6657 = null;
         }
         if(_offerExtension != null)
         {
            _offerExtension.dispose();
            _offerExtension = null;
         }
         if(_SafeStr_6377)
         {
            _SafeStr_6377.dispose();
            _SafeStr_6377 = null;
         }
         if(_SafeStr_7353)
         {
            _SafeStr_7353.dispose();
            _SafeStr_7353 = null;
         }
         if(_SafeStr_6420)
         {
            _SafeStr_6420.dispose();
            _SafeStr_6420 = null;
         }
         if(_SafeStr_5948)
         {
            _SafeStr_5948.dispose();
            _SafeStr_5948 = null;
         }
         if(_messenger != null)
         {
            if(_messenger.events)
            {
               _messenger.events.removeEventListener("MMME_new",onMiniMailUpdate);
               _messenger.events.removeEventListener("MMME_unread",onMiniMailUpdate);
            }
            _messenger = null;
         }
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         super.dispose();
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
      }
      
      override protected function initComponent() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         _SafeStr_4568 = _communicationManager.connection;
         _communicationManager.addHabboConnectionMessageEvent(new _SafeCls_2301(onUserRights));
         _SafeStr_10218 = new BottomBackgroundBorder(this);
         _SafeStr_4550 = new BottomBarLeft(this,_windowManager,assets,events);
         _SafeStr_4550.window.visible = false;
         initRoomEnterEffect();
         _SafeStr_4985 = new ExtensionView(_windowManager,assets,this);
         if(_SafeStr_4550 == null)
         {
            _SafeCls_51.log("Error, toolbar view was not available");
            return;
         }
         var _loc3_:String = getProperty("new.user.wing");
         if(_loc3_ != "")
         {
            _loc1_ = getInteger("new.user.promo.delay",10) * 1000;
            if(_loc1_ > 0 && _SafeStr_5728 == null)
            {
               _SafeStr_5728 = new Timer(_loc1_,1);
               _SafeStr_5728.addEventListener("timerComplete",onShowClientPromo);
               _SafeStr_5728.start();
            }
            if(_loc3_ == "social" || _loc3_ == "quest" || _loc3_ == "group" || _loc3_ == "game")
            {
               _loc2_ = getInteger("new.user.promo.room.delay",180) * 1000;
               if(_loc2_ > 0 && _SafeStr_5786 == null)
               {
                  _SafeStr_5786 = new Timer(_loc2_,1);
                  _SafeStr_5786.addEventListener("timerComplete",onShowOwnRoomPromo);
                  _SafeStr_5786.start();
               }
            }
         }
      }
      
      private function onPerksUpdated(param1:PerksUpdatedEvent) : void
      {
         if(_SafeStr_4985 && !_SafeStr_4755)
         {
            initPurseAreaExtension();
            initSeasonalCurrencyExtension();
            initVipExtendExtension();
            initCitizenshipVipExtendExtension();
            initCitizenshipVipQuestsExtension();
            initVideoOfferExtension();
            initOfferExtension();
            initSettingsExtension();
            _SafeStr_4755 = true;
         }
      }
      
      private function onCatalogEvent(param1:CatalogEvent) : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.onCatalogEvent(param1);
         }
      }
      
      private function onWiredMenuEvent(param1:WiredMenuEvent) : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.onWiredMenuEvent(param1);
         }
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         if(!_SafeStr_5948)
         {
            initVideoOfferExtension();
         }
      }
      
      private function onShowClientPromo(param1:TimerEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:String = null;
         destroyClientPromoTimer();
         var _loc5_:String = getProperty("new.user.wing");
         var _loc4_:int = 0;
         var _loc6_:String = null;
         switch(_loc5_)
         {
            case "social":
               _loc3_ = "new.user.promo.social";
               _loc2_ = "HTIE_ICON_NAVIGATOR";
               _loc6_ = "NAVIGATOR";
               break;
            case "group":
               _loc3_ = "new.user.promo.group";
               _loc2_ = "HTIE_EXT_GROUP";
               _loc4_ = 1;
               break;
            case "quest":
               _loc3_ = "new.user.promo.quest";
               _loc2_ = "HTIE_ICON_PROGRESSION";
               _loc6_ = "QUESTS";
               break;
            case "game":
               _loc3_ = "new.user.promo.game";
               _loc2_ = "HTIE_ICON_GAMES";
               _loc6_ = "GAMES";
               break;
            default:
               return;
         }
         if(getIconLocation(_loc2_) != null)
         {
            _habboHelp.showWelcomeScreen(_loc2_,_loc3_,_loc4_,_loc6_);
         }
      }
      
      private function onShowOwnRoomPromo(param1:TimerEvent) : void
      {
         destroyOwnRoomPromoTimer();
         _habboHelp.showWelcomeScreen("HTIE_ICON_NAVIGATOR","new.user.promo.room",0,"NAVIGATOR_ME_TAB");
      }
      
      private function initRoomEnterEffect() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         if(!isNewIdentity())
         {
            return;
         }
         if(getBoolean("room.enter.effect.enabled"))
         {
            _loc1_ = getInteger("room.enter.effect.delay",4000);
            _loc2_ = getInteger("room.enter.effect.duration",2000);
            RoomEnterEffect.init(_loc1_,_loc2_);
            createAndAttachDimmerWindow(_SafeCls_1828(_SafeStr_4550.window));
            if(_SafeStr_5272 == null)
            {
               _SafeStr_5272 = new Timer(_loc1_ + _loc2_,1);
               _SafeStr_5272.addEventListener("timerComplete",onRemoveDimmer);
               _SafeStr_5272.start();
            }
         }
      }
      
      private function initPurseAreaExtension() : void
      {
         _SafeStr_5094 = new PurseAreaExtension(this,_catalog);
         _SafeStr_5094.getClubArea().onClubChanged();
      }
      
      private function initSettingsExtension() : void
      {
         _SafeStr_5760 = new SettingsExtension(this);
      }
      
      private function initSeasonalCurrencyExtension() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:SeasonalCurrencyIndicator = null;
         var _loc5_:PurseEvent = null;
         if(!getBoolean("seasonalcurrencyindicator.enabled"))
         {
            return;
         }
         var _loc4_:Vector.<int> = getSeasonalCurrencyTypes();
         _SafeStr_6657 = new Vector.<SeasonalCurrencyIndicator>();
         _loc2_ = 0;
         while(_loc2_ < _loc4_.length)
         {
            _loc1_ = _loc4_[_loc2_];
            _loc3_ = new SeasonalCurrencyIndicator(this,_windowManager,assets,_catalog,_localization,_loc1_,5 + _loc2_);
            _loc5_ = new PurseEvent("catalog_purse_activity_point_balance",_catalog.getPurse().getActivityPointsForType(_loc1_),_loc1_);
            _loc3_.onBalance(_loc5_);
            _SafeStr_6657.push(_loc3_);
            _loc2_++;
         }
      }
      
      private function getSeasonalCurrencyTypes() : Vector.<int>
      {
         var _loc5_:String = null;
         var _loc7_:Number = NaN;
         var _loc6_:int = 0;
         var _loc3_:Vector.<int> = new Vector.<int>();
         var _loc4_:String = getProperty("seasonalcurrencyindicator.active");
         if(_loc4_ == null || _loc4_ == "")
         {
            return _loc3_;
         }
         var _loc2_:Array = _loc4_.split(",");
         for each(var _loc1_ in _loc2_)
         {
            _loc5_ = _loc1_.replace(/^\s+|\s+$/g,"");
            if(_loc5_ != "")
            {
               _loc7_ = Number(_loc5_);
               if(!isNaN(_loc7_))
               {
                  _loc6_ = _loc7_;
                  if(_loc3_.indexOf(_loc6_) == -1)
                  {
                     _loc3_.push(_loc6_);
                  }
               }
            }
         }
         return _loc3_;
      }
      
      private function initVipExtendExtension() : void
      {
         if(getBoolean("club.membership.extend.vip.promotion.enabled"))
         {
            _SafeStr_6377 = new ClubDiscountPromoExtension(this);
         }
      }
      
      private function initCitizenshipVipQuestsExtension() : void
      {
         if(getBoolean("citizenship.vip.quest.promotion.enabled"))
         {
            _SafeStr_7353 = new CitizenshipVipQuestsPromoExtension(this,_windowManager,assets,events,_localization,_SafeStr_4568);
         }
      }
      
      private function initCitizenshipVipExtendExtension() : void
      {
         if(getBoolean("club.membership.extend.vip.promotion.enabled"))
         {
            _SafeStr_6420 = new CitizenshipVipDiscountPromoExtension(this);
         }
      }
      
      private function initVideoOfferExtension() : void
      {
         var _loc1_:Boolean = !isNewIdentity() || !getBoolean("new.identity.hide.ui");
         if(_catalog.videoOffers.enabled && getBoolean("toolbar.extension.video.promo.enabled") && _loc1_)
         {
            _SafeStr_5948 = new VideoOfferExtension(this);
         }
      }
      
      private function initOfferExtension() : void
      {
         var _loc1_:Boolean = !isNewIdentity() || !getBoolean("new.identity.hide.ui");
         if(getBoolean("offers.enabled") && _loc1_ && !getBoolean("offers.habboclub.enabled"))
         {
            _offerExtension = new OfferExtension(this,_windowManager,assets,_catalog);
         }
      }
      
      public function toggleSettingVisibility() : void
      {
         if(_SafeStr_5760 && _SafeStr_5760.window)
         {
            _SafeStr_5760.window.visible = !_SafeStr_5760.window.visible;
         }
         extensionView.refreshItemWindow();
      }
      
      private function onRemoveDimmer(param1:TimerEvent) : void
      {
         destroyDimmerTimer();
         if(_SafeStr_4550)
         {
            removeDimmer(_SafeStr_4550.window as _SafeCls_1828);
         }
         if(_SafeStr_4985)
         {
            _SafeStr_4985.removeDimmers();
         }
      }
      
      public function createAndAttachDimmerWindow(param1:_SafeCls_1828) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         if(RoomEnterEffect.isRunning())
         {
            if(param1 == null)
            {
               return;
            }
            _loc2_ = _windowManager.createWindow("toolbar_dimmer","",30,1,0x80 | 0x0800 | 1,new Rectangle(0,0,param1.width,param1.height),null,0);
            _loc2_.color = 0;
            _loc2_.blend = 0.3;
            param1.addChild(_loc2_);
            param1.invalidate();
         }
      }
      
      public function removeDimmer(param1:_SafeCls_1828) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1728 = param1.findChildByName("toolbar_dimmer");
         if(_loc2_ != null)
         {
            param1.removeChild(_loc2_);
            param1.invalidate();
            _windowManager.destroy(_loc2_);
         }
      }
      
      public function toggleWindowVisibility(param1:String) : void
      {
         var _loc4_:HabboToolbarEvent = null;
         var _loc5_:HabboToolbarEvent = null;
         var _loc2_:String = HabboToolbarIconEnum[param1];
         if(_loc2_ == "HTIE_ICON_CAMERA")
         {
            _loc4_ = new HabboToolbarEvent("HTE_ICON_CAMERA");
            _loc4_.iconName = "toolBarCameraIcon";
            events.dispatchEvent(_loc4_);
         }
         else
         {
            _loc5_ = new HabboToolbarEvent("HTE_TOOLBAR_CLICK");
            _loc5_.iconId = _loc2_;
            _loc5_.iconName = param1;
            events.dispatchEvent(_loc5_);
         }
         var _loc3_:_SafeCls_2175 = new _SafeCls_2175("Toolbar",param1,"client.toolbar.clicked");
         if(_SafeStr_4568)
         {
            _SafeStr_4568.send(_loc3_);
         }
      }
      
      public function getIconLocation(param1:String) : Rectangle
      {
         var _loc2_:Rectangle = null;
         if(param1 == "HTIE_EXT_GROUP")
         {
            _loc2_ = _SafeStr_4985.getIconLocation(param1);
         }
         else if(_SafeStr_4550)
         {
            _loc2_ = _SafeStr_4550.getIconLocation(param1);
         }
         if(!_loc2_ && _SafeStr_5094)
         {
            _loc2_ = _SafeStr_5094.getIconLocation(param1);
         }
         return _loc2_;
      }
      
      public function getIcon(param1:String) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1728 = null;
         if(param1 == "HTIE_EXT_GROUP")
         {
            _loc2_ = _SafeStr_4985.getIcon(param1);
         }
         else if(_SafeStr_4550)
         {
            _loc2_ = _SafeStr_4550.geIcon(param1);
            if(_loc2_ as IStaticBitmapWrapperWindow)
            {
               _loc2_ = _loc2_.parent;
            }
         }
         if(!_loc2_ && _SafeStr_5094)
         {
            _loc2_ = _SafeStr_5094.getIcon(param1);
         }
         return _loc2_;
      }
      
      public function setUnseenItemCount(param1:String, param2:int) : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.setUnseenItemCount(param1,param2);
         }
      }
      
      public function setToolbarState(param1:String) : void
      {
         switch(param1)
         {
            case "HTE_STATE_HOTEL_VIEW":
            case "HTE_STATE_GAME_CENTER_VIEW":
               showExtensions(true);
               break;
            case "HTE_STATE_ROOM_VIEW":
               showExtensions(true);
               break;
            case "HTE_STATE_HIDDEN":
               showExtensions(false);
         }
         if(_SafeStr_4985 != null)
         {
            _SafeStr_4985.landingView = param1 == "HTE_STATE_HOTEL_VIEW";
         }
         if(_SafeStr_4550)
         {
            _SafeStr_4550.setToolbarState(param1);
            _SafeStr_4550.window.visible = true;
         }
         if(_habboHelp != null)
         {
            _habboHelp.outsideRoom = param1 != "HTE_STATE_ROOM_VIEW";
         }
         var _loc2_:HabboToolbarEvent = new HabboToolbarEvent("HTE_RESIZED");
         events.dispatchEvent(_loc2_);
      }
      
      public function getToolbarState() : String
      {
         return _SafeStr_4550.getToolbarState();
      }
      
      private function showExtensions(param1:Boolean) : void
      {
         if(_SafeStr_4985)
         {
            _SafeStr_4985.visible = param1;
         }
      }
      
      public function setIconBitmap(param1:String, param2:BitmapData) : void
      {
         var _loc3_:BitmapData = null;
         if(param2 != null)
         {
            _loc3_ = param2.clone();
         }
         if(_SafeStr_4550)
         {
            _SafeStr_4550.setIconBitmap(param1,param2);
         }
      }
      
      public function getRect() : Rectangle
      {
         if(_SafeStr_4550)
         {
            return _SafeStr_4550.window.rectangle;
         }
         return new Rectangle();
      }
      
      public function get extensionView() : IExtensionView
      {
         return _SafeStr_4985;
      }
      
      public function get soundManager() : _SafeCls_95
      {
         return _soundManager;
      }
      
      public function createTransitionToIcon(param1:String, param2:BitmapData, param3:int, param4:int) : Motion
      {
         if(_SafeStr_4550 && !_SafeStr_4550.disposed)
         {
            return _SafeStr_4550.animateToIcon(param1,param2,param3,param4);
         }
         param2.dispose();
         return null;
      }
      
      public function isXmasEnabled() : Boolean
      {
         return getBoolean("xmas11.enabled");
      }
      
      public function isValentinesEnabled() : Boolean
      {
         return getBoolean("valentines.enabled");
      }
      
      public function isNewIdentity() : Boolean
      {
         return getInteger("new.identity",0) > 0;
      }
      
      public function setIconVisibility(param1:String, param2:Boolean) : void
      {
         if(_SafeStr_4550)
         {
            _SafeStr_4550.iconVisibility(param1,param2);
         }
      }
      
      private function destroyDimmerTimer() : void
      {
         if(_SafeStr_5272)
         {
            _SafeStr_5272.removeEventListener("timerComplete",onRemoveDimmer);
            _SafeStr_5272.stop();
            _SafeStr_5272 = null;
         }
      }
      
      private function destroyClientPromoTimer() : void
      {
         if(_SafeStr_5728)
         {
            _SafeStr_5728.removeEventListener("timerComplete",onShowClientPromo);
            _SafeStr_5728.stop();
            _SafeStr_5728 = null;
         }
      }
      
      private function destroyOwnRoomPromoTimer() : void
      {
         if(_SafeStr_5786)
         {
            _SafeStr_5786.removeEventListener("timerComplete",onShowOwnRoomPromo);
            _SafeStr_5786.stop();
            _SafeStr_5786 = null;
         }
      }
      
      private function onMiniMailUpdate(param1:MiniMailMessageEvent) : void
      {
         if(!_messenger || !_SafeStr_4550)
         {
            return;
         }
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.unseenMiniMailMessageCount = _messenger.getUnseenMiniMailMessageCount();
            _SafeStr_4550.memenu.unseenMinimailsCount = _messenger.getUnseenMiniMailMessageCount();
            setUnseenItemCount("HTIE_ICON_MEMENU",_SafeStr_4550.unseenMeMenuCount);
         }
      }
      
      private function onUnseenAchievementsCountUpdate(param1:UnseenAchievementsCountUpdateEvent) : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.unseenAchievementCount = param1.count;
            _SafeStr_4550.progmenu.unseenAchievementsCount = param1.count;
            setUnseenItemCount("HTIE_ICON_PROGRESSION",_SafeStr_4550.unseenProgMenuCount);
         }
      }
      
      private function onUnseenDailyTasksCountUpdate(param1:UnseenDailyTasksCountUpdateEvent) : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.unseenDailyTasksCount = param1.count;
            _SafeStr_4550.progmenu.unseenDailyTaskCount = param1.count;
            setUnseenItemCount("HTIE_ICON_PROGRESSION",_SafeStr_4550.unseenProgMenuCount);
         }
      }
      
      private function onUnseenRewardTrackRewardsCountUpdate(param1:UnseenRewardTrackRewardsCountUpdateEvent) : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.unseenRewardTrackRewardsCount = param1.count;
            _SafeStr_4550.progmenu.unseenRewardTrackRewardsCount = param1.count;
            setUnseenItemCount("HTIE_ICON_PROGRESSION",_SafeStr_4550.unseenProgMenuCount);
         }
      }
      
      private function onUnseenForumsCountUpdate(param1:UnseenForumsCountUpdatedEvent) : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.unseenForumsCount = param1.unseenForumsCount;
            _SafeStr_4550.memenu.unseenForumsCount = param1.unseenForumsCount;
            setUnseenItemCount("HTIE_ICON_MEMENU",_SafeStr_4550.unseenMeMenuCount);
         }
      }
      
      public function set onDuty(param1:Boolean) : void
      {
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.onDuty = param1;
         }
      }
      
      private function onUnseenItemsUpdate(param1:HabboUnseenItemsUpdatedEvent) : void
      {
         setUnseenItemCount("HTIE_ICON_INVENTORY",param1.inventoryCount);
         setUnseenItemCount("HTIE_ICON_GAMES",param1.getCategoryCount(6));
      }
      
      public function onClubChanged(param1:HabboInventoryHabboClubEvent) : void
      {
         if(_SafeStr_5094 != null)
         {
            _SafeStr_5094.getClubArea().onClubChanged(param1);
         }
         if(_SafeStr_6420 != null)
         {
            _SafeStr_6420.onClubChanged(param1);
         }
         if(_SafeStr_5948 != null)
         {
            _SafeStr_5948.onClubChanged(param1);
         }
         if(_SafeStr_6377 != null)
         {
            _SafeStr_6377.onClubChanged(param1);
         }
      }
      
      public function refreshPurseAreaIndicators() : void
      {
         if(_SafeStr_5094 != null)
         {
            _SafeStr_5094.refreshIndicators();
         }
      }
      
      public function get toolBarAreaWidth() : int
      {
         if(_SafeStr_4550)
         {
            return _SafeStr_4550.getToolbarAreaWidth();
         }
         return 0;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get avatarRenderManager() : _SafeCls_581
      {
         return _avatarRenderManager;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function get communicationManager() : _SafeCls_73
      {
         return _communicationManager;
      }
      
      public function get connection() : IConnection
      {
         return _SafeStr_4568;
      }
      
      public function get navigator() : _SafeCls_93
      {
         if(_newNavigator != null)
         {
            return _newNavigator.legacyNavigator;
         }
         return null;
      }
      
      public function get questEngine() : _SafeCls_75
      {
         return _questEngine;
      }
      
      public function get freeFlowChat() : _SafeCls_70
      {
         return _freeFlowChat;
      }
      
      public function get roomUI() : IRoomUI
      {
         return _roomUI;
      }
      
      public function get inventory() : _SafeCls_588
      {
         return _inventory;
      }
      
      public function get localization() : _SafeCls_84
      {
         return _localization;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
      
      public function get messenger() : _SafeCls_96
      {
         return _messenger;
      }
      
      public function get roomEvents() : IHabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      public function reboot() : void
      {
         (context as _SafeCls_58).reboot();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_58 = "_-4v"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_75 = "_-MC"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_84 = "_-F0"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_96 = "_-Nn"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2301 = "_-7I"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4568 = "_-kQ"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_4985 = "_-a2n"
 * @identifier _SafeStr_5094 = "_-BX"
 * @identifier _SafeStr_5272 = "_-ia"
 * @identifier _SafeStr_5728 = "_-C28"
 * @identifier _SafeStr_5760 = "_-A2R"
 * @identifier _SafeStr_5786 = "_-qL"
 * @identifier _SafeStr_5948 = "_-SC"
 * @identifier _SafeStr_6377 = "_-wr"
 * @identifier _SafeStr_6420 = "_-MZ"
 * @identifier _SafeStr_6657 = "_-3Q"
 * @identifier _SafeStr_7353 = "_-xm"
 * @identifier _SafeStr_10218 = "_-61i"
 */
