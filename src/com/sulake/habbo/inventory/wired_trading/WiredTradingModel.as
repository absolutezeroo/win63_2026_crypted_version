package com.sulake.habbo.inventory.wired_trading
{
   import _SafePkg_3044._SafeCls_3043;
   import _SafePkg_3044._SafeCls_3485;
   import _SafePkg_3044._SafeCls_3348;
   import _SafePkg_2546._SafeCls_3573;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageComposer;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredtrading.trade.requirements.TradeRequirement;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.items._SafeCls_2039;
   import com.sulake.habbo.inventory.trading.ITradingModel;
   import com.sulake.habbo.inventory.wired_trading.requirements.WiredTradeRequirementsModel;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.utils.getTimer;
   
   public class WiredTradingModel implements IInventoryModel, ITradingModel
   {
      
      public static var _SafeStr_10342:int = 0;
      
      public static const STATE_READY:uint = 0;
      
      public static const STATE_ADDING_ITEMS:uint = 1;
      
      public static const STATE_COUNTDOWN:uint = 2;
      
      public static const STATE_CONFIRMING:uint = 3;
      
      public static const STATE_CONFIRMED:uint = 4;
      
      private var _inventory:HabboInventory;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _roomEngine:IRoomEngine;
      
      private var _communication:_SafeCls_73;
      
      private var _localization:_SafeCls_85;
      
      private var _soundManager:_SafeCls_95;
      
      private var _SafeStr_4608:WiredTradingView;
      
      private var _notifications:_SafeCls_180;
      
      private var _SafeStr_5281:WiredTradeRequirementsModel;
      
      private var _SafeStr_5444:Boolean;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4597:uint = 0;
      
      private var _ownUserItems:_SafeCls_481;
      
      private var _ownUserNumItems:int = 0;
      
      private var _SafeStr_6417:int = 0;
      
      private var _wiredItems:_SafeCls_481;
      
      private var _wiredNumItems:int = 0;
      
      private var _SafeStr_7645:int = 0;
      
      private var _canAccept:Boolean;
      
      private var _SafeStr_7590:int;
      
      private var _SafeStr_8329:int;
      
      private var _tradeStartTime:int;
      
      public function WiredTradingModel(param1:HabboInventory, param2:_SafeCls_63, param3:_SafeCls_73, param4:_SafeCls_76, param5:IRoomEngine, param6:_SafeCls_85, param7:_SafeCls_95, param8:_SafeCls_180)
      {
         super();
         _inventory = param1;
         _communication = param3;
         _SafeStr_5517 = param4;
         _roomEngine = param5;
         _localization = param6;
         _soundManager = param7;
         _SafeStr_4608 = new WiredTradingView(this,param2,param4,param5,param6,param7);
         _notifications = param8;
         _SafeStr_5281 = new WiredTradeRequirementsModel(this);
      }
      
      public function onWiredTradeInitiate(param1:TradeRequirement, param2:Boolean, param3:Boolean, param4:int) : void
      {
         if(param3)
         {
            close(false,false,false);
         }
         _SafeStr_5444 = false;
         if(_SafeStr_4597 != 0)
         {
            clear();
            state = 0;
         }
         _SafeStr_8329 = param4;
         _tradeStartTime = getTimer();
         _SafeStr_4608.startSecondsLeftTimer();
         _SafeStr_5281.setRequirements(param1,param2);
         _inventory.toggleInventorySubPage("wired_trading");
         if(param3)
         {
            _SafeStr_5281.highlightRefresh();
         }
      }
      
      public function set state(param1:uint) : void
      {
         _SafeStr_4597 = param1;
         _SafeStr_4608.tradeStateUpdated();
      }
      
      private function clear() : void
      {
         _ownUserItems = new _SafeCls_481();
         _SafeStr_6417 = 0;
         _ownUserNumItems = 0;
         _wiredItems = new _SafeCls_481();
         _SafeStr_7645 = 0;
         _wiredNumItems = 0;
         _canAccept = false;
         _SafeStr_7590 = 0;
         _SafeStr_4608.updateAllUI();
      }
      
      public function get inventory() : HabboInventory
      {
         return _inventory;
      }
      
      public function get running() : Boolean
      {
         return _SafeStr_5444;
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return _SafeStr_4608.getWindowContainer();
      }
      
      public function requestInitialization() : void
      {
      }
      
      public function categorySwitch(param1:String) : void
      {
      }
      
      public function subCategorySwitch(param1:String) : void
      {
         if(!_SafeStr_5444 && param1 == "wired_trading")
         {
            if(_SafeStr_4597 != 0)
            {
               _SafeCls_51.log("opened wired trade but wasn\'t ready");
            }
            initializeNewTrade();
         }
         else if(_SafeStr_5444 && param1 != "wired_trading" && _SafeStr_4597 != 0)
         {
            close(false,true);
         }
      }
      
      public function closingInventoryView() : void
      {
         if(_SafeStr_5444)
         {
            close(true,true);
         }
      }
      
      public function initializeNewTrade() : void
      {
         _SafeStr_5444 = true;
         clear();
         state = 1;
         _inventory.onWiredTradeActiveChanged();
         _inventory.view.activate();
         _inventory.furniModel.updateView();
      }
      
      public function requestAddItemsToTrading(param1:Vector.<int>, param2:Boolean, param3:int, param4:int, param5:Boolean, param6:IStuffData) : void
      {
         if(_SafeStr_4597 == 1)
         {
            send(new _SafeCls_3043(false,param1));
         }
      }
      
      public function requestRemoveItemFromTrading(param1:int) : void
      {
         var _loc3_:GroupItem = null;
         var _loc2_:_SafeCls_2039 = null;
         if(_SafeStr_4597 == 1)
         {
            _loc3_ = ownUserItems.getWithIndex(param1);
            _loc2_ = _loc3_.peek();
            if(_loc2_)
            {
               _communication.connection.send(new _SafeCls_3043(true,Vector.<int>([_loc2_.id])));
            }
         }
      }
      
      public function requestAccept() : Boolean
      {
         if(_SafeStr_4597 == 1)
         {
            send(new _SafeCls_3485(false));
            state = 2;
            return true;
         }
         return false;
      }
      
      public function confirmCountdownReady() : void
      {
         if(_SafeStr_4597 == 2)
         {
            state = 3;
         }
      }
      
      public function requestConfirm() : Boolean
      {
         if(_SafeStr_4597 == 3)
         {
            send(new _SafeCls_3485(true));
            state = 4;
            return true;
         }
         return false;
      }
      
      public function get tradingView() : WiredTradingView
      {
         return _SafeStr_4608;
      }
      
      public function send(param1:IMessageComposer) : void
      {
         _communication.connection.send(param1);
      }
      
      public function close(param1:Boolean, param2:Boolean, param3:Boolean = true) : void
      {
         if(_SafeStr_5444)
         {
            _SafeStr_4608.stopSecondsLeftTimer();
            if(_SafeStr_4597 != 0 && param2)
            {
               requestCancelTrading();
            }
            clear();
            state = 0;
            _SafeStr_5444 = false;
            _inventory.onWiredTradeActiveChanged();
            if(param1)
            {
               _inventory.toggleInventorySubPage("empty");
            }
            if(param3)
            {
               _inventory.furniModel.updateView();
            }
         }
      }
      
      public function requestCancelTrading() : void
      {
         _communication.connection.send(new _SafeCls_3348());
      }
      
      public function updateItemGroupMaps(param1:_SafeCls_3573, param2:_SafeCls_481, param3:_SafeCls_481, param4:Boolean, param5:int) : void
      {
         if(_inventory == null || !_SafeStr_5444)
         {
            return;
         }
         _ownUserItems = param2;
         _ownUserNumItems = param1.firstUserNumItems;
         _SafeStr_6417 = param1.firstUserNumCredits;
         _wiredItems = param3;
         _wiredNumItems = param1.secondUserNumItems;
         _SafeStr_7645 = param1.secondUserNumCredits;
         _canAccept = param4;
         _SafeStr_7590 = param5;
         _SafeStr_4608.updateAllUI();
         _SafeStr_5281.requirementsStateUpdated();
         var _loc6_:FurniModel = _inventory.furniModel;
         if(_loc6_ != null)
         {
            _loc6_.updateItemLocks();
         }
      }
      
      public function tradeIsCancelled(param1:int) : void
      {
         _inventory.wiredTradingModel.close(true,false);
         _SafeStr_4608.alertTradeCancelled(param1);
      }
      
      public function tradeIsCompleted() : void
      {
         _inventory.wiredTradingModel.close(true,false);
      }
      
      public function updateView() : void
      {
      }
      
      public function selectItemById(param1:String) : void
      {
         _SafeCls_51.log("NOT SUPPORTED: TRADING VIEW SELECT BY ID");
      }
      
      public function getInventory() : HabboInventory
      {
         return _inventory;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_5281.dispose();
         _SafeStr_5281 = null;
         _SafeStr_4608.dispose();
         _SafeStr_4608 = null;
         _inventory = null;
         _SafeStr_5517 = null;
         _roomEngine = null;
         _communication = null;
         _localization = null;
         _soundManager = null;
         _notifications = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function getOwnItemIdsInTrade() : Array
      {
         var _loc3_:int = 0;
         var _loc5_:GroupItem = null;
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_2039 = null;
         var _loc1_:Array = [];
         if(_ownUserItems == null || _ownUserItems.disposed)
         {
            return _loc1_;
         }
         _loc3_ = 0;
         while(_loc3_ < _ownUserItems.length)
         {
            _loc5_ = _ownUserItems.getWithIndex(_loc3_) as GroupItem;
            if(_loc5_ != null)
            {
               _loc4_ = 0;
               while(_loc4_ < _loc5_.getTotalCount())
               {
                  _loc2_ = _loc5_.getAt(_loc4_);
                  if(_loc2_ != null)
                  {
                     _loc1_.push(_loc2_.ref);
                  }
                  _loc4_++;
               }
            }
            _loc3_++;
         }
         return _loc1_;
      }
      
      public function get tradeRequirementsModel() : WiredTradeRequirementsModel
      {
         return _SafeStr_5281;
      }
      
      public function isPayment() : Boolean
      {
         if(_SafeStr_5281.requirement == null)
         {
            return true;
         }
         return _SafeStr_5281.requirement.isPaymentOnly();
      }
      
      public function get paymentLayoutType() : String
      {
         if(_SafeStr_5281.requirement == null)
         {
            return null;
         }
         return _SafeStr_5281.requirement.layoutType;
      }
      
      public function get tradeTypeLocalization() : String
      {
         return _localization.getLocalization(isPayment() ? "inventory.wired_trading.payment" : "inventory.wired_trading.trade");
      }
      
      public function get ownUserItems() : _SafeCls_481
      {
         return _ownUserItems;
      }
      
      public function get ownUserNumItems() : int
      {
         return _ownUserNumItems;
      }
      
      public function get ownUserNumCredits() : int
      {
         return _SafeStr_6417;
      }
      
      public function get wiredItems() : _SafeCls_481
      {
         return _wiredItems;
      }
      
      public function get wiredNumItems() : int
      {
         return _wiredNumItems;
      }
      
      public function get wiredNumCredits() : int
      {
         return _SafeStr_7645;
      }
      
      public function get canAccept() : Boolean
      {
         return _canAccept;
      }
      
      public function get extra() : int
      {
         return _SafeStr_7590;
      }
      
      public function get state() : uint
      {
         return _SafeStr_4597;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      public function get secondsLeft() : int
      {
         if(_SafeStr_8329 <= 0 || _tradeStartTime <= 0)
         {
            return -1;
         }
         var _loc1_:int = (getTimer() - _tradeStartTime) / 1000;
         var _loc2_:int = _SafeStr_8329 - _loc1_;
         if(_loc2_ < 0)
         {
            _loc2_ = 0;
         }
         return _loc2_;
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
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeCls_3043 = "_-82I"
 * @identifier _SafeCls_3348 = "_-V27"
 * @identifier _SafeCls_3485 = "_-L17"
 * @identifier _SafeCls_3573 = "_-z1l"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafePkg_3044 = "_-Z2D"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4608 = "_-M20"
 * @identifier _SafeStr_5281 = "_-MP"
 * @identifier _SafeStr_5444 = "_-62Y"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_6417 = "_-2I"
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_7645 = "_-3p"
 * @identifier _SafeStr_8329 = "_-V1E"
 * @identifier _SafeStr_10342 = "_-bm"
 */
