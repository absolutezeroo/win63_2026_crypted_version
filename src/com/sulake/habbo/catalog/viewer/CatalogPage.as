package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer.widgets.ActivityPointDisplayCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.AddOnBadgeViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BuilderAddonsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BuilderCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BuilderLoyaltyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BuilderSubscriptionCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BundleGridViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BundlePurchaseExtraInfoWidget;
   import com.sulake.habbo.catalog.viewer.widgets.BuyGuildWidget;
   import com.sulake.habbo.catalog.viewer.widgets.ClubBuyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.ClubGiftWidget;
   import com.sulake.habbo.catalog.viewer.widgets.ColourGridCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.FeaturedItemsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.FirstProductSelectorCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.GuildBadgeViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.GuildForumSelectorCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.GuildSelectorCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.ItemGridCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.LocalizationCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.LoyaltyVipBuyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.MadMoneyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.MarketPlaceCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.MarketPlaceOwnItemsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.NewPetsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.PetPreviewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.PetsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.ProductViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.PurchaseCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.RecyclerCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.RecyclerPrizesCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.RedeemItemCodeCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.RoomAdsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.RoomPreviewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SimplePriceCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SingleViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SoldLtdItemsCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SongDiskProductViewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SpacesNewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SpecialInfoWidget;
   import com.sulake.habbo.catalog.viewer.widgets.SpinnerCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.TextInputCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.TotalPriceWidget;
   import com.sulake.habbo.catalog.viewer.widgets.TraxPreviewCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.TrophyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.UniqueLimitedItemWidget;
   import com.sulake.habbo.catalog.viewer.widgets.UserBadgeSelectorCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.VipBuyCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets.WarningCatalogWidget;
   import com.sulake.habbo.catalog.viewer.widgets._SafeCls_2805;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.ProductOfferUpdatedEvent;
   import flash.events.Event;
   
   public class CatalogPage implements _SafeCls_2128
   {
      
      protected static const LAYOUT_MAGIC_PREFIX:String = "layout_";
      
      public static const MODE_NORMAL:int = 0;
      
      public static const MODE_SEARCH:int = 1;
      
      protected var _layout:XML;
      
      protected var _window:_SafeCls_1828;
      
      private var _SafeStr_5929:_SafeCls_2234;
      
      private var _SafeStr_7494:int;
      
      private var _layoutCode:String;
      
      private var _offers:Vector.<_SafeCls_1800>;
      
      private var _localization:_SafeCls_1886;
      
      private var _SafeStr_4569:Array = [];
      
      private var _widgetEvents:EventDispatcherWrapper;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_10298:int;
      
      private var _SafeStr_7147:ItemGridCatalogWidget;
      
      private var _SafeStr_8108:Boolean;
      
      private var _mode:int;
      
      public function CatalogPage(param1:_SafeCls_2234, param2:int, param3:String, param4:_SafeCls_1886, param5:Vector.<_SafeCls_1800>, param6:HabboCatalog, param7:Boolean, param8:int = -1)
      {
         super();
         _SafeStr_5929 = param1;
         _SafeStr_7494 = param2;
         _layoutCode = param3;
         _localization = param4;
         _offers = param5;
         _catalog = param6;
         for each(var _loc9_ in param5)
         {
            _loc9_.page = this;
         }
         _widgetEvents = new EventDispatcherWrapper();
         _SafeStr_4569 = [];
         _SafeStr_8108 = param7;
         if(param8 == -1)
         {
            _mode = 0;
         }
         else
         {
            _mode = param8;
         }
         init();
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get viewer() : _SafeCls_2234
      {
         return _SafeStr_5929;
      }
      
      public function get pageId() : int
      {
         return _mode == 1 ? -12345678 : _SafeStr_7494;
      }
      
      public function get layoutCode() : String
      {
         return _layoutCode;
      }
      
      public function get offers() : Vector.<_SafeCls_1800>
      {
         return _offers;
      }
      
      public function get localization() : _SafeCls_1886
      {
         return _localization;
      }
      
      public function get links() : Array
      {
         return _localization.getLinks(_layoutCode);
      }
      
      public function get hasLinks() : Boolean
      {
         return _localization.hasLinks(_layoutCode);
      }
      
      public function get acceptSeasonCurrencyAsCredits() : Boolean
      {
         return _SafeStr_8108;
      }
      
      public function get allowDragging() : Boolean
      {
         return _layoutCode != "sold_ltd_items";
      }
      
      public function set searchPageId(param1:int) : void
      {
         _SafeStr_10298 = param1;
      }
      
      public function get mode() : int
      {
         return _mode;
      }
      
      public function get isBuilderPage() : Boolean
      {
         return _SafeStr_5929.catalogType == "BUILDERS_CLUB";
      }
      
      public function selectOffer(param1:int) : void
      {
         var _loc3_:_SafeCls_2160 = null;
         var _loc4_:ITextFieldWindow = null;
         if(_SafeStr_7147 != null && param1 > -1)
         {
            _SafeCls_51.log("selecting offer " + param1);
            for each(var _loc2_ in _offers)
            {
               if(_loc2_.offerId == param1)
               {
                  _loc3_ = _loc2_.gridItem;
                  _SafeStr_7147.select(_loc3_,true);
               }
            }
         }
         if(_window && _window.findChildByName("trophyWidget") != null)
         {
            _loc4_ = _window.findChildByName("input_text") as ITextFieldWindow;
            _loc4_.focus();
            _loc4_.activate();
         }
      }
      
      public function dispose() : void
      {
         for each(var _loc2_ in _SafeStr_4569)
         {
            _loc2_.dispose();
         }
         _SafeStr_4569 = null;
         _localization.dispose();
         for each(var _loc1_ in _offers)
         {
            _loc1_.dispose();
         }
         _offers = new Vector.<_SafeCls_1800>(0);
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         if(_widgetEvents != null)
         {
            _widgetEvents.dispose();
            _widgetEvents = null;
         }
         _SafeStr_5929 = null;
         _layout = null;
         _SafeStr_7494 = 0;
         _layoutCode = "";
         _SafeStr_8108 = false;
      }
      
      public function init() : void
      {
         if(createWindow(layoutCode))
         {
            createWidgets();
         }
      }
      
      public function closed() : void
      {
         if(_SafeStr_4569 != null)
         {
            for each(var _loc1_ in _SafeStr_4569)
            {
               _loc1_.closed();
            }
         }
      }
      
      protected function createWindow(param1:String) : Boolean
      {
         if(param1 == "frontpage4")
         {
            param1 = "frontpage_featured";
         }
         var _loc2_:String = "layout_" + param1;
         if(_SafeStr_5929.viewerTags.indexOf("UBUNTU") > -1)
         {
            if(!viewer.catalog.assets.hasAsset(_loc2_))
            {
               _loc2_ = "old_" + _loc2_;
            }
         }
         else
         {
            _loc2_ = "old_" + _loc2_;
         }
         var _loc3_:XmlAsset = viewer.catalog.assets.getAssetByName(_loc2_) as XmlAsset;
         if(_loc3_ == null)
         {
            _SafeCls_51.log("Could not find asset for layout " + _loc2_);
            return false;
         }
         _layout = _loc3_.content as XML;
         _window = viewer.catalog.windowManager.buildFromXML(_layout) as _SafeCls_1828;
         if(_window == null)
         {
            _SafeCls_51.log("Could not create layout " + param1);
            return false;
         }
         return true;
      }
      
      private function localize() : void
      {
      }
      
      private function createWidgets() : void
      {
         createWidgetsRecursion(_window);
         initializeWidgets();
      }
      
      private function createWidgetsRecursion(param1:_SafeCls_1828) : void
      {
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_1828 = null;
         if(param1 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.numChildren)
            {
               _loc3_ = param1.getChildAt(_loc2_) as _SafeCls_1828;
               if(_loc3_ != null)
               {
                  createWidget(_loc3_);
                  createWidgetsRecursion(_loc3_);
               }
               _loc2_++;
            }
         }
      }
      
      private function createWidget(param1:_SafeCls_1828) : void
      {
         if(param1 == null)
         {
            return;
         }
         switch(param1.name)
         {
            case "itemGridWidget":
               if(_SafeStr_7147 == null)
               {
                  _SafeStr_7147 = new ItemGridCatalogWidget(param1,_catalog.sessionDataManager,_SafeStr_5929.catalogType);
                  _SafeStr_4569.push(_SafeStr_7147);
               }
               break;
            case "productViewWidget":
               _SafeStr_4569.push(new ProductViewCatalogWidget(param1,_catalog));
               break;
            case "songDiskProductViewWidget":
               _SafeStr_4569.push(new SongDiskProductViewCatalogWidget(param1,_catalog));
               break;
            case "singleViewWidget":
               _SafeStr_4569.push(new SingleViewCatalogWidget(param1,_catalog));
               break;
            case "purchaseWidget":
               _SafeStr_4569.push(new PurchaseCatalogWidget(param1,_catalog));
               break;
            case "colourGridWidget":
               _SafeStr_4569.push(new ColourGridCatalogWidget(param1));
               break;
            case "traxPreviewWidget":
               _SafeStr_4569.push(new TraxPreviewCatalogWidget(param1,_catalog.soundManager));
               break;
            case "redeemItemCodeWidget":
               _SafeStr_4569.push(new RedeemItemCodeCatalogWidget(param1));
               break;
            case "spacesNewWidget":
               _SafeStr_4569.push(new SpacesNewCatalogWidget(param1,_catalog.sessionDataManager,_SafeStr_5929.catalogType));
               break;
            case "roomPreviewWidget":
               _SafeStr_4569.push(new RoomPreviewCatalogWidget(param1));
               break;
            case "trophyWidget":
               _SafeStr_4569.push(new TrophyCatalogWidget(param1,_catalog));
               break;
            case "addOnBadgeViewWidget":
               _SafeStr_4569.push(new AddOnBadgeViewCatalogWidget(param1));
               break;
            case "petsWidget":
               _SafeStr_4569.push(new PetsCatalogWidget(param1,_catalog));
               break;
            case "newPetsWidget":
               _SafeStr_4569.push(new NewPetsCatalogWidget(param1,_catalog));
               break;
            case "roomAdsCatalogWidget":
               _SafeStr_4569.push(new RoomAdsCatalogWidget(param1,_catalog));
               break;
            case "textInputWidget":
               _SafeStr_4569.push(new TextInputCatalogWidget(param1));
               break;
            case "specialInfoWidget":
               _SafeStr_4569.push(new SpecialInfoWidget(param1));
               break;
            case "recyclerWidget":
               _SafeStr_4569.push(new RecyclerCatalogWidget(param1));
               break;
            case "recyclerPrizesWidget":
               _SafeStr_4569.push(new RecyclerPrizesCatalogWidget(param1));
               break;
            case "marketPlaceWidget":
               _SafeStr_4569.push(new MarketPlaceCatalogWidget(param1));
               break;
            case "marketPlaceOwnItemsWidget":
               _SafeStr_4569.push(new MarketPlaceOwnItemsCatalogWidget(param1));
               break;
            case "clubGiftWidget":
               _SafeStr_4569.push(new ClubGiftWidget(param1,_catalog.getClubGiftController(),_catalog));
               break;
            case "clubBuyWidget":
               _SafeStr_4569.push(new ClubBuyCatalogWidget(param1));
               break;
            case "vipBuyWidget":
               _SafeStr_4569.push(new VipBuyCatalogWidget(param1,_catalog));
               break;
            case "loyaltyVipBuyWidget":
               _SafeStr_4569.push(new LoyaltyVipBuyCatalogWidget(param1,_catalog));
               break;
            case "vipGiftWidget":
               _SafeStr_4569.push(new VipBuyCatalogWidget(param1,_catalog,true));
               break;
            case "activityPointDisplayWidget":
               _SafeStr_4569.push(new ActivityPointDisplayCatalogWidget(param1));
               break;
            case "madMoneyWidget":
               _SafeStr_4569.push(new MadMoneyCatalogWidget(param1));
               break;
            case "buyGuildWidget":
               _SafeStr_4569.push(new BuyGuildWidget(param1));
               break;
            case "guildBadgeViewWidget":
               _SafeStr_4569.push(new GuildBadgeViewCatalogWidget(param1,_catalog.getGroupMembershipsController()));
               break;
            case "guildSelectorWidget":
               _SafeStr_4569.push(new GuildSelectorCatalogWidget(param1,_catalog.getGroupMembershipsController()));
               break;
            case "guildForumSelectorWidget":
               _SafeStr_4569.push(new GuildForumSelectorCatalogWidget(param1,_catalog.getGroupMembershipsController()));
               break;
            case "petPreviewWidget":
               _SafeStr_4569.push(new PetPreviewCatalogWidget(param1,_catalog));
               break;
            case "spinnerWidget":
               _SafeStr_4569.push(new SpinnerCatalogWidget(param1,_catalog));
               break;
            case "bundlePurchaseExtraInfoWidget":
               _SafeStr_4569.push(new BundlePurchaseExtraInfoWidget(param1,_catalog));
               break;
            case "totalPriceWidget":
               _SafeStr_4569.push(new TotalPriceWidget(param1,_catalog));
               break;
            case "limitedItemWidget":
               _SafeStr_4569.push(new UniqueLimitedItemWidget(param1,_catalog));
               break;
            case "soldLtdItemsWidget":
               _SafeStr_4569.push(new SoldLtdItemsCatalogWidget(param1,_catalog));
               break;
            case "userBadgeSelectorWidget":
               _SafeStr_4569.push(new UserBadgeSelectorCatalogWidget(param1,_catalog));
               break;
            case "bundleGridScrollWidget":
               _SafeStr_4569.push(new BundleGridViewCatalogWidget(param1));
               break;
            case "simplePriceWidget":
               _SafeStr_4569.push(new SimplePriceCatalogWidget(param1,_catalog));
               break;
            case "builderWidget":
               _SafeStr_4569.push(new BuilderCatalogWidget(param1,_catalog));
               break;
            case "builderSubscriptionWidget":
               _SafeStr_4569.push(new BuilderSubscriptionCatalogWidget(param1,_catalog));
               break;
            case "builderAddonsWidget":
               _SafeStr_4569.push(new BuilderAddonsCatalogWidget(param1,_catalog));
               break;
            case "builderLoyaltyWidget":
               _SafeStr_4569.push(new BuilderLoyaltyCatalogWidget(param1,_catalog));
               break;
            case "warningWidget":
               _SafeStr_4569.push(new WarningCatalogWidget(param1));
               break;
            case "firstProductAutoSelectorWidget":
               _SafeStr_4569.push(new FirstProductSelectorCatalogWidget(param1));
               break;
            case "featuredItemsWidget":
               _SafeStr_4569.push(new FeaturedItemsCatalogWidget(param1,_catalog));
         }
      }
      
      private function initializeWidgets() : void
      {
         var _loc3_:* = null;
         var _loc6_:ColourGridCatalogWidget = null;
         var _loc7_:ItemGridCatalogWidget = null;
         var _loc1_:_SafeCls_1828 = null;
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_1828 = null;
         var _loc2_:Array = [];
         if(_layoutCode == "default_3x3_color_grouping")
         {
            _loc1_ = _window.findChildByName("itemGridWidget") as _SafeCls_1828;
            _loc4_ = 3;
            _loc1_.height = 64 - _loc4_;
            _loc5_ = _window.findChildByName("colourGridWidget") as _SafeCls_1828;
            _loc5_.visible = true;
            _loc5_.width = 360;
            _loc5_.x = _loc1_.x;
            _loc5_.y = _loc1_.y + _loc1_.height + _loc4_;
            _loc5_.height = 91;
            _loc6_ = new ColourGridCatalogWidget(_loc5_);
            _SafeStr_4569.push(_loc6_);
         }
         for each(_loc3_ in _SafeStr_4569)
         {
            _loc3_.page = this;
            if(_loc3_ is ItemGridCatalogWidget)
            {
               _loc7_ = _loc3_ as ItemGridCatalogWidget;
            }
            _loc3_.events = _widgetEvents;
            if(!_loc3_.init())
            {
               _loc2_.push(_loc3_);
            }
         }
         removeWidgets(_loc2_);
         initializeLocalizations();
         _widgetEvents.dispatchEvent(new CatalogWidgetEvent("WIDGETS_INITIALIZED"));
      }
      
      private function initializeLocalizations() : void
      {
         var _loc1_:_SafeCls_2805 = new LocalizationCatalogWidget(_window,_catalog);
         _SafeStr_4569.push(_loc1_);
         _loc1_.page = this;
         _loc1_.events = _widgetEvents;
         _loc1_.init();
      }
      
      private function removeWidgets(param1:Array) : void
      {
         var _loc3_:* = null;
         var _loc2_:* = null;
         var _loc4_:int = 0;
         if(param1 == null || param1.length == 0)
         {
            return;
         }
         for each(_loc3_ in _SafeStr_4569)
         {
            if(_loc3_.window != null)
            {
               for each(_loc2_ in param1)
               {
                  if(_loc2_.window != null)
                  {
                     if(_loc2_.window.getChildIndex(_loc3_.window) >= 0)
                     {
                        if(param1.indexOf(_loc3_) < 0)
                        {
                           param1.push(_loc3_);
                        }
                        break;
                     }
                  }
               }
            }
         }
         for each(_loc2_ in param1)
         {
            if(_loc2_.window != null)
            {
               _window.removeChild(_loc2_.window);
               _loc2_.window.dispose();
            }
            _loc4_ = _SafeStr_4569.indexOf(_loc2_);
            if(_loc4_ >= 0)
            {
               _SafeStr_4569.splice(_loc4_,1);
            }
            _loc2_.dispose();
         }
      }
      
      public function dispatchWidgetEvent(param1:Event) : Boolean
      {
         if(_widgetEvents != null)
         {
            return _widgetEvents.dispatchEvent(param1);
         }
         return false;
      }
      
      public function replaceOffers(param1:Vector.<_SafeCls_1800>, param2:Boolean = false) : void
      {
         if(param2)
         {
            for each(var _loc3_ in _offers)
            {
               _loc3_.dispose();
            }
         }
         _offers = param1;
      }
      
      public function updateLimitedItemsLeft(param1:int, param2:int) : void
      {
         for each(var _loc3_ in _offers)
         {
            if(_loc3_.offerId == param1)
            {
               _loc3_.product.uniqueLimitedItemsLeft = param2;
               _widgetEvents.dispatchEvent(new ProductOfferUpdatedEvent(_loc3_));
               return;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1886 = "_-x18"
 * @identifier _SafeCls_2128 = "_-U2T"
 * @identifier _SafeCls_2160 = "_-M2t"
 * @identifier _SafeCls_2234 = "_-01Q"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_4569 = "_-X2q"
 * @identifier _SafeStr_5929 = "_-21m"
 * @identifier _SafeStr_7147 = "_-i1B"
 * @identifier _SafeStr_7494 = "_-N2s"
 * @identifier _SafeStr_8108 = "_-a1W"
 * @identifier _SafeStr_10298 = "_-V16"
 */
