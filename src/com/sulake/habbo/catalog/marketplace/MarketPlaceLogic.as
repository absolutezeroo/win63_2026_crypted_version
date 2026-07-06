package com.sulake.habbo.catalog.marketplace
{
   import _SafePkg_1746._SafeCls_3270;
   import _SafePkg_1899._SafeCls_2045;
   import _SafePkg_1899._SafeCls_2225;
   import _SafePkg_1899._SafeCls_2516;
   import _SafePkg_1899._SafeCls_2156;
   import _SafePkg_1899._SafeCls_1898;
   import _SafePkg_1899._SafeCls_1965;
   import _SafePkg_1899._SafeCls_2211;
   import _SafePkg_1932._SafeCls_3972;
   import _SafePkg_1932._SafeCls_2414;
   import _SafePkg_1932._SafeCls_3349;
   import _SafePkg_1932._SafeCls_3542;
   import _SafePkg_1932._SafeCls_3433;
   import _SafePkg_1932._SafeCls_2885;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class MarketPlaceLogic implements IMarketPlace
   {
      
      private static const TYPE_POSTER:String = "poster";
      
      public const PURCHASE_CONFIRM_TYPE_NORMAL:int = 1;
      
      public const PURCHASE_CONFIRM_TYPE_HIGHER:int = 2;
      
      public const _SafeStr_11043:int = 3;
      
      private var _catalog:HabboCatalog;
      
      private var _windowManager:_SafeCls_63;
      
      private var _roomEngine:IRoomEngine;
      
      private var _visualization:IMarketPlaceVisualization;
      
      private var _SafeStr_4602:MarketplaceConfirmationDialog;
      
      private var _latestOffers:_SafeCls_481;
      
      private var _latestOwnOffers:_SafeCls_481;
      
      private var _SafeStr_9485:int;
      
      private var _SafeStr_9403:int = -1;
      
      private var _SafeStr_9268:_SafeCls_2226;
      
      private var _SafeStr_8726:int;
      
      private var _SafeStr_9924:int;
      
      private var _SafeStr_8894:int;
      
      private var _SafeStr_8518:int = 1;
      
      private var _SafeStr_7569:int = 0;
      
      private var _minPrice:int = 0;
      
      private var _maxPrice:int = 0;
      
      private var _searchString:String = "";
      
      private var _SafeStr_9418:int = -1;
      
      private var _combineUniques:Boolean = true;
      
      private var _disposed:Boolean = false;
      
      public function MarketPlaceLogic(param1:HabboCatalog, param2:_SafeCls_63, param3:IRoomEngine)
      {
         super();
         _catalog = param1;
         _windowManager = param2;
         _roomEngine = param3;
         getConfiguration();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _catalog = null;
         _windowManager = null;
         if(_latestOffers != null)
         {
            disposeOffers(_latestOffers);
            _latestOffers = null;
         }
         if(_latestOwnOffers != null)
         {
            disposeOffers(_latestOwnOffers);
            _latestOwnOffers = null;
         }
         _disposed = true;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _catalog.localization;
      }
      
      public function registerVisualization(param1:IMarketPlaceVisualization = null) : void
      {
         if(param1 == null)
         {
            return;
         }
         _visualization = param1;
      }
      
      private function getConfiguration() : void
      {
         if(!_catalog || !_catalog.connection)
         {
            return;
         }
         _catalog.connection.send(new _SafeCls_3270());
      }
      
      private function showConfirmation(param1:int, param2:MarketPlaceOfferData) : void
      {
         if(!_SafeStr_4602)
         {
            _SafeStr_4602 = new MarketplaceConfirmationDialog(this,_catalog,_roomEngine);
         }
         _SafeStr_4602.showConfirmation(param1,param2);
      }
      
      public function requestOffersByName(param1:String, param2:Boolean = true) : void
      {
         requestOffers(-1,-1,param1,-1,param2);
      }
      
      public function requestOffersByPrice(param1:int, param2:Boolean = true) : void
      {
         requestOffers(param1,-1,"",-1,param2);
      }
      
      public function requestOffers(param1:int, param2:int, param3:String, param4:int, param5:Boolean = true) : void
      {
         _minPrice = param1;
         _maxPrice = param2;
         _searchString = param3;
         _SafeStr_9418 = param4;
         _combineUniques = param5;
         if(_catalog)
         {
            _catalog.getPublicMarketPlaceOffers(param1,param2,param3,param4,param5);
         }
      }
      
      public function refreshOffers() : void
      {
         requestOffers(_minPrice,_maxPrice,_searchString,_SafeStr_9418,_combineUniques);
      }
      
      public function requestOwnItems(param1:int = 1) : void
      {
         _SafeStr_8518 = param1;
         if(_catalog)
         {
            _catalog.getOwnMarketPlaceOffers(param1);
         }
      }
      
      public function requestItemStats(param1:IMarketPlaceOfferData) : void
      {
         if(_catalog == null || param1 == null)
         {
            return;
         }
         _SafeStr_9924 = param1.furniId;
         _SafeStr_8726 = resolveStatsRequestCategory(param1);
         var _loc2_:String = null;
         if(isPosterItem(param1))
         {
            _loc2_ = param1.extraData;
         }
         _catalog.getMarketplaceItemStats(_SafeStr_8726,param1.furniId,_loc2_);
      }
      
      public function buyOffer(param1:int) : void
      {
         if(!_latestOffers || !_catalog || !_catalog.getPurse())
         {
            return;
         }
         var _loc2_:MarketPlaceOfferData = _latestOffers.getValue(param1) as MarketPlaceOfferData;
         if(!_loc2_)
         {
            return;
         }
         if(_catalog.getPurse().credits < _loc2_.price)
         {
            _catalog.showNotEnoughCreditsAlert();
            return;
         }
         showConfirmation(1,_loc2_);
      }
      
      public function redeemExpiredOffer(param1:int) : void
      {
         if(_catalog)
         {
            _catalog.redeemExpiredMarketPlaceOffer(param1);
         }
      }
      
      public function recallAllOffers() : void
      {
         if(_catalog)
         {
            _catalog.cancelAllMarketPlaceOffers();
         }
      }
      
      public function clearOwnHistory(param1:int) : void
      {
         if(!_catalog || !_SafeCls_1798.isClearable(param1))
         {
            return;
         }
         _SafeStr_7569 = param1;
         _catalog.clearOwnMarketPlaceHistory(param1);
      }
      
      private function disposeOffers(param1:_SafeCls_481) : void
      {
         if(param1 != null)
         {
            for each(var _loc2_ in param1)
            {
               if(_loc2_ != null)
               {
                  _loc2_.dispose();
               }
            }
            param1.dispose();
         }
      }
      
      public function onOffers(param1:IMessageEvent) : void
      {
         var _loc3_:MarketPlaceOfferData = null;
         var _loc4_:_SafeCls_1898 = param1 as _SafeCls_1898;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2885 = _loc4_.getParser() as _SafeCls_2885;
         if(_loc2_ == null)
         {
            return;
         }
         disposeOffers(_latestOffers);
         _latestOffers = new _SafeCls_481();
         for each(var _loc5_ in _loc2_.offers)
         {
            _loc3_ = new MarketPlaceOfferData(_loc5_.offerId,_loc5_.furniId,_loc5_.furniType,_loc5_.extraData,_loc5_.stuffData,_loc5_.price,_loc5_.status,_loc5_.averagePrice,_loc5_.offerCount,_loc5_.isUsable,_loc5_.isUsed);
            _loc3_.timeLeftMinutes = _loc5_.timeLeftMinutes;
            _latestOffers.add(_loc5_.offerId,_loc3_);
         }
         _SafeStr_8894 = _loc2_.totalItemsFound;
         if(_visualization != null)
         {
            _visualization.listUpdatedNotify();
         }
      }
      
      public function onOwnOffers(param1:IMessageEvent) : void
      {
         var _loc3_:MarketPlaceOfferData = null;
         var _loc4_:_SafeCls_2156 = param1 as _SafeCls_2156;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_3542 = _loc4_.getParser() as _SafeCls_3542;
         if(_loc2_ == null)
         {
            return;
         }
         disposeOffers(_latestOwnOffers);
         _latestOwnOffers = new _SafeCls_481();
         _SafeStr_9485 = _loc2_.creditsWaiting;
         for each(var _loc5_ in _loc2_.offers)
         {
            _loc3_ = new MarketPlaceOfferData(_loc5_.offerId,_loc5_.furniId,_loc5_.furniType,_loc5_.extraData,_loc5_.stuffData,_loc5_.price,_loc5_.status,_loc5_.averagePrice);
            _loc3_.timeLeftMinutes = _loc5_.timeLeftMinutes;
            _loc3_.statusTime = _loc5_.statusTime;
            _latestOwnOffers.add(_loc5_.offerId,_loc3_);
         }
         if(_visualization != null)
         {
            _visualization.listUpdatedNotify();
         }
      }
      
      public function onBuyResult(param1:IMessageEvent) : void
      {
         var parser:_SafeCls_3972;
         var item:MarketPlaceOfferData;
         var updateItem:MarketPlaceOfferData;
         var event:IMessageEvent = param1;
         var buyEvent:_SafeCls_2211 = event as _SafeCls_2211;
         if(event == null)
         {
            return;
         }
         parser = buyEvent.getParser() as _SafeCls_3972;
         if(parser == null)
         {
            return;
         }
         if(parser.result == 1)
         {
            refreshOffers();
         }
         else if(parser.result == 2)
         {
            item = _latestOffers.remove(parser.requestedOfferId);
            if(item != null)
            {
               item.dispose();
            }
            if(_visualization != null)
            {
               _visualization.listUpdatedNotify();
            }
            if(_windowManager != null)
            {
               _windowManager.alert("${catalog.marketplace.not_available_title}","${catalog.marketplace.not_available_header}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
            }
         }
         else if(parser.result == 3)
         {
            updateItem = _latestOffers.getValue(parser.requestedOfferId) as MarketPlaceOfferData;
            if(updateItem)
            {
               updateItem.offerId = parser.offerId;
               updateItem.price = parser.newPrice;
               updateItem.offerCount--;
               _latestOffers.add(parser.offerId,updateItem);
            }
            _latestOffers.remove(parser.requestedOfferId);
            showConfirmation(2,updateItem);
            if(_visualization != null)
            {
               _visualization.listUpdatedNotify();
            }
         }
         else if(parser.result == 4)
         {
            if(_windowManager != null)
            {
               _windowManager.alert("${catalog.alert.notenough.title}","${catalog.alert.notenough.credits.description}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
               {
                  param1.dispose();
               });
            }
         }
      }
      
      public function onCancelResult(param1:IMessageEvent) : void
      {
         var parser:_SafeCls_2414;
         var item:MarketPlaceOfferData;
         var event:IMessageEvent = param1;
         var cancelEvent:_SafeCls_2045 = event as _SafeCls_2045;
         if(cancelEvent == null)
         {
            return;
         }
         parser = cancelEvent.getParser() as _SafeCls_2414;
         if(parser == null)
         {
            return;
         }
         if(parser.success)
         {
            item = _latestOwnOffers.remove(parser.offerId);
            if(item != null)
            {
               item.dispose();
            }
            if(_visualization != null)
            {
               _visualization.removeOfferIds([parser.offerId]);
            }
         }
         else if(_windowManager != null)
         {
            _windowManager.alert("${catalog.marketplace.operation_failed.topic}","${catalog.marketplace.cancel_failed}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
            {
               param1.dispose();
            });
         }
      }
      
      public function onCancelAllResult(param1:IMessageEvent) : void
      {
         var parser:_SafeCls_3349;
         var removedOfferIds:Array;
         var offerId:int;
         var item:MarketPlaceOfferData;
         var event:IMessageEvent = param1;
         var cancelEvent:_SafeCls_1965 = event as _SafeCls_1965;
         if(cancelEvent == null)
         {
            return;
         }
         parser = cancelEvent.getParser() as _SafeCls_3349;
         if(parser == null)
         {
            return;
         }
         if(parser.success)
         {
            removedOfferIds = [];
            if(_latestOwnOffers != null)
            {
               for each(offerId in parser.offerIds)
               {
                  item = _latestOwnOffers.remove(offerId);
                  if(item != null)
                  {
                     removedOfferIds.push(offerId);
                     item.dispose();
                  }
               }
            }
            if(_visualization != null)
            {
               _visualization.removeOfferIds(removedOfferIds);
            }
         }
         else if(_windowManager != null)
         {
            _windowManager.alert("${catalog.marketplace.operation_failed.topic}","${shop.marketplace.recall.failed}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
            {
               param1.dispose();
            });
         }
      }
      
      public function onClearOwnHistoryResult(param1:IMessageEvent) : void
      {
         var parser:_SafeCls_3433;
         var pendingCategory:int;
         var removedOfferIds:Array;
         var offerId:int;
         var item:MarketPlaceOfferData;
         var event:IMessageEvent = param1;
         var clearEvent:_SafeCls_2225 = event as _SafeCls_2225;
         if(clearEvent == null)
         {
            return;
         }
         parser = clearEvent.getParser() as _SafeCls_3433;
         if(parser == null)
         {
            return;
         }
         pendingCategory = _SafeStr_7569;
         _SafeStr_7569 = 0;
         if(parser.success)
         {
            if(pendingCategory != _SafeStr_8518 || _latestOwnOffers == null)
            {
               return;
            }
            removedOfferIds = _latestOwnOffers.getKeys();
            if(removedOfferIds == null)
            {
               removedOfferIds = [];
            }
            for each(offerId in removedOfferIds)
            {
               item = _latestOwnOffers.remove(offerId);
               if(item != null)
               {
                  item.dispose();
               }
            }
            if(_visualization != null)
            {
               _visualization.removeOfferIds(removedOfferIds);
            }
         }
         else if(_windowManager != null)
         {
            _windowManager.alert("${catalog.marketplace.operation_failed.topic}","${shop.marketplace.mark.as.seen.failed}",0,function(param1:_SafeCls_1785, param2:_SafeCls_1884):void
            {
               param1.dispose();
            });
         }
      }
      
      public function latestOffers() : _SafeCls_481
      {
         return _latestOffers;
      }
      
      public function latestOwnOffers() : _SafeCls_481
      {
         return _latestOwnOffers;
      }
      
      public function totalItemsFound() : int
      {
         return _SafeStr_8894;
      }
      
      public function set itemStats(param1:_SafeCls_2226) : void
      {
         if(param1.furniCategoryId != _SafeStr_8726 || param1.furniTypeId != _SafeStr_9924)
         {
            return;
         }
         _SafeStr_9268 = param1;
         if(_visualization != null)
         {
            _visualization.updateStats();
         }
      }
      
      public function get itemStats() : _SafeCls_2226
      {
         return _SafeStr_9268;
      }
      
      public function get creditsWaiting() : int
      {
         return _SafeStr_9485;
      }
      
      public function get ownOffersCategory() : int
      {
         return _SafeStr_8518;
      }
      
      public function get averagePricePeriod() : int
      {
         return _SafeStr_9403;
      }
      
      public function set averagePricePeriod(param1:int) : void
      {
         _SafeStr_9403 = param1;
      }
      
      private function resolveStatsRequestCategory(param1:IMarketPlaceOfferData) : int
      {
         if(param1 != null && param1.isUniqueLimitedItem)
         {
            return 3;
         }
         return param1 != null && param1.furniType == 2 ? 2 : 1;
      }
      
      private function isPosterItem(param1:IMarketPlaceOfferData) : Boolean
      {
         var _loc2_:_SafeCls_2302 = null;
         var _loc3_:String = null;
         var _loc4_:Boolean = false;
         if(param1.furniType == 2 && param1.extraData != null)
         {
            _loc2_ = _catalog.getFurnitureData(param1.furniId,"i");
            if(_loc2_)
            {
               _loc3_ = _loc2_.className;
               if(_loc3_ != null && _loc3_ == "poster")
               {
                  _loc4_ = true;
               }
            }
         }
         return _loc4_;
      }
      
      public function getNameLocalizationKey(param1:IMarketPlaceOfferData) : String
      {
         var _loc2_:String = "";
         if(param1 != null)
         {
            if(isPosterItem(param1))
            {
               _loc2_ = "poster_" + param1.extraData + "_name";
            }
            else if(param1.furniType == 1)
            {
               _loc2_ = "roomItem.name." + param1.furniId;
            }
            else if(param1.furniType == 2)
            {
               _loc2_ = "wallItem.name." + param1.furniId;
            }
         }
         return _loc2_;
      }
      
      public function getDescriptionLocalizationKey(param1:IMarketPlaceOfferData) : String
      {
         var _loc2_:String = "";
         if(param1 != null)
         {
            if(isPosterItem(param1))
            {
               _loc2_ = "poster_" + param1.extraData + "_desc";
            }
            else if(param1.furniType == 1)
            {
               _loc2_ = "roomItem.desc." + param1.furniId;
            }
            else if(param1.furniType == 2)
            {
               _loc2_ = "wallItem.desc." + param1.furniId;
            }
         }
         return _loc2_;
      }
      
      public function isAccountSafetyLocked() : Boolean
      {
         if(_catalog)
         {
            return _catalog.sessionDataManager.isAccountSafetyLocked();
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1798 = "_-a1I"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1898 = "_-g15"
 * @identifier _SafeCls_1965 = "_-r1M"
 * @identifier _SafeCls_2045 = "_-AE"
 * @identifier _SafeCls_2156 = "_-ZM"
 * @identifier _SafeCls_2211 = "_-vD"
 * @identifier _SafeCls_2225 = "_-C1g"
 * @identifier _SafeCls_2226 = "_-yK"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2414 = "_-N1H"
 * @identifier _SafeCls_2516 = "_-I22"
 * @identifier _SafeCls_2885 = "_-t1"
 * @identifier _SafeCls_3270 = "_-I1T"
 * @identifier _SafeCls_3349 = "_-N2H"
 * @identifier _SafeCls_3433 = "_-n3"
 * @identifier _SafeCls_3542 = "_-R1"
 * @identifier _SafeCls_3972 = "_-61Z"
 * @identifier _SafePkg_1746 = "_-DX"
 * @identifier _SafePkg_1899 = "_-HU"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_4602 = "_-R1R"
 * @identifier _SafeStr_7569 = "_-x1f"
 * @identifier _SafeStr_8518 = "_-G1u"
 * @identifier _SafeStr_8726 = "_-O1N"
 * @identifier _SafeStr_8894 = "_-RR"
 * @identifier _SafeStr_9268 = "_-la"
 * @identifier _SafeStr_9403 = "_-Nj"
 * @identifier _SafeStr_9418 = "_-n1Z"
 * @identifier _SafeStr_9485 = "_-k5"
 * @identifier _SafeStr_9924 = "_-R1v"
 * @identifier _SafeStr_11043 = "_-r1N"
 */
