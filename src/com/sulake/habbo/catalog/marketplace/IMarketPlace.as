package com.sulake.habbo.catalog.marketplace
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window._SafeCls_63;
   
   public interface IMarketPlace
   {
      
      function get windowManager() : _SafeCls_63;
      
      function get localization() : _SafeCls_85;
      
      function registerVisualization(param1:IMarketPlaceVisualization = null) : void;
      
      function onOffers(param1:IMessageEvent) : void;
      
      function onOwnOffers(param1:IMessageEvent) : void;
      
      function onBuyResult(param1:IMessageEvent) : void;
      
      function onCancelResult(param1:IMessageEvent) : void;
      
      function onCancelAllResult(param1:IMessageEvent) : void;
      
      function onClearOwnHistoryResult(param1:IMessageEvent) : void;
      
      function requestOffersByName(param1:String, param2:Boolean = true) : void;
      
      function requestOffersByPrice(param1:int, param2:Boolean = true) : void;
      
      function requestOffers(param1:int, param2:int, param3:String, param4:int, param5:Boolean = true) : void;
      
      function refreshOffers() : void;
      
      function requestOwnItems(param1:int = 1) : void;
      
      function requestItemStats(param1:IMarketPlaceOfferData) : void;
      
      function buyOffer(param1:int) : void;
      
      function redeemExpiredOffer(param1:int) : void;
      
      function recallAllOffers() : void;
      
      function clearOwnHistory(param1:int) : void;
      
      function get ownOffersCategory() : int;
      
      function latestOffers() : _SafeCls_481;
      
      function latestOwnOffers() : _SafeCls_481;
      
      function totalItemsFound() : int;
      
      function set itemStats(param1:_SafeCls_2226) : void;
      
      function get itemStats() : _SafeCls_2226;
      
      function get creditsWaiting() : int;
      
      function get averagePricePeriod() : int;
      
      function set averagePricePeriod(param1:int) : void;
      
      function getNameLocalizationKey(param1:IMarketPlaceOfferData) : String;
      
      function getDescriptionLocalizationKey(param1:IMarketPlaceOfferData) : String;
      
      function isAccountSafetyLocked() : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2226 = "_-yK"
 */
