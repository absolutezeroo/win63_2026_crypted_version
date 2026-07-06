package com.sulake.habbo.inventory.marketplace
{
   import _SafePkg_1746._SafeCls_3256;
   import _SafePkg_1746._SafeCls_3270;
   import _SafePkg_1746._SafeCls_2606;
   import _SafePkg_1746._SafeCls_2146;
   import _SafePkg_1746._SafeCls_3907;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.utils._SafeCls_2279;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.catalog.marketplace._SafeCls_2226;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.items._SafeCls_2039;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class MarketplaceModel implements IInventoryModel
   {
      
      private static const DEFAULT_BULK_OFFER_LIMIT:int = 500;
      
      private var _SafeStr_4593:HabboInventory;
      
      private var _assets:_SafeCls_76;
      
      private var _windowManager:_SafeCls_63;
      
      private var _roomEngine:IRoomEngine;
      
      private var _communication:_SafeCls_73;
      
      private var _disposed:Boolean = false;
      
      private var _offerGroup:GroupItem;
      
      private var _offerItems:Vector.<FurnitureItem>;
      
      private var _SafeStr_7700:Boolean;
      
      private var _SafeStr_9745:int;
      
      private var _SafeStr_8729:int;
      
      private var _SafeStr_8383:int;
      
      private var _offerMinPrice:int;
      
      private var _offerMaxPrice:int;
      
      private var _expirationHours:int;
      
      private var _SafeStr_9403:int;
      
      private var _SafeStr_8906:int;
      
      private var _revenueLimit:int;
      
      private var _halfTaxLimit:int;
      
      private var _SafeStr_8726:int;
      
      private var _SafeStr_9924:int;
      
      private var _SafeStr_4550:MarketplaceView;
      
      private var _SafeStr_6539:Boolean = false;
      
      public function MarketplaceModel(param1:HabboInventory, param2:_SafeCls_63, param3:_SafeCls_73, param4:_SafeCls_76, param5:IRoomEngine, param6:_SafeCls_85)
      {
         super();
         _SafeStr_4593 = param1;
         _communication = param3;
         _windowManager = param2;
         _assets = param4;
         _roomEngine = param5;
         _SafeStr_4550 = new MarketplaceView(this,_windowManager,_assets,param5,param6,param1);
      }
      
      public function get id() : String
      {
         return "marketplace";
      }
      
      public function set isEnabled(param1:Boolean) : void
      {
         _SafeStr_7700 = param1;
      }
      
      public function set commission(param1:int) : void
      {
         _SafeStr_9745 = param1;
      }
      
      public function set tokenBatchPrice(param1:int) : void
      {
         _SafeStr_8729 = param1;
      }
      
      public function set tokenBatchSize(param1:int) : void
      {
         _SafeStr_8383 = param1;
      }
      
      public function set offerMinPrice(param1:int) : void
      {
         _offerMinPrice = param1;
      }
      
      public function set offerMaxPrice(param1:int) : void
      {
         _offerMaxPrice = param1;
      }
      
      public function set expirationHours(param1:int) : void
      {
         _expirationHours = param1;
      }
      
      public function set averagePricePeriod(param1:int) : void
      {
         _SafeStr_9403 = param1;
      }
      
      public function set sellingFeePercentage(param1:int) : void
      {
         _SafeStr_8906 = param1;
      }
      
      public function set revenueLimit(param1:int) : void
      {
         _revenueLimit = param1;
      }
      
      public function set halfTaxLimit(param1:int) : void
      {
         _halfTaxLimit = param1;
      }
      
      public function get isEnabled() : Boolean
      {
         return _SafeStr_7700;
      }
      
      public function get commission() : int
      {
         return _SafeStr_9745;
      }
      
      public function get tokenBatchPrice() : int
      {
         return _SafeStr_8729;
      }
      
      public function get tokenBatchSize() : int
      {
         return _SafeStr_8383;
      }
      
      public function get offerMinPrice() : int
      {
         return _offerMinPrice;
      }
      
      public function get offerMaxPrice() : int
      {
         return _offerMaxPrice;
      }
      
      public function get expirationHours() : int
      {
         return _expirationHours;
      }
      
      public function get sellingFeePercentage() : int
      {
         return _SafeStr_8906;
      }
      
      public function get revenueLimit() : int
      {
         return _revenueLimit;
      }
      
      public function get halfTaxLimit() : int
      {
         return _halfTaxLimit;
      }
      
      public function get bulkOfferLimit() : int
      {
         var _loc1_:int = 0;
         if(_SafeStr_4593 != null)
         {
            _loc1_ = int(_SafeStr_4593.getProperty("marketplace.bulkOfferLimit"));
         }
         return _loc1_ > 0 ? _loc1_ : 500;
      }
      
      public function get controller() : HabboInventory
      {
         return _SafeStr_4593;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         releaseItems();
         _SafeStr_4593 = null;
         _communication = null;
         _windowManager = null;
         _assets = null;
         _roomEngine = null;
      }
      
      public function releaseItems() : void
      {
         var _loc2_:_SafeCls_2279 = null;
         if(_SafeStr_4593 != null && _SafeStr_4593.furniModel != null && _offerItems != null && _offerGroup != null)
         {
            _loc2_ = new _SafeCls_2279();
            for each(var _loc1_ in _offerItems)
            {
               _loc2_.add(_loc1_.id);
            }
            _SafeStr_4593.furniModel.removeLocksFor(_offerGroup,_loc2_);
         }
         _offerItems = null;
         _offerGroup = null;
      }
      
      public function startOfferMaking(param1:GroupItem) : void
      {
         if(_offerGroup != null || param1 == null)
         {
            return;
         }
         if(_SafeStr_4593 == null)
         {
            return;
         }
         var _loc2_:FurniModel = _SafeStr_4593.furniModel;
         if(_loc2_ == null)
         {
            return;
         }
         _offerGroup = param1;
         send(new _SafeCls_3907());
      }
      
      public function buyMarketplaceTokens() : void
      {
         send(new _SafeCls_3256());
         _SafeStr_6539 = true;
      }
      
      public function makeOffer(param1:int, param2:int) : void
      {
         var _loc4_:int = 0;
         if(_offerItems == null || _offerItems.length == 0)
         {
            return;
         }
         var _loc6_:int = Math.max(1,Math.min(param2,_offerItems.length));
         var _loc3_:Vector.<int> = new Vector.<int>();
         _loc4_ = 0;
         while(_loc4_ < _loc6_)
         {
            _loc3_.push(_offerItems[_loc4_].ref);
            _loc4_++;
         }
         var _loc5_:int = _offerItems[0].isWallItem ? 2 : 1;
         send(new _SafeCls_2606(param1,_loc5_,_loc3_));
         releaseItems();
      }
      
      public function getItemStats() : void
      {
         var _loc1_:FurnitureItem = getOfferItem() as FurnitureItem;
         if(_loc1_ == null)
         {
            return;
         }
         var _loc3_:int = resolveStatsRequestCategory(_loc1_);
         var _loc2_:String = null;
         if(_loc1_.category == 6)
         {
            if(_loc1_.stuffData != null)
            {
               _loc2_ = _loc1_.stuffData.getLegacyString();
            }
            else if(!isNaN(_loc1_.extra))
            {
               _loc2_ = String(int(_loc1_.extra));
            }
         }
         _SafeStr_8726 = _loc3_;
         _SafeStr_9924 = _loc1_.type;
         send(new _SafeCls_2146(_loc3_,_loc1_.type,_loc2_));
      }
      
      public function proceedOfferMaking(param1:int, param2:int) : void
      {
         _SafeStr_6539 = false;
         switch(param1 - 1)
         {
            case 0:
               if(_offerGroup == null)
               {
                  releaseItems();
                  return;
               }
               _offerItems = _SafeStr_4593.furniModel.lockAllSellable(_offerGroup);
               if(_offerItems == null || _offerItems.length == 0)
               {
                  releaseItems();
                  return;
               }
               _SafeStr_4550.showMakeOffer(_offerItems[0],Math.min(_offerItems.length,bulkOfferLimit));
               break;
            case 1:
               _SafeStr_4550.showAlert("${inventory.marketplace.no_trading_privilege.title}","${inventory.marketplace.no_trading_privilege.info}");
               break;
            case 2:
               _SafeStr_4550.showAlert("${inventory.marketplace.no_trading_pass.title}","${inventory.marketplace.no_trading_pass.info}");
               break;
            case 3:
               _SafeStr_4550.showBuyTokens(_SafeStr_8729,_SafeStr_8383);
               break;
            case 4:
               releaseItems();
               break;
            case 5:
               _SafeStr_4550.showAlert("${inventory.marketplace.trading_lock.title}","${inventory.marketplace.trading_lock.info}");
         }
      }
      
      public function endOfferMaking(param1:int) : void
      {
         if(!_SafeStr_4550)
         {
            return;
         }
         _SafeStr_4550.showResult(param1);
      }
      
      public function setItemStats(param1:_SafeCls_2226) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param1.furniCategoryId != _SafeStr_8726 || param1.furniTypeId != _SafeStr_9924)
         {
            return;
         }
         if(!_SafeStr_4550)
         {
            return;
         }
         _SafeStr_4550.updateItemStats(param1,_SafeStr_9403);
      }
      
      private function resolveStatsRequestCategory(param1:FurnitureItem) : int
      {
         if(param1 != null && param1.stuffData != null && param1.stuffData.uniqueSerialNumber > 0)
         {
            return 3;
         }
         return param1 != null && param1.isWallItem ? 2 : 1;
      }
      
      public function onNotEnoughCredits() : void
      {
         if(_SafeStr_6539)
         {
            _SafeStr_6539 = false;
            releaseItems();
         }
      }
      
      public function requestInitialization() : void
      {
         send(new _SafeCls_3270());
      }
      
      public function getOfferItem() : _SafeCls_2039
      {
         if(_offerItems != null && _offerItems.length > 0)
         {
            return _offerItems[0];
         }
         if(_offerGroup != null)
         {
            return _offerGroup.getOneForSelling();
         }
         return null;
      }
      
      public function getOfferItemRefs() : Array
      {
         var _loc2_:Array = [];
         if(_offerItems == null)
         {
            return _loc2_;
         }
         for each(var _loc1_ in _offerItems)
         {
            _loc2_.push(_loc1_.ref);
         }
         return _loc2_;
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return null;
      }
      
      public function categorySwitch(param1:String) : void
      {
      }
      
      public function subCategorySwitch(param1:String) : void
      {
      }
      
      public function closingInventoryView() : void
      {
      }
      
      public function updateView() : void
      {
      }
      
      private function send(param1:IMessageComposer) : void
      {
         if(_communication != null && _communication.connection != null)
         {
            _communication.connection.send(param1);
         }
      }
      
      public function selectItemById(param1:String) : void
      {
         _SafeCls_51.log("NOT SUPPORTED: MARKETPLACE SELECT BY ID");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeCls_2146 = "_-fv"
 * @identifier _SafeCls_2226 = "_-yK"
 * @identifier _SafeCls_2279 = "_-a2J"
 * @identifier _SafeCls_2606 = "_-K"
 * @identifier _SafeCls_3256 = "_-41R"
 * @identifier _SafeCls_3270 = "_-I1T"
 * @identifier _SafeCls_3907 = "_-p1M"
 * @identifier _SafePkg_1746 = "_-DX"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_6539 = "_-JG"
 * @identifier _SafeStr_7700 = "_-p1B"
 * @identifier _SafeStr_8383 = "_-01O"
 * @identifier _SafeStr_8726 = "_-O1N"
 * @identifier _SafeStr_8729 = "_-N1L"
 * @identifier _SafeStr_8906 = "_-pO"
 * @identifier _SafeStr_9403 = "_-Nj"
 * @identifier _SafeStr_9745 = "_-O1Z"
 * @identifier _SafeStr_9924 = "_-R1v"
 */
