package com.sulake.habbo.inventory
{
   import _SafePkg_2010._SafeCls_2009;
   import _SafePkg_1731._SafeCls_3300;
   import _SafePkg_1731._SafeCls_2067;
   import _SafePkg_1731._SafeCls_2180;
   import _SafePkg_1929._SafeCls_3236;
   import _SafePkg_1929._SafeCls_1928;
   import _SafePkg_2411._SafeCls_3627;
   import _SafePkg_3206._SafeCls_3564;
   import _SafePkg_3206._SafeCls_3205;
   import _SafePkg_3206._SafeCls_3873;
   import _SafePkg_3206._SafeCls_3771;
   import _SafePkg_2393._SafeCls_3355;
   import _SafePkg_2393._SafeCls_2397;
   import _SafePkg_2393._SafeCls_3510;
   import _SafePkg_2393._SafeCls_3085;
   import _SafePkg_2975._SafeCls_3784;
   import _SafePkg_2975._SafeCls_3656;
   import _SafePkg_2975._SafeCls_2974;
   import _SafePkg_2975._SafeCls_3879;
   import _SafePkg_2008._SafeCls_2480;
   import _SafePkg_1899._SafeCls_2085;
   import _SafePkg_1899._SafeCls_1967;
   import _SafePkg_1899._SafeCls_2285;
   import _SafePkg_1899._SafeCls_2547;
   import _SafePkg_2442._SafeCls_2441;
   import _SafePkg_2442._SafeCls_3840;
   import _SafePkg_2405._SafeCls_3243;
   import _SafePkg_2405._SafeCls_3501;
   import _SafePkg_2405._SafeCls_3306;
   import _SafePkg_2405._SafeCls_2440;
   import _SafePkg_2405._SafeCls_2404;
   import _SafePkg_2405._SafeCls_3691;
   import _SafePkg_2405._SafeCls_3469;
   import _SafePkg_1891._SafeCls_1956;
   import _SafePkg_3111._SafeCls_3951;
   import _SafePkg_3111._SafeCls_3385;
   import _SafePkg_3111._SafeCls_3110;
   import _SafePkg_3111._SafeCls_3910;
   import _SafePkg_1810._SafeCls_1809;
   import _SafePkg_2102._SafeCls_2134;
   import _SafePkg_1932._SafeCls_1990;
   import _SafePkg_1932._SafeCls_1931;
   import _SafePkg_1932._SafeCls_2073;
   import _SafePkg_1932._SafeCls_3545;
   import _SafePkg_2864._SafeCls_3058;
   import _SafePkg_2864._SafeCls_3954;
   import _SafePkg_2864._SafeCls_3331;
   import _SafePkg_1716._SafeCls_2273;
   import _SafePkg_2554._SafeCls_2926;
   import _SafePkg_2554._SafeCls_2868;
   import _SafePkg_2554._SafeCls_3370;
   import _SafePkg_3296._SafeCls_3295;
   import _SafePkg_3095._SafeCls_3735;
   import _SafePkg_3095._SafeCls_3675;
   import _SafePkg_3095._SafeCls_3094;
   import _SafePkg_2931._SafeCls_3926;
   import _SafePkg_2931._SafeCls_3477;
   import _SafePkg_2931._SafeCls_3204;
   import _SafePkg_2064._SafeCls_2583;
   import _SafePkg_2475._SafeCls_2624;
   import _SafePkg_2475._SafeCls_3453;
   import _SafePkg_2475._SafeCls_2835;
   import _SafePkg_2475._SafeCls_3414;
   import _SafePkg_2475._SafeCls_2474;
   import _SafePkg_2726._SafeCls_2725;
   import _SafePkg_2726._SafeCls_3182;
   import _SafePkg_2726._SafeCls_3102;
   import _SafePkg_1708._SafeCls_2301;
   import _SafePkg_2638._SafeCls_2637;
   import _SafePkg_2546._SafeCls_2949;
   import _SafePkg_2546._SafeCls_3193;
   import _SafePkg_2546._SafeCls_3785;
   import _SafePkg_2546._SafeCls_2675;
   import _SafePkg_2546._SafeCls_3403;
   import _SafePkg_2546._SafeCls_2545;
   import _SafePkg_2546._SafeCls_3541;
   import _SafePkg_2546._SafeCls_3634;
   import _SafePkg_2546._SafeCls_3135;
   import _SafePkg_2546._SafeCls_3573;
   import _SafePkg_2651._SafeCls_3275;
   import _SafePkg_2651._SafeCls_3989;
   import _SafePkg_2651._SafeCls_3445;
   import _SafePkg_2651._SafeCls_3845;
   import _SafePkg_2651._SafeCls_3671;
   import _SafePkg_2651._SafeCls_3250;
   import _SafePkg_2651._SafeCls_3864;
   import _SafePkg_2651._SafeCls_3372;
   import _SafePkg_2651._SafeCls_2650;
   import _SafePkg_2651._SafeCls_3826;
   import _SafePkg_2651._SafeCls_3801;
   import _SafePkg_2651._SafeCls_3565;
   import _SafePkg_2651._SafeCls_3581;
   import _SafePkg_2514._SafeCls_3325;
   import _SafePkg_2514._SafeCls_3854;
   import _SafePkg_2514._SafeCls_3289;
   import _SafePkg_2514._SafeCls_2513;
   import _SafePkg_2514._SafeCls_2620;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.catalog.marketplace._SafeCls_2226;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade._SafeCls_3202;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade._SafeCls_3010;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade._SafeCls_3617;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.TradeRequirement;
   import com.sulake.habbo.inventory.badges.BadgesModel;
   import com.sulake.habbo.inventory.bots.BotsModel;
   import com.sulake.habbo.inventory.collectibles.CollectibleGroupedItem;
   import com.sulake.habbo.inventory.collectibles.CollectiblesModel;
   import com.sulake.habbo.inventory.effects.Effect;
   import com.sulake.habbo.inventory.effects.EffectsModel;
   import com.sulake.habbo.inventory.events.HabboInventoryFurniListParsedEvent;
   import com.sulake.habbo.inventory.events.HabboInventoryHabboClubEvent;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.marketplace.MarketplaceModel;
   import com.sulake.habbo.inventory.pets.PetsModel;
   import com.sulake.habbo.inventory.trading.TradingModel;
   import com.sulake.habbo.inventory.wired_trading.WiredTradingModel;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1951
   {
      
      private static const GROUPED_FURNI_TYPE:String = "credit_groupitem_type_id";
      
      private var _inventory:HabboInventory;
      
      private var _com:_SafeCls_73;
      
      private var _SafeStr_7166:Vector.<_SafeCls_481>;
      
      private var _SafeStr_7205:Vector.<_SafeCls_481>;
      
      private var _SafeStr_10479:Vector.<_SafeCls_481>;
      
      private var _SafeStr_7439:Vector.<_SafeCls_481>;
      
      private var _SafeStr_4813:int;
      
      public function _SafeCls_1951(param1:HabboInventory)
      {
         super();
         _inventory = param1;
         _com = _inventory.communication;
         _com.addHabboConnectionMessageEvent(new _SafeCls_3372(onTradingNotOpen,_SafeCls_3193));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3581(onTradingOpenFailed,_SafeCls_3785));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2440(onFurniListInvalidate));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3306(onFurnitureAddOrUpdate));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3085(onPets));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3236(onRoomLeft));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2273(onNotEnoughCredits));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3501(onFurniListRemove));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2009(onAchievementReceived));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2180(onClubStatus));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2404(onPostItPlaced));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3840(onCollectibles));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3565(onTradeSilverSet));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3058(onBots));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3385(onWiredTradeInitiate));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2397(onPetRemoved));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3295(onFigureSetIds));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3910(onWiredTradeCancelled));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3691(onFurniList));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2085(onMarketplaceItemStats));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3989(onTradingClose,_SafeCls_3634));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1967(onMarketplaceConfiguration));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2480(onFlatAccessDenied));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3951(onWiredTradeCompleted));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3110(onWiredTradeItemsUpdate));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2067(onUserBadges));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3510(onPetAdded));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3926(onBadges));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3414(onAvatarEffectExpired));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2301(onUserRights));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2547(onMarketplaceCanMakeOfferResult));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3627(onAchievementsScore));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3469(onFurniListRemoveMultiple));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2285(onMarketplaceMakeOfferResult));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3801(onTradingItemList,_SafeCls_3573));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2134(onRoomEnter));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3845(onTradingOtherNotAllowed,_SafeCls_2545));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3275(onTradingAccepted,_SafeCls_2949));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3954(onBotAdded));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2835(onAvatarEffects));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3355(onGoToBreedingNestFailure));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3864(onTradingCompleted,_SafeCls_2675));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3453(onAvatarEffectAdded));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3826(onTradingConfirmation,_SafeCls_3541));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2624(onAvatarEffectActivated));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3204(onBadgeReceived));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3671(onTradingYouAreNotAllowed,_SafeCls_3403));
         _com.addHabboConnectionMessageEvent(new _SafeCls_1928(onRoomLeft));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3250(onTradeSilverFee));
         _com.addHabboConnectionMessageEvent(new _SafeCls_2441(onTradeNfts));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3331(onBotRemoved));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3477(onBadgePointLimits));
         _com.addHabboConnectionMessageEvent(new _SafeCls_3445(onTradingOpen,_SafeCls_3135));
      }
      
      public function dispose() : void
      {
         _inventory = null;
         _com = null;
      }
      
      public function onFurniList(param1:_SafeCls_3691) : void
      {
         var _loc4_:_SafeCls_2513 = param1.getParser();
         if(_loc4_ == null)
         {
            return;
         }
         if(!_inventory.isMainViewInitialized)
         {
            _inventory.initializeFurniturePage();
         }
         var _loc2_:FurniModel = _inventory.furniModel;
         if(_loc2_ == null)
         {
            return;
         }
         if(_SafeStr_7205 == null)
         {
            _SafeStr_7205 = new Vector.<_SafeCls_481>(_loc4_.totalFragments,true);
         }
         var _loc5_:_SafeCls_481 = new _SafeCls_481();
         _loc5_.concatenate(_loc4_.furniFragment);
         var _loc3_:_SafeCls_481 = addMessageFragment(_loc5_,_loc4_.totalFragments,_loc4_.fragmentNo,_SafeStr_7205);
         if(!_loc3_)
         {
            return;
         }
         _loc2_.insertFurniture(_loc3_);
         _SafeStr_7205 = null;
         _inventory.events.dispatchEvent(new HabboInventoryFurniListParsedEvent("furni"));
      }
      
      public function onFurnitureAddOrUpdate(param1:IMessageEvent) : void
      {
         var _loc2_:FurnitureItem = null;
         var _loc5_:GroupItem = null;
         var _loc3_:_SafeCls_3289 = (param1 as _SafeCls_3306).getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc7_:FurniModel = _inventory.furniModel;
         if(_loc7_ == null || !_loc7_.isListInited())
         {
            return;
         }
         var _loc8_:Vector.<GroupItem> = new Vector.<GroupItem>();
         var _loc6_:Vector.<_SafeCls_3243> = _loc3_.getFurni();
         for each(var _loc4_ in _loc6_)
         {
            _loc5_ = _loc7_.getItemWithStripId(_loc4_.itemId);
            if(_loc5_)
            {
               _loc2_ = _loc5_.getItem(_loc4_.itemId);
               if(_loc2_)
               {
                  _loc2_.update(_loc4_);
                  _loc5_.hasUnseenItems = true;
               }
            }
            else
            {
               _loc2_ = new FurnitureItem(_loc4_);
               _loc5_ = _loc7_.addOrUpdateItem(_loc2_,false);
               _loc8_.push(_loc5_);
            }
         }
         if(_loc8_.length > 0)
         {
            _loc7_.updateUnseenItemsThumbs(_loc8_,false);
         }
         _loc7_.setViewToState();
         _loc7_.updateView();
      }
      
      public function onFurniListRemove(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3325 = (param1 as _SafeCls_3501).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc5_:FurniModel = _inventory.furniModel;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc4_:int = _loc2_.stripId;
         var _loc3_:GroupItem = _loc5_.removeFurni(_loc4_);
         if(_loc3_)
         {
            _loc5_.resetUnseenItems();
         }
      }
      
      public function onFurniListRemoveMultiple(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3854 = (param1 as _SafeCls_3469).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:FurniModel = _inventory.furniModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:Boolean = _loc4_.removeFurnis(_loc2_.stripIds);
         if(_loc3_)
         {
            _loc4_.resetUnseenItems();
         }
      }
      
      public function onFurniListInvalidate(param1:IMessageEvent) : void
      {
         _inventory.setInventoryCategoryInit("furni",false);
         _inventory.setInventoryCategoryInit("rentables",false);
      }
      
      public function onPostItPlaced(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2620 = (param1 as _SafeCls_2404).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:FurniModel = _inventory.furniModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:int = _loc2_.id;
         var _loc5_:int = _loc2_.itemsLeft;
         _loc3_.updatePostItCount(_loc4_,_loc5_);
      }
      
      public function onAvatarEffects(param1:IMessageEvent) : void
      {
         var _loc5_:int = 0;
         var _loc4_:_SafeCls_2474 = null;
         var _loc7_:Effect = null;
         if(_inventory == null)
         {
            return;
         }
         var _loc6_:EffectsModel = _inventory.effectsModel;
         if(_loc6_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_3879 = (param1 as _SafeCls_2835).getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:Array = _loc3_.effects;
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc5_] as _SafeCls_2474;
            _loc7_ = new Effect();
            _loc7_.type = _loc4_.type;
            _loc7_.subType = _loc4_.subType;
            _loc7_.duration = _loc4_.duration;
            _loc7_.isPermanent = _loc4_.isPermanent;
            _loc7_.amountInInventory = _loc4_.inactiveEffectsInInventory;
            if(_loc4_.secondsLeftIfActive >= 0)
            {
               _loc7_.isActive = true;
               _loc7_.secondsLeft = _loc4_.secondsLeftIfActive;
               _loc7_.amountInInventory++;
            }
            else if(_loc4_.secondsLeftIfActive == -1)
            {
               _loc7_.isActive = false;
               _loc7_.secondsLeft = _loc4_.duration;
            }
            _loc6_.addEffect(_loc7_,false);
            _loc5_++;
         }
         _inventory.setInventoryCategoryInit("effects");
         _loc6_.refreshViews();
         _inventory.notifyChangedEffects();
      }
      
      public function onAvatarEffectAdded(param1:IMessageEvent) : void
      {
         var _loc5_:EffectsModel = _inventory.effectsModel;
         if(_loc5_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3656 = (param1 as _SafeCls_3453).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc7_:int = _loc2_.type;
         var _loc6_:int = _loc2_.subType;
         var _loc8_:int = _loc2_.duration;
         var _loc3_:Boolean = _loc2_.isPermanent;
         var _loc4_:Effect = new Effect();
         _loc4_.type = _loc7_;
         _loc4_.subType = _loc6_;
         _loc4_.duration = _loc8_;
         _loc4_.isPermanent = _loc3_;
         _loc4_.secondsLeft = _loc8_;
         _loc5_.addEffect(_loc4_);
         _inventory.notifyChangedEffects();
      }
      
      public function onAvatarEffectActivated(param1:IMessageEvent) : void
      {
         var _loc3_:EffectsModel = _inventory.effectsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2974 = (param1 as _SafeCls_2624).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:int = _loc2_.type;
         _loc3_.setEffectActivated(_loc4_);
         _inventory.notifyChangedEffects();
      }
      
      public function onAvatarEffectExpired(param1:IMessageEvent) : void
      {
         var _loc3_:EffectsModel = _inventory.effectsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3784 = (param1 as _SafeCls_3414).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:int = _loc2_.type;
         _loc3_.setEffectExpired(_loc4_);
         _inventory.notifyChangedEffects();
      }
      
      public function onClubStatus(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1956 = (param1 as _SafeCls_2180).getParser();
         if(_loc2_.productName == "habbo_club" || _loc2_.productName == "club_habbo")
         {
            _inventory.setClubStatus(_loc2_.periodsSubscribedAhead,_loc2_.daysToPeriodEnd,_loc2_.hasEverBeenMember,_loc2_.isVIP,_loc2_.responseType == 3,_loc2_.responseType == 4,_loc2_.minutesUntilExpiration,_loc2_.minutesSinceLastModified);
            _inventory.events.dispatchEvent(new HabboInventoryHabboClubEvent());
         }
      }
      
      public function onBadges(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_3564 = (param1 as _SafeCls_3926).getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:BadgesModel = _inventory.badgesModel;
         if(_loc4_ == null)
         {
            return;
         }
         if(_SafeStr_7439 == null)
         {
            _SafeStr_4813 = getTimer();
            _SafeStr_7439 = new Vector.<_SafeCls_481>(_loc3_.totalFragments,true);
         }
         var _loc5_:_SafeCls_481 = new _SafeCls_481();
         _loc5_.concatenate(_loc3_.currentFragment);
         var _loc2_:_SafeCls_481 = addMessageFragment(_loc5_,_loc3_.totalFragments,_loc3_.fragmentNo,_SafeStr_7439);
         if(!_loc2_)
         {
            return;
         }
         _SafeStr_7439 = null;
         var _loc6_:int = getTimer() - _SafeStr_4813;
         _SafeStr_4813 = 0;
         _SafeCls_51.log("Parsing badges took: " + _loc6_ + "ms");
         _SafeStr_4813 = getTimer();
         _loc4_.initBadges(_loc2_);
         _loc6_ = getTimer() - _SafeStr_4813;
         _SafeStr_4813 = 0;
         _SafeCls_51.log("Initializing badges took: " + _loc6_ + "ms");
         _loc4_.updateView();
         _inventory.setInventoryCategoryInit("badges");
      }
      
      public function onCollectibles(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_3182 = (param1 as _SafeCls_3840).getParser();
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:CollectiblesModel = _inventory.collectiblesModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc5_:_SafeCls_481 = new _SafeCls_481();
         for each(var _loc2_ in _loc3_.items)
         {
            _loc5_.add(_loc2_.assetId,_loc2_);
         }
         _loc4_.initCollectibles(_loc5_);
      }
      
      public function onTradeNfts(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2725 = (param1 as _SafeCls_2441).getParser();
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:CollectiblesModel = _inventory.collectiblesModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_481 = parseNftTradeMap(_loc2_.myItems,_loc4_);
         var _loc5_:_SafeCls_481 = parseNftTradeMap(_loc2_.theirItems,_loc4_);
         var _loc6_:TradingModel = _inventory.tradingModel;
         if(_loc6_ == null)
         {
            return;
         }
         _loc6_.updateNftItems(_loc3_,_loc5_,_loc2_.myItems.length,_loc2_.theirItems.length);
      }
      
      public function parseNftTradeMap(param1:Vector.<_SafeCls_3102>, param2:CollectiblesModel) : _SafeCls_481
      {
         var _loc6_:String = null;
         var _loc7_:CollectibleGroupedItem = null;
         var _loc4_:* = undefined;
         var _loc5_:_SafeCls_481 = new _SafeCls_481();
         for each(var _loc3_ in param1)
         {
            _loc6_ = _loc3_.productCode;
            _loc7_ = _loc5_.getValue(_loc6_);
            if(_loc7_ == null)
            {
               _loc4_ = new Vector.<Number>();
               _loc4_.push(_loc3_.assetId);
               _loc7_ = new CollectibleGroupedItem(_loc3_,_loc4_,param2);
               _loc5_.add(_loc6_,_loc7_);
               _loc7_.initializeImage();
            }
            else
            {
               _loc7_.addAssetId(_loc3_.assetId);
            }
         }
         return _loc5_;
      }
      
      public function onBadgePointLimits(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3205 = (param1 as _SafeCls_3477).getParser();
         for each(var _loc3_ in _loc2_.data)
         {
            _inventory.localization.setBadgePointLimit(_loc3_.badgeId,_loc3_.limit);
         }
      }
      
      public function onUserBadges(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2067 = param1 as _SafeCls_2067;
         if(_loc2_.userId != _inventory.sessionData.userId)
         {
            return;
         }
         var _loc4_:BadgesModel = _inventory.badgesModel;
         if(_loc4_ == null)
         {
            return;
         }
         _SafeStr_4813 = getTimer();
         for each(var _loc3_ in _loc2_.selectedBadges)
         {
            _loc4_.updateBadge(_loc3_.badgeCode,true,0,_loc3_.ownerCount,_loc3_.badgeRarityId);
         }
         var _loc5_:int = getTimer() - _SafeStr_4813;
         _SafeStr_4813 = 0;
         _SafeCls_51.log("Updating badges " + _loc2_.selectedBadges.length + "took: " + _loc5_ + "ms");
         _SafeStr_4813 = getTimer();
         _loc4_.updateView();
         _loc5_ = getTimer() - _SafeStr_4813;
         _SafeStr_4813 = 0;
         _SafeCls_51.log("Updating badge view took: " + _loc5_ + "ms");
      }
      
      public function onAchievementReceived(param1:IMessageEvent) : void
      {
         var _loc4_:_SafeCls_2009 = param1 as _SafeCls_2009;
         var _loc3_:_SafeCls_1809 = _loc4_.getParser();
         var _loc2_:BadgesModel = _inventory.badgesModel;
         if(_loc2_ != null)
         {
            _loc2_.updateBadge(_loc3_.data.badgeCode,false,_loc3_.data.badgeId,_loc3_.data.ownerCount,_loc3_.data.badgeRarityId);
            _loc2_.removeBadge(_loc3_.data.removedBadgeCode);
            _loc2_.updateView();
         }
      }
      
      public function onBadgeReceived(param1:IMessageEvent) : void
      {
         var _loc3_:_SafeCls_3771 = _SafeCls_3204(param1).getParser();
         var _loc2_:BadgesModel = _inventory.badgesModel;
         if(_loc2_ != null)
         {
            _loc2_.updateBadge(_loc3_.badgeCode,false,_loc3_.badgeId,_loc3_.ownerCount,_loc3_.badgeRarityId);
            _loc2_.updateView();
         }
      }
      
      public function onAchievementsScore(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3627 = param1 as _SafeCls_3627;
         var _loc3_:_SafeCls_2637 = _loc2_.getParser() as _SafeCls_2637;
         if(_loc3_ == null)
         {
            return;
         }
         _inventory.localization.registerParameter("achievements_score_description","score",_loc3_.score.toString());
      }
      
      private function onTradingOpen(param1:IMessageEvent) : void
      {
         var _loc14_:int = 0;
         if(!_inventory)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - inventory is null!");
            return;
         }
         var _loc2_:ISessionDataManager = _inventory.sessionData;
         var _loc17_:IRoomSession = _inventory.roomSession;
         if(!_loc2_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - sessionData not available!");
            return;
         }
         if(!_loc17_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - roomSession not available!");
            return;
         }
         _inventory.toggleInventorySubPage("trading");
         var _loc6_:_SafeCls_3445 = param1 as _SafeCls_3445;
         if(!_loc6_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","event is of unknown type:" + param1 + "!");
            return;
         }
         var _loc9_:int = _loc6_.userID;
         var _loc3_:_SafeCls_1826 = _loc17_.userDataManager.getUserData(_loc9_);
         if(!_loc3_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - failed to retrieve own user data!");
            return;
         }
         var _loc7_:String = _loc3_.name;
         var _loc5_:Boolean = _loc6_.userCanTrade > 0;
         var _loc15_:int = _loc6_.otherUserID;
         var _loc16_:_SafeCls_1826 = _loc17_.userDataManager.getUserData(_loc15_);
         if(!_loc16_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - failed to retrieve other user data!");
            return;
         }
         var _loc12_:String = _loc16_.name;
         var _loc11_:Boolean = _loc6_.otherUserCanTrade > 0;
         var _loc4_:Boolean = _loc15_ == _loc2_.userId;
         if(_loc15_ == _loc2_.userId)
         {
            _loc14_ = _loc9_;
            var _loc10_:String = _loc7_;
            var _loc8_:Boolean = _loc5_;
            _loc9_ = _loc15_;
            _loc7_ = _loc12_;
            _loc5_ = _loc11_;
            _loc15_ = _loc14_;
            _loc12_ = _loc10_;
            _loc11_ = _loc8_;
         }
         var _loc13_:TradingModel = _inventory.tradingModel;
         if(_loc13_ != null)
         {
            _loc13_.startTrading(_loc9_,_loc7_,_loc5_,_loc15_,_loc12_,_loc11_,_loc4_);
         }
      }
      
      private function onTradingOpenFailed(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingClose(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingCompleted(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingAccepted(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradeSilverFee(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradeSilverSet(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingConfirmation(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingItemList(param1:IMessageEvent) : void
      {
         var _loc8_:GroupItem = null;
         var _loc2_:_SafeCls_3801 = param1 as _SafeCls_3801;
         var _loc4_:_SafeCls_481 = new _SafeCls_481();
         var _loc5_:_SafeCls_481 = new _SafeCls_481();
         var _loc6_:int = _inventory.sessionData.userId;
         var _loc3_:FurniModel = _inventory.furniModel;
         if(_loc3_ == null)
         {
            return;
         }
         if(_inventory.getBoolean("trading.warning.enabled") && _loc2_.secondUserNumCredits > 0)
         {
            _loc8_ = _inventory.furniModel.createCreditGroupItem(_loc2_.secondUserNumCredits);
            _loc5_.add("credit_groupitem_type_id",_loc8_);
         }
         populateItemGroups(_loc2_.firstUserItemArray,_loc4_,_loc2_.firstUserID == _loc6_);
         populateItemGroups(_loc2_.secondUserItemArray,_loc5_,_loc2_.secondUserID == _loc6_);
         var _loc7_:TradingModel = _inventory.tradingModel;
         if(_loc7_ != null)
         {
            _loc7_.updateItemGroupMaps(_loc2_,_loc4_,_loc5_);
         }
      }
      
      private function populateItemGroups(param1:Array, param2:_SafeCls_481, param3:Boolean) : void
      {
         var _loc9_:GroupItem = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc5_:String = null;
         var _loc4_:_SafeCls_2650 = null;
         var _loc6_:int = 0;
         var _loc10_:uint = param1.length;
         _loc6_ = 0;
         while(_loc6_ < _loc10_)
         {
            _loc4_ = param1[_loc6_] as _SafeCls_2650;
            _loc7_ = _loc4_.itemTypeId;
            _loc8_ = _loc4_.category;
            _loc5_ = _loc4_.itemType + String(_loc7_);
            if(!_loc4_.isGroupable || isFurniExternalImage(_loc4_.itemTypeId))
            {
               _loc5_ = "itemid" + _loc4_.itemId;
            }
            if(_loc4_.category == 6)
            {
               _loc5_ = String(_loc7_) + "poster" + _loc4_.stuffData.getLegacyString();
            }
            else if(_loc4_.category == 17)
            {
               _loc5_ = TradingModel.getGuildFurniType(_loc7_,_loc4_.stuffData);
            }
            _loc9_ = _loc4_.isGroupable && !isFurniExternalImage(_loc4_.itemTypeId) ? param2.getValue(_loc5_) as GroupItem : null;
            if(_loc9_ == null)
            {
               _loc9_ = _inventory.furniModel.createGroupItem(_loc7_,_loc8_,_loc4_.stuffData);
               param2.add(_loc5_,_loc9_);
            }
            _loc9_.push(new FurnitureItem(_loc4_));
            _loc6_++;
         }
      }
      
      private function isFurniExternalImage(param1:int) : Boolean
      {
         var _loc2_:_SafeCls_2302 = _inventory.getFurnitureData(param1,"i");
         return _loc2_ && _loc2_.isExternalImageType;
      }
      
      private function onTradingNotOpen(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingOtherNotAllowed(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onTradingYouAreNotAllowed(param1:IMessageEvent) : void
      {
         var _loc2_:TradingModel = _inventory.tradingModel;
         if(_loc2_ != null)
         {
            _loc2_.handleMessageEvent(param1);
         }
      }
      
      private function onRoomLeft(param1:IMessageEvent) : void
      {
         _inventory.closeView();
         _inventory.furniModel.roomLeft();
      }
      
      private function onFlatAccessDenied(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2583 = (param1 as _SafeCls_2480).getParser();
         if(_inventory.sessionData == null || _loc2_.userName != _inventory.sessionData.userName)
         {
            return;
         }
         _inventory.closeView();
         _inventory.furniModel.roomLeft();
      }
      
      private function onPets(param1:_SafeCls_3085) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc4_:PetsModel = _inventory.petsModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_2926 = param1.getParser();
         if(_SafeStr_7166 == null)
         {
            _SafeStr_7166 = new Vector.<_SafeCls_481>(_loc3_.totalFragments,true);
         }
         var _loc5_:_SafeCls_481 = new _SafeCls_481();
         _loc5_.concatenate(_loc3_.petListFragment);
         var _loc2_:_SafeCls_481 = addMessageFragment(_loc5_,_loc3_.totalFragments,_loc3_.fragmentNo,_SafeStr_7166);
         if(!_loc2_)
         {
            return;
         }
         _inventory.petsModel.updatePets(_loc2_);
         _SafeStr_7166 = null;
      }
      
      private function onPetAdded(param1:_SafeCls_3510) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:PetsModel = _inventory.petsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2868 = param1.getParser();
         _loc3_.addPet(_loc2_.pet);
         if(_loc2_.openInventory())
         {
         }
      }
      
      private function onGoToBreedingNestFailure(param1:_SafeCls_3355) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc2_:String = "${gotobreedingnestfailure.getnest}";
         var _loc3_:Function = getNest;
         if(param1.getParser().reason == 6)
         {
            _loc2_ = "${gotobreedingnestfailure.getfood}";
            _loc3_ = getFood;
         }
         _inventory.windowManager.simpleAlert("${gotobreedingnestfailure.caption}","${gotobreedingnestfailure.subtitle}","${gotobreedingnestfailure.message." + param1.getParser().reason + "}",_loc2_,"",null,null,_loc3_);
      }
      
      private function getNest() : void
      {
         var _loc1_:String = _inventory.getProperty("gotobreedingnestfailure.catalogpage.nests");
         _inventory.catalog.openCatalogPage(_loc1_);
      }
      
      private function getFood() : void
      {
         var _loc1_:String = _inventory.getProperty("gotobreedingnestfailure.catalogpage.food");
         _inventory.catalog.openCatalogPage(_loc1_);
      }
      
      private function onPetRemoved(param1:_SafeCls_2397) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:PetsModel = _inventory.petsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3370 = param1.getParser();
         _loc3_.removePet(_loc2_.petId);
      }
      
      private function onBots(param1:_SafeCls_3058) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:BotsModel = _inventory.botsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3735 = param1.getParser();
         _loc3_.updateItems(_loc2_.items);
         _inventory.setInventoryCategoryInit("bots");
         _loc3_.setListInitialized();
      }
      
      private function onBotRemoved(param1:_SafeCls_3331) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:BotsModel = _inventory.botsModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3094 = param1.getParser();
         _loc3_.removeItem(_loc2_.itemId);
      }
      
      private function onBotAdded(param1:_SafeCls_3954) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:BotsModel = _inventory.botsModel;
         if(_loc3_ == null)
         {
            return;
         }
         if(_loc3_.items.length >= _inventory.botsMax)
         {
            return;
         }
         var _loc2_:_SafeCls_3675 = param1.getParser();
         _loc3_.addItem(_loc2_.item);
      }
      
      private function onMarketplaceConfiguration(param1:_SafeCls_1967) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc4_:MarketplaceModel = _inventory.marketplaceModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1990 = param1.getParser();
         _loc4_.isEnabled = _loc3_.isEnabled;
         _loc4_.commission = _loc3_.commission;
         _loc4_.tokenBatchPrice = _loc3_.tokenBatchPrice;
         _loc4_.tokenBatchSize = _loc3_.tokenBatchSize;
         _loc4_.offerMinPrice = _loc3_.offerMinPrice;
         _loc4_.offerMaxPrice = _loc3_.offerMaxPrice;
         _loc4_.expirationHours = _loc3_.expirationHours;
         _loc4_.averagePricePeriod = _loc3_.averagePricePeriod;
         _loc4_.sellingFeePercentage = _loc3_.sellingFeePercentage;
         _loc4_.revenueLimit = _loc3_.revenueLimit;
         _loc4_.halfTaxLimit = _loc3_.halfTaxLimit;
         _inventory.setInventoryCategoryInit("marketplace");
         var _loc2_:FurniModel = _inventory.furniModel;
         if(_loc2_ != null)
         {
            _loc2_.updateView();
         }
      }
      
      private function onMarketplaceCanMakeOfferResult(param1:_SafeCls_2547) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:MarketplaceModel = _inventory.marketplaceModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3545 = param1.getParser();
         _loc3_.proceedOfferMaking(_loc2_.resultCode,_loc2_.tokenCount);
      }
      
      private function onMarketplaceMakeOfferResult(param1:_SafeCls_2285) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc3_:MarketplaceModel = _inventory.marketplaceModel;
         if(_loc3_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2073 = param1.getParser();
         _loc3_.endOfferMaking(_loc2_.result);
      }
      
      private function onMarketplaceItemStats(param1:_SafeCls_2085) : void
      {
         if(param1 == null || _inventory == null)
         {
            return;
         }
         var _loc4_:MarketplaceModel = _inventory.marketplaceModel;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1931 = param1.getParser();
         var _loc3_:_SafeCls_2226 = new _SafeCls_2226();
         _loc3_.averagePrice = _loc2_.averagePrice;
         _loc3_.offerCount = _loc2_.offerCount;
         _loc3_.historyLength = _loc2_.historyLength;
         _loc3_.dayOffsets = _loc2_.dayOffsets;
         _loc3_.averagePrices = _loc2_.averagePrices;
         _loc3_.soldAmounts = _loc2_.soldAmounts;
         _loc3_.furniCategoryId = _loc2_.furniCategoryId;
         _loc3_.furniTypeId = _loc2_.furniTypeId;
         _loc3_.lowestCurrentPrice = _loc2_.lowestCurrentPrice;
         _loc3_.suggestedPrice = _loc2_.suggestedPrice;
         _loc4_.setItemStats(_loc3_);
      }
      
      private function onNotEnoughCredits(param1:_SafeCls_2273) : void
      {
         if(!param1 || !_inventory)
         {
            return;
         }
         var _loc2_:MarketplaceModel = _inventory.marketplaceModel;
         if(_loc2_ == null)
         {
            return;
         }
         _loc2_.onNotEnoughCredits();
      }
      
      private function onUserRights(param1:IMessageEvent) : void
      {
         var _loc2_:MarketplaceModel = null;
         if(_inventory.isInventoryCategoryInit("marketplace"))
         {
            _loc2_ = _inventory.marketplaceModel;
            if(_loc2_ == null)
            {
               return;
            }
            _loc2_.requestInitialization();
         }
      }
      
      private function onFigureSetIds(param1:_SafeCls_3295) : void
      {
         _inventory.updatePurchasedFigureSetIds(param1.getParser().figureSetIds,param1.getParser().boundFurnitureNames);
      }
      
      private function onRoomEnter(param1:IMessageEvent) : void
      {
         if(_inventory.getBoolean("effects.reactivate.on.room.entry"))
         {
            _inventory.effectsModel.reactivateLastEffect();
         }
         _inventory.furniModel.roomEntered();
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
      
      private function onWiredTradeInitiate(param1:_SafeCls_3385) : void
      {
         if(!_inventory)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - inventory is null!");
            return;
         }
         var _loc2_:ISessionDataManager = _inventory.sessionData;
         var _loc8_:IRoomSession = _inventory.roomSession;
         if(!_loc2_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - sessionData not available!");
            return;
         }
         if(!_loc8_)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Trading open - roomSession not available!");
            return;
         }
         var _loc4_:_SafeCls_3617 = param1.getParser();
         var _loc3_:TradeRequirement = _loc4_.requirement;
         if(_loc3_ != null && _loc3_.rules != null && _loc3_.rules.youGiveRule == null)
         {
            ErrorReportStorage.addDebugData("IncomingEvent","Initiated a trade where the user gives nothing - not possible");
            return;
         }
         var _loc9_:Boolean = _loc4_.showRequirementsImmediate;
         var _loc6_:Boolean = _loc4_.overridePreviousTrade;
         var _loc5_:int = _loc4_.timeoutSeconds;
         var _loc7_:WiredTradingModel = _inventory.wiredTradingModel;
         if(_loc7_ != null)
         {
            _loc7_.onWiredTradeInitiate(_loc3_,_loc9_,_loc6_,_loc5_);
         }
      }
      
      private function onWiredTradeCancelled(param1:_SafeCls_3910) : void
      {
         _inventory.wiredTradingModel.tradeIsCancelled((param1.getParser() as _SafeCls_3010).transactionFailureTypeId);
      }
      
      private function onWiredTradeCompleted(param1:_SafeCls_3951) : void
      {
         _inventory.wiredTradingModel.tradeIsCompleted();
      }
      
      private function onWiredTradeItemsUpdate(param1:_SafeCls_3110) : void
      {
         var _loc8_:GroupItem = null;
         var _loc6_:_SafeCls_481 = new _SafeCls_481();
         var _loc5_:_SafeCls_481 = new _SafeCls_481();
         var _loc2_:FurniModel = _inventory.furniModel;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc4_:_SafeCls_3202 = param1.getParser();
         var _loc3_:_SafeCls_3573 = _loc4_.tradingItems;
         if(_loc3_.secondUserNumCredits > 0)
         {
            _loc8_ = _inventory.furniModel.createCreditGroupItem(_loc3_.secondUserNumCredits);
            _loc5_.add("credit_groupitem_type_id",_loc8_);
         }
         populateItemGroups(_loc3_.firstUserItemArray,_loc6_,true);
         populateItemGroups(_loc3_.secondUserItemArray,_loc5_,false);
         var _loc7_:WiredTradingModel = _inventory.wiredTradingModel;
         if(_loc7_ != null)
         {
            _loc7_.updateItemGroupMaps(_loc3_,_loc6_,_loc5_,_loc4_.canAccept,_loc4_.extra);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1809 = "_-yB"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_1928 = "_-z1u"
 * @identifier _SafeCls_1931 = "_-I24"
 * @identifier _SafeCls_1951 = "_-Q2O"
 * @identifier _SafeCls_1956 = "_-K0"
 * @identifier _SafeCls_1967 = "_-Ee"
 * @identifier _SafeCls_1990 = "_-9q"
 * @identifier _SafeCls_2009 = "_-F2Z"
 * @identifier _SafeCls_2067 = "_-v1C"
 * @identifier _SafeCls_2073 = "_-O2T"
 * @identifier _SafeCls_2085 = "_-C2A"
 * @identifier _SafeCls_2134 = "_-zp"
 * @identifier _SafeCls_2180 = "_-ww"
 * @identifier _SafeCls_2226 = "_-yK"
 * @identifier _SafeCls_2273 = "_-32g"
 * @identifier _SafeCls_2285 = "_-V1U"
 * @identifier _SafeCls_2301 = "_-7I"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2397 = "_-91s"
 * @identifier _SafeCls_2404 = "_-QQ"
 * @identifier _SafeCls_2440 = "_-D10"
 * @identifier _SafeCls_2441 = "_-CI"
 * @identifier _SafeCls_2474 = "_-tE"
 * @identifier _SafeCls_2480 = "_-r1X"
 * @identifier _SafeCls_2513 = "_-P2u"
 * @identifier _SafeCls_2545 = "_-ew"
 * @identifier _SafeCls_2547 = "_-u1U"
 * @identifier _SafeCls_2583 = "_-3S"
 * @identifier _SafeCls_2620 = "_-f1R"
 * @identifier _SafeCls_2624 = "_-Rm"
 * @identifier _SafeCls_2637 = "_-QU"
 * @identifier _SafeCls_2650 = "_-X12"
 * @identifier _SafeCls_2675 = "_-a12"
 * @identifier _SafeCls_2725 = "_-1w"
 * @identifier _SafeCls_2835 = "_-W1F"
 * @identifier _SafeCls_2868 = "_-Z1"
 * @identifier _SafeCls_2926 = "_-A25"
 * @identifier _SafeCls_2949 = "_-G1N"
 * @identifier _SafeCls_2974 = "_-J2J"
 * @identifier _SafeCls_3010 = "_-FY"
 * @identifier _SafeCls_3058 = "_-82q"
 * @identifier _SafeCls_3085 = "_-cN"
 * @identifier _SafeCls_3094 = "_-y1T"
 * @identifier _SafeCls_3102 = "_-A1X"
 * @identifier _SafeCls_3110 = "_-j1A"
 * @identifier _SafeCls_3135 = "_-wX"
 * @identifier _SafeCls_3182 = "_-21J"
 * @identifier _SafeCls_3193 = "_-H2D"
 * @identifier _SafeCls_3202 = "_-011"
 * @identifier _SafeCls_3204 = "_-R2K"
 * @identifier _SafeCls_3205 = "_-M1Q"
 * @identifier _SafeCls_3236 = "_-7C"
 * @identifier _SafeCls_3243 = "_-91p"
 * @identifier _SafeCls_3250 = "_-P2F"
 * @identifier _SafeCls_3275 = "_-31Y"
 * @identifier _SafeCls_3289 = "_-F2d"
 * @identifier _SafeCls_3295 = "_-q1O"
 * @identifier _SafeCls_3300 = "_-R23"
 * @identifier _SafeCls_3306 = "_-A2o"
 * @identifier _SafeCls_3325 = "_-8m"
 * @identifier _SafeCls_3331 = "_-WL"
 * @identifier _SafeCls_3355 = "_-12t"
 * @identifier _SafeCls_3370 = "_-h12"
 * @identifier _SafeCls_3372 = "_-WH"
 * @identifier _SafeCls_3385 = "_-Xe"
 * @identifier _SafeCls_3403 = "_-a2p"
 * @identifier _SafeCls_3414 = "_-Yd"
 * @identifier _SafeCls_3445 = "_-A29"
 * @identifier _SafeCls_3453 = "_-T9"
 * @identifier _SafeCls_3469 = "_-bs"
 * @identifier _SafeCls_3477 = "_-Q1j"
 * @identifier _SafeCls_3501 = "_-A1h"
 * @identifier _SafeCls_3510 = "_-B1a"
 * @identifier _SafeCls_3541 = "_-r2"
 * @identifier _SafeCls_3545 = "_-Uz"
 * @identifier _SafeCls_3564 = "_-8g"
 * @identifier _SafeCls_3565 = "_-n1n"
 * @identifier _SafeCls_3573 = "_-z1l"
 * @identifier _SafeCls_3581 = "_-qw"
 * @identifier _SafeCls_3617 = "_-o14"
 * @identifier _SafeCls_3627 = "_-kN"
 * @identifier _SafeCls_3634 = "_-w1M"
 * @identifier _SafeCls_3656 = "_-E1p"
 * @identifier _SafeCls_3671 = "_-H1v"
 * @identifier _SafeCls_3675 = "_-C20"
 * @identifier _SafeCls_3691 = "_-T18"
 * @identifier _SafeCls_3735 = "_-51z"
 * @identifier _SafeCls_3771 = "_-xt"
 * @identifier _SafeCls_3784 = "_-C2c"
 * @identifier _SafeCls_3785 = "_-N2B"
 * @identifier _SafeCls_3801 = "_-f1t"
 * @identifier _SafeCls_3826 = "_-c1P"
 * @identifier _SafeCls_3840 = "_-L1f"
 * @identifier _SafeCls_3845 = "_-C2e"
 * @identifier _SafeCls_3854 = "_-Co"
 * @identifier _SafeCls_3864 = "_-R2v"
 * @identifier _SafeCls_3873 = "_-l1V"
 * @identifier _SafeCls_3879 = "_-T2W"
 * @identifier _SafeCls_3910 = "_-t8"
 * @identifier _SafeCls_3926 = "_-4y"
 * @identifier _SafeCls_3951 = "_-2O"
 * @identifier _SafeCls_3954 = "_-Qh"
 * @identifier _SafeCls_3989 = "_-62S"
 * @identifier _SafePkg_1708 = "_-q1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafePkg_1899 = "_-HU"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2393 = "_-D2t"
 * @identifier _SafePkg_2405 = "_-Mm"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafePkg_2442 = "_-LN"
 * @identifier _SafePkg_2475 = "_-i16"
 * @identifier _SafePkg_2514 = "_-zO"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafePkg_2638 = "_-qk"
 * @identifier _SafePkg_2651 = "_-vf"
 * @identifier _SafePkg_2726 = "_-mG"
 * @identifier _SafePkg_2864 = "_-W2Q"
 * @identifier _SafePkg_2931 = "_-a2A"
 * @identifier _SafePkg_2975 = "_-F1t"
 * @identifier _SafePkg_3095 = "_-a21"
 * @identifier _SafePkg_3111 = "_-QG"
 * @identifier _SafePkg_3206 = "_-A27"
 * @identifier _SafePkg_3296 = "_-Y1S"
 * @identifier _SafeStr_4813 = "_-4h"
 * @identifier _SafeStr_7166 = "_-E2z"
 * @identifier _SafeStr_7205 = "_-R5"
 * @identifier _SafeStr_7439 = "_-i1L"
 * @identifier _SafeStr_10479 = "_-F"
 */
