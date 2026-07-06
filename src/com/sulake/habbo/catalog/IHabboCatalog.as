package com.sulake.habbo.catalog
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.connection.IConnection;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.catalog.collectibles._SafeCls_2202;
   import com.sulake.habbo.catalog.earnings._SafeCls_1750;
   import com.sulake.habbo.catalog.marketplace.IMarketPlace;
   import com.sulake.habbo.catalog.navigation._SafeCls_1783;
   import com.sulake.habbo.catalog.offers.IOfferCenter;
   import com.sulake.habbo.catalog.offers.IOfferExtension;
   import com.sulake.habbo.catalog.purse._SafeCls_2006;
   import com.sulake.habbo.catalog.recycler.IRecycler;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.navigator._SafeCls_93;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.events.IEventDispatcher;
   
   public interface IHabboCatalog extends IUnknown
   {
      
      function redeemVoucher(param1:String) : void;
      
      function loadCatalogPage(param1:int, param2:int, param3:String) : void;
      
      function getRecyclerStatus() : void;
      
      function getRecyclerPrizes() : void;
      
      function sendRecycleItems(param1:Array) : void;
      
      function get assets() : _SafeCls_76;
      
      function get windowManager() : _SafeCls_63;
      
      function get events() : IEventDispatcher;
      
      function get localization() : _SafeCls_85;
      
      function get connection() : IConnection;
      
      function get navigator() : _SafeCls_93;
      
      function get videoOffers() : IVideoOfferManager;
      
      function toggleCatalog(param1:String, param2:Boolean = false, param3:Boolean = true) : void;
      
      function openCatalog() : void;
      
      function openCatalogPage(param1:String, param2:String = null) : void;
      
      function openRoomAdCatalogPageInExtendedMode(param1:String, param2:String, param3:String, param4:String, param5:Date, param6:int) : void;
      
      function openCatalogPageById(param1:int, param2:int, param3:String) : void;
      
      function openCatalogPageByOfferId(param1:int, param2:String) : void;
      
      function openInventoryCategory(param1:String) : void;
      
      function openCreditsHabblet() : void;
      
      function setupInventoryForRecycler(param1:Boolean) : void;
      
      function requestInventoryFurniToRecycler() : int;
      
      function returnInventoryFurniFromRecycler(param1:int) : Boolean;
      
      function get privateRoomSessionActive() : Boolean;
      
      function get tradingActive() : Boolean;
      
      function getProductData(param1:String) : _SafeCls_1908;
      
      function getFurnitureData(param1:int, param2:String) : _SafeCls_2302;
      
      function getPixelEffectIcon(param1:int) : BitmapData;
      
      function getSubscriptionProductIcon(param1:int) : BitmapData;
      
      function getPurse() : _SafeCls_2006;
      
      function getEarnings() : _SafeCls_1750;
      
      function getRecycler() : IRecycler;
      
      function getMarketPlace() : IMarketPlace;
      
      function getPublicMarketPlaceOffers(param1:int, param2:int, param3:String, param4:int, param5:Boolean = true) : void;
      
      function getOwnMarketPlaceOffers(param1:int = 1) : void;
      
      function buyMarketPlaceOffer(param1:int) : void;
      
      function redeemSoldMarketPlaceOffers() : void;
      
      function redeemExpiredMarketPlaceOffer(param1:int) : void;
      
      function getMarketplaceItemStats(param1:int, param2:int, param3:String = null) : void;
      
      function showNotEnoughCreditsAlert() : void;
      
      function showNotEnoughActivityPointsAlert(param1:int) : void;
      
      function getHabboClubOffers(param1:int) : void;
      
      function openClubCenter() : void;
      
      function openVault() : void;
      
      function verifyClubLevel(param1:int = 1) : Boolean;
      
      function set giftReceiver(param1:String) : void;
      
      function buySnowWarTokensOffer(param1:String) : void;
      
      function get imageGalleryHost() : String;
      
      function showVipBenefits() : void;
      
      function displayProductIcon(param1:String, param2:int, param3:_SafeCls_2133) : void;
      
      function openRentConfirmationWindow(param1:_SafeCls_2302, param2:Boolean, param3:int = -1, param4:int = -1, param5:Boolean = false) : void;
      
      function get buildersClubEnabled() : Boolean;
      
      function toggleBuilderCatalog() : void;
      
      function get catalogType() : String;
      
      function getCatalogNavigator(param1:String) : _SafeCls_1783;
      
      function getOfferCenter(param1:IOfferExtension) : IOfferCenter;
      
      function itemAddedToInventory(param1:int, param2:int, param3:int) : void;
      
      function get collectorHub() : _SafeCls_2202;
      
      function getActivityPointName(param1:int) : String;
      
      function canPlaceWithBC() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_93 = "_-Jv"
 * @identifier _SafeCls_1750 = "_-R1k"
 * @identifier _SafeCls_1783 = "_-V3"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_2006 = "_-G6"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2202 = "_-51J"
 * @identifier _SafeCls_2302 = "_-Mf"
 */
