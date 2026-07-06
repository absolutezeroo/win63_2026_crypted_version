package com.sulake.habbo.inventory.collectibles
{
   import _SafePkg_2742._SafeCls_3488;
   import _SafePkg_2726._SafeCls_3102;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory.trading.TradingModel;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.Event;
   
   public class CollectiblesModel implements IInventoryModel
   {
      
      private var _SafeStr_4593:HabboInventory;
      
      private var _SafeStr_4550:CollectiblesView;
      
      private var _assets:_SafeCls_76;
      
      private var _communication:_SafeCls_73;
      
      private var _roomEngine:IRoomEngine;
      
      private var _catalog:IHabboCatalog;
      
      private var _disposed:Boolean = false;
      
      private var _isLoaded:Boolean;
      
      private var _items:_SafeCls_481;
      
      private var _requestedInventoryThisTrade:Boolean = false;
      
      private var _selected:CollectibleGroupedItem = null;
      
      public function CollectiblesModel(param1:HabboInventory, param2:_SafeCls_63, param3:_SafeCls_73, param4:_SafeCls_76, param5:IRoomEngine, param6:IHabboCatalog, param7:_SafeCls_581)
      {
         super();
         _SafeStr_4593 = param1;
         _assets = param4;
         _communication = param3;
         _roomEngine = param5;
         _catalog = param6;
         _items = new _SafeCls_481();
         _SafeStr_4550 = new CollectiblesView(this,param2,param4);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4550)
            {
               _SafeStr_4550.dispose();
               _SafeStr_4550 = null;
            }
            if(_items)
            {
               _items.dispose();
               _items = null;
            }
            _SafeStr_4593 = null;
            _catalog = null;
            _assets = null;
            _communication = null;
            _disposed = true;
         }
      }
      
      public function get controller() : HabboInventory
      {
         return _SafeStr_4593;
      }
      
      public function isListInitialized() : Boolean
      {
         return _isLoaded;
      }
      
      public function setListInitialized() : void
      {
         _isLoaded = true;
         _SafeStr_4550.updateState();
      }
      
      public function onTradeComplete() : void
      {
         _isLoaded = false;
         controller.setInventoryCategoryInit("collectibles",false);
         _SafeStr_4550.updateState();
      }
      
      public function get items() : _SafeCls_481
      {
         return _items;
      }
      
      public function initCollectibles(param1:_SafeCls_481) : void
      {
         var _loc6_:int = 0;
         var _loc2_:_SafeCls_3102 = null;
         var _loc3_:Array = param1.getKeys();
         var _loc7_:Array = _items.getKeys();
         var _loc4_:Vector.<_SafeCls_3102> = new Vector.<_SafeCls_3102>();
         var _loc5_:Vector.<_SafeCls_3102> = new Vector.<_SafeCls_3102>();
         for each(_loc6_ in _loc7_)
         {
            if(_loc3_.indexOf(_loc6_) == -1)
            {
               _loc2_ = _items.remove(_loc6_);
               if(_loc2_ != null)
               {
                  _loc4_.push(_loc2_);
               }
            }
         }
         for each(_loc6_ in _loc3_)
         {
            if(_loc7_.indexOf(_loc6_) == -1)
            {
               _loc2_ = param1.getValue(_loc6_);
               _items.add(_loc6_,_loc2_);
               _loc5_.push(_loc2_);
            }
         }
         _SafeStr_4550.initCollectibles(_loc5_,_loc4_);
         if(!controller.checkCategoryInitilization("collectibles"))
         {
            controller.setInventoryCategoryInit("collectibles");
            setListInitialized();
         }
      }
      
      public function requestAddTrading(param1:CollectibleGroupedItem, param2:int) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(param2 < 1 || param2 > param1.unlockedAssetCount)
         {
            return;
         }
         var _loc3_:Vector.<Number> = param1.pop(param2);
         if(_loc3_.length < 1)
         {
            return;
         }
         controller.tradingModel.requestAddNftsToTrading(_loc3_);
      }
      
      public function updateItemLocks() : void
      {
         var _loc5_:CollectibleGroupedItem = null;
         _SafeStr_4550.unlockAll();
         var _loc3_:TradingModel = controller.tradingModel;
         if(_loc3_ == null || !_loc3_.running)
         {
            return;
         }
         var _loc4_:_SafeCls_481 = _loc3_.ownUserNftItems;
         for each(var _loc1_ in _loc4_.getValues())
         {
            _loc5_ = _SafeStr_4550.findGroupedItem(_loc1_.item,false);
            if(_loc5_ != null)
            {
               for each(var _loc2_ in _loc1_.assetIds)
               {
                  _loc5_.lockAsset(_loc2_);
               }
            }
         }
         _SafeStr_4550.updatePreview();
      }
      
      public function setSelected(param1:CollectibleGroupedItem) : void
      {
         if(param1 == _selected)
         {
            return;
         }
         if(_selected != null)
         {
            _selected.isSelected = false;
            _selected = null;
         }
         if(param1 != null)
         {
            param1.isSelected = true;
            _selected = param1;
         }
         _SafeStr_4550.updatePreview();
      }
      
      public function get selected() : CollectibleGroupedItem
      {
         return _selected;
      }
      
      public function requestInitialization() : void
      {
      }
      
      public function categorySwitch(param1:String) : void
      {
         if(param1 == "collectibles" && _SafeStr_4593.isVisible)
         {
            _SafeStr_4593.events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_COLLECTIBLES"));
            requestNftAssets();
            _SafeStr_4550.updateContainerVisibility();
         }
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return _SafeStr_4550.getWindowContainer();
      }
      
      public function closingInventoryView() : void
      {
         if(_SafeStr_4550.isVisible)
         {
            resetUnseenItems();
         }
      }
      
      public function subCategorySwitch(param1:String) : void
      {
         switch(param1)
         {
            case "trading":
               _requestedInventoryThisTrade = false;
               if(_SafeStr_4550.isVisible)
               {
                  requestNftAssets();
               }
               break;
            case "empty":
               _SafeStr_4550.unlockAll();
         }
      }
      
      public function requestNftAssets() : void
      {
         if(!_requestedInventoryThisTrade)
         {
            _requestedInventoryThisTrade = true;
            _communication.connection.send(new _SafeCls_3488());
         }
      }
      
      public function updateView() : void
      {
         if(_SafeStr_4550 == null)
         {
            return;
         }
      }
      
      private function getItemById(param1:Number) : _SafeCls_3102
      {
         return _items[param1];
      }
      
      public function getGroupedItemById(param1:Number) : CollectibleGroupedItem
      {
         var _loc2_:_SafeCls_3102 = getItemById(param1);
         if(_loc2_ == null)
         {
            return null;
         }
         return _SafeStr_4550.findGroupedItem(_loc2_);
      }
      
      public function resetUnseenItems() : void
      {
         _SafeStr_4593.unseenItemTracker.resetCategory(7);
         _SafeStr_4593.updateUnseenItemCounts();
      }
      
      public function isUnseen(param1:int) : Boolean
      {
         return _SafeStr_4593.unseenItemTracker.isUnseen(5,param1);
      }
      
      public function selectItemById(param1:String) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_3102 = "_-A1X"
 * @identifier _SafeCls_3488 = "_-OA"
 * @identifier _SafePkg_2726 = "_-mG"
 * @identifier _SafePkg_2742 = "_-iZ"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4593 = "_-Z2z"
 */
