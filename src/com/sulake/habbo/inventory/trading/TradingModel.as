package com.sulake.habbo.inventory.trading
{
   import _SafePkg_2742._SafeCls_3173;
   import _SafePkg_2742._SafeCls_2741;
   import _SafePkg_2546._SafeCls_2855;
   import _SafePkg_2651._SafeCls_3275;
   import _SafePkg_2651._SafeCls_3989;
   import _SafePkg_2651._SafeCls_3845;
   import _SafePkg_2651._SafeCls_3671;
   import _SafePkg_2651._SafeCls_3250;
   import _SafePkg_2651._SafeCls_3864;
   import _SafePkg_2651._SafeCls_3372;
   import _SafePkg_2651._SafeCls_3826;
   import _SafePkg_2651._SafeCls_3801;
   import _SafePkg_2651._SafeCls_3565;
   import _SafePkg_2651._SafeCls_3581;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_3298;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_3237;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_3918;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_3713;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_2900;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_3892;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_2776;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_3377;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_3922;
   import com.sulake.habbo.communication.messages.outgoing.inventory.trading._SafeCls_3302;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.inventory.HabboInventory;
   import com.sulake.habbo.inventory.IInventoryModel;
   import com.sulake.habbo.inventory.collectibles.CollectibleGroupedItem;
   import com.sulake.habbo.inventory.collectibles.CollectiblesModel;
   import com.sulake.habbo.inventory.furni.FurniModel;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.items._SafeCls_2039;
   import com.sulake.habbo.inventory.trading.namescam.TradingNameScamDetectionResult;
   import com.sulake.habbo.inventory.trading.namescam.TradingNameScamWarningController;
   import com.sulake.habbo.inventory.trading.namescam.TradingNameScamWarningData;
   import com.sulake.habbo.inventory.trading.namescam._SafeCls_3934;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data.StringArrayStuffData;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.session._SafeCls_1826;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.Event;
   
   public class TradingModel implements IInventoryModel, ITradingModel
   {
      
      public static const MAX_ITEMS_TO_TRADE:uint = 9;
      
      public static const TRADING_STATE_READY:uint = 0;
      
      public static const TRADING_STATE_RUNNING:uint = 1;
      
      public static const TRADING_STATE_COUNTDOWN:uint = 2;
      
      public static const TRADING_STATE_CONFIRMING:uint = 3;
      
      public static const TRADING_STATE_CONFIRMED:uint = 4;
      
      public static const TRADING_STATE_COMPLETED:uint = 5;
      
      public static const TRADING_STATE_CANCELLED:uint = 6;
      
      private static const SHOW_NAME_SCAM_WARNING_FOR_SELF_INITIATED_TRADES:Boolean = true;
      
      private var _inventory:HabboInventory;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _roomEngine:IRoomEngine;
      
      private var _communication:_SafeCls_73;
      
      private var _localization:_SafeCls_85;
      
      private var _soundManager:_SafeCls_95;
      
      private var _SafeStr_4608:TradingView;
      
      private var _SafeStr_6149:TradingNameScamWarningController;
      
      private var _notifications:_SafeCls_180;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5444:Boolean = false;
      
      private var _SafeStr_4597:uint = 0;
      
      private var _SafeStr_5824:int = -1;
      
      private var _ownUserName:String = "";
      
      private var _ownUserItems:_SafeCls_481;
      
      private var _ownUserNumItems:int = 0;
      
      private var _SafeStr_6417:int = 0;
      
      private var _ownUserNftItems:_SafeCls_481;
      
      private var _ownUserNumNftItems:int = 0;
      
      private var _SafeStr_5374:Boolean = false;
      
      private var _ownUserCanTrade:Boolean = false;
      
      private var _SafeStr_5949:int = -1;
      
      private var _otherUserName:String = "";
      
      private var _otherUserItems:_SafeCls_481;
      
      private var _otherUserNumItems:int = 0;
      
      private var _SafeStr_6184:int = 0;
      
      private var _otherUserNftItems:_SafeCls_481;
      
      private var _otherUserNumNftItems:int = 0;
      
      private var _SafeStr_5783:Boolean = false;
      
      private var _otherUserCanTrade:Boolean = false;
      
      private var _SafeStr_7273:int = 0;
      
      private var _SafeStr_7378:int = 0;
      
      private var _SafeStr_7116:int = 0;
      
      public function TradingModel(param1:HabboInventory, param2:_SafeCls_63, param3:_SafeCls_73, param4:_SafeCls_76, param5:IRoomEngine, param6:_SafeCls_85, param7:_SafeCls_95, param8:_SafeCls_180)
      {
         super();
         _inventory = param1;
         _communication = param3;
         _SafeStr_5517 = param4;
         _roomEngine = param5;
         _localization = param6;
         _soundManager = param7;
         _SafeStr_4608 = new TradingView(this,param2,param4,param5,param6,param7);
         _SafeStr_6149 = new TradingNameScamWarningController(param2,param4,param6,param3);
         _notifications = param8;
      }
      
      public static function getGuildFurniType(param1:int, param2:IStuffData) : String
      {
         var _loc5_:int = 0;
         var _loc4_:String = param1.toString();
         var _loc3_:StringArrayStuffData = param2 as StringArrayStuffData;
         if(!_loc3_)
         {
            return _loc4_;
         }
         _loc5_ = 1;
         while(_loc5_ < 5)
         {
            _loc4_ += "," + _loc3_.getValue(_loc5_);
            _loc5_++;
         }
         return _loc4_;
      }
      
      public function get running() : Boolean
      {
         return _SafeStr_4597 != 0;
      }
      
      public function get state() : uint
      {
         return _SafeStr_4597;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get ownUserId() : int
      {
         return _SafeStr_5824;
      }
      
      public function get ownUserName() : String
      {
         return _ownUserName;
      }
      
      public function get ownUserItems() : _SafeCls_481
      {
         return _ownUserItems;
      }
      
      public function get ownUserAccepts() : Boolean
      {
         return _SafeStr_5374;
      }
      
      public function get ownUserCanTrade() : Boolean
      {
         return _ownUserCanTrade;
      }
      
      public function get otherUserId() : int
      {
         return _SafeStr_5949;
      }
      
      public function get otherUserName() : String
      {
         return _otherUserName;
      }
      
      public function get otherUserItems() : _SafeCls_481
      {
         return _otherUserItems;
      }
      
      public function get otherUserAccepts() : Boolean
      {
         return _SafeStr_5783;
      }
      
      public function get otherUserCanTrade() : Boolean
      {
         return _otherUserCanTrade;
      }
      
      public function get ownUserNftItems() : _SafeCls_481
      {
         return _ownUserNftItems;
      }
      
      public function get ownUserNumNftItems() : int
      {
         return _ownUserNumNftItems;
      }
      
      public function get otherUserNftItems() : _SafeCls_481
      {
         return _otherUserNftItems;
      }
      
      public function get otherUserNumNftItems() : int
      {
         return _otherUserNumNftItems;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4608 && !_SafeStr_4608.disposed)
            {
               _SafeStr_4608.dispose();
               _SafeStr_4608 = null;
            }
            if(_SafeStr_6149 != null)
            {
               _SafeStr_6149.dispose();
               _SafeStr_6149 = null;
            }
            _inventory = null;
            _communication = null;
            _SafeStr_5517 = null;
            _roomEngine = null;
            _localization = null;
            _disposed = true;
         }
      }
      
      public function startTrading(param1:int, param2:String, param3:Boolean, param4:int, param5:String, param6:Boolean, param7:Boolean) : void
      {
         _SafeStr_5824 = param1;
         _ownUserName = param2;
         _ownUserItems = new _SafeCls_481();
         _ownUserNftItems = new _SafeCls_481();
         _SafeStr_5374 = false;
         _ownUserCanTrade = param3;
         _SafeStr_5949 = param4;
         _otherUserName = param5;
         _otherUserItems = new _SafeCls_481();
         _otherUserNftItems = new _SafeCls_481();
         _SafeStr_5783 = false;
         _otherUserCanTrade = param6;
         _SafeStr_7273 = 0;
         _SafeStr_7378 = 0;
         _SafeStr_7116 = 0;
         _ownUserNumNftItems = 0;
         _ownUserNumItems = 0;
         _SafeStr_6417 = 0;
         _otherUserNumNftItems = 0;
         _otherUserNumItems = 0;
         _SafeStr_6184 = 0;
         _SafeStr_6149.hide();
         var _loc8_:TradingNameScamDetectionResult = detectNameScam(param7);
         var _loc9_:TradingNameScamWarningData = null;
         if(_loc8_.nameScamDetected)
         {
            _loc9_ = createNameScamWarningData(_loc8_);
         }
         _SafeStr_5444 = true;
         state = 1;
         _SafeStr_4608.setup(param1,param3,param4,param6);
         _SafeStr_4608.updateItemList(_SafeStr_5824);
         _SafeStr_4608.updateItemList(_SafeStr_5949);
         _SafeStr_4608.updateUserInterface();
         _SafeStr_4608.clearItemLists();
         _inventory.toggleInventoryPage("furni");
         _inventory.events.dispatchEvent(new Event("HABBO_INVENTORY_TRACKING_EVENT_TRADING"));
         if(_loc9_ != null)
         {
            _SafeStr_6149.show(_loc9_);
         }
      }
      
      public function close() : void
      {
         if(_SafeStr_5444)
         {
            if(_SafeStr_4597 != 0 && _SafeStr_4597 != 5)
            {
               requestCancelTrading();
               state = 6;
            }
            state = 0;
            _inventory.toggleInventorySubPage("empty");
            _SafeStr_5444 = false;
         }
         _SafeStr_6149.hide();
         _SafeStr_4608.setMinimized(false);
      }
      
      private function detectNameScam(param1:Boolean) : TradingNameScamDetectionResult
      {
         if(!param1 && false)
         {
            return TradingNameScamDetectionResult.NO_MATCHES;
         }
         return _SafeCls_3934.detect(_otherUserName,getRoomUserNamesForNameScamDetection(),getFriendNamesForNameScamDetection());
      }
      
      private function createNameScamWarningData(param1:TradingNameScamDetectionResult) : TradingNameScamWarningData
      {
         var _loc3_:_SafeCls_1826 = null;
         var _loc2_:String = "";
         var _loc4_:IRoomSession = _inventory.roomSession;
         if(_loc4_ != null && _loc4_.userDataManager != null)
         {
            _loc3_ = _loc4_.userDataManager.getUserData(_SafeStr_5949);
            if(_loc3_ != null && _loc3_.figure != null)
            {
               _loc2_ = _loc3_.figure;
            }
         }
         return new TradingNameScamWarningData(_SafeStr_5949,_otherUserName,_loc2_,param1.similarInRoom,param1.similarInFriends);
      }
      
      private function getRoomUserNamesForNameScamDetection() : Array
      {
         var _loc2_:_SafeCls_1826 = null;
         var _loc5_:IRoomSession = _inventory.roomSession;
         if(_loc5_ == null || _loc5_.userDataManager == null)
         {
            return [];
         }
         var _loc1_:Array = [];
         var _loc3_:Array = _loc5_.userDataManager.getAllUserIds();
         for each(var _loc4_ in _loc3_)
         {
            if(!(_loc4_ == _SafeStr_5824 || _loc4_ == _SafeStr_5949))
            {
               _loc2_ = _loc5_.userDataManager.getUserData(_loc4_);
               if(!(_loc2_ == null || _loc2_.name == null || _loc2_.name.length == 0))
               {
                  _loc1_.push(_loc2_.name);
               }
            }
         }
         return _loc1_;
      }
      
      private function getFriendNamesForNameScamDetection() : Array
      {
         var _loc1_:_SafeCls_66 = _inventory.friendList;
         if(_loc1_ == null)
         {
            return [];
         }
         var _loc2_:Array = _loc1_.getFriendNames();
         return _loc2_ ?? [];
      }
      
      public function isConfirmingWeb3Trade() : Boolean
      {
         return isWeb3Trade() && _SafeStr_4597 == 4;
      }
      
      public function isWeb3Trade() : Boolean
      {
         return requiredSilverFee > 0 || (otherUserNftItems.length > 0 || ownUserNftItems.length > 0);
      }
      
      public function categorySwitch(param1:String) : void
      {
         _SafeStr_4608.setMinimized(param1 != "furni" && param1 != "collectibles");
         _inventory.updateSubView();
      }
      
      public function set state(param1:uint) : void
      {
         _SafeCls_51.log("OLD STATE: " + _SafeStr_4597 + " NEW STATE: " + param1 + " OWN: " + _SafeStr_5374 + " OTHER: " + _SafeStr_5783);
         var _loc2_:Boolean = false;
         if(_SafeStr_4597 == param1)
         {
            return;
         }
         switch(int(_SafeStr_4597))
         {
            case 0:
               if(param1 == 1 || param1 == 5)
               {
                  _SafeStr_4597 = param1;
                  _inventory.onTradeActiveChanged();
                  _loc2_ = true;
               }
               break;
            case 1:
               if(param1 == 2)
               {
                  _SafeStr_4597 = param1;
                  _loc2_ = true;
                  startConfirmCountdown();
                  break;
               }
               if(param1 == 6)
               {
                  _SafeStr_4597 = param1;
                  _SafeStr_4608.setMinimized(false);
                  _loc2_ = true;
               }
               break;
            case 2:
               if(param1 == 3)
               {
                  _SafeStr_4597 = param1;
                  _loc2_ = true;
                  break;
               }
               if(param1 == 6)
               {
                  _SafeStr_4597 = param1;
                  _SafeStr_4608.setMinimized(false);
                  _loc2_ = true;
                  break;
               }
               if(param1 == 1)
               {
                  _SafeStr_4597 = param1;
                  _loc2_ = true;
                  cancelConfirmCountdown();
               }
               break;
            case 3:
               if(param1 == 4)
               {
                  _SafeStr_4597 = param1;
                  _loc2_ = true;
                  break;
               }
               if(param1 == 5)
               {
                  _SafeStr_4597 = param1;
                  _loc2_ = true;
                  close();
                  break;
               }
               if(param1 == 6)
               {
                  _SafeStr_4597 = param1;
                  _SafeStr_4608.setMinimized(false);
                  _loc2_ = true;
                  close();
               }
               break;
            case 4:
               if(param1 == 5)
               {
                  _SafeStr_4597 = param1;
                  _SafeStr_4608.setMinimized(false);
                  _loc2_ = true;
                  close();
                  break;
               }
               if(param1 == 6)
               {
                  _SafeStr_4597 = param1;
                  _SafeStr_4608.setMinimized(false);
                  _loc2_ = true;
                  close();
               }
               break;
            case 5:
               if(param1 == 0)
               {
                  _SafeStr_4597 = param1;
                  _inventory.onTradeActiveChanged(true);
                  _loc2_ = true;
               }
               break;
            case 6:
               if(param1 == 0)
               {
                  _SafeStr_4597 = param1;
                  _inventory.onTradeActiveChanged();
                  _loc2_ = true;
                  break;
               }
               if(param1 == 1)
               {
                  _SafeStr_4597 = param1;
                  _loc2_ = true;
               }
               break;
            default:
               throw new Error("Unknown trading progress state: \"" + _SafeStr_4597 + "\"");
         }
         if(_loc2_)
         {
            _SafeStr_4608.updateUserInterface();
            return;
         }
         throw new Error("Error assigning trading process status! States does not match: (from) " + _SafeStr_4597 + " (to) " + param1);
      }
      
      public function getFurniInventoryModel() : FurniModel
      {
         return _inventory.furniModel;
      }
      
      public function getInventory() : HabboInventory
      {
         return _inventory;
      }
      
      public function updateItemGroupMaps(param1:_SafeCls_3801, param2:_SafeCls_481, param3:_SafeCls_481) : void
      {
         if(_inventory == null)
         {
            return;
         }
         if(_ownUserItems != null)
         {
            _ownUserItems.dispose();
         }
         if(_otherUserItems != null)
         {
            _otherUserItems.dispose();
         }
         if(param1.firstUserID == _SafeStr_5824)
         {
            _ownUserItems = param2;
            _ownUserNumItems = param1.firstUserNumItems;
            _SafeStr_6417 = param1.firstUserNumCredits;
            _otherUserItems = param3;
            _otherUserNumItems = param1.secondUserNumItems;
            _SafeStr_6184 = param1.secondUserNumCredits;
         }
         else
         {
            _ownUserItems = param3;
            _ownUserNumItems = param1.secondUserNumItems;
            _SafeStr_6417 = param1.secondUserNumCredits;
            _otherUserItems = param2;
            _otherUserNumItems = param1.firstUserNumItems;
            _SafeStr_6184 = param1.firstUserNumCredits;
         }
         _SafeStr_5374 = false;
         _SafeStr_5783 = false;
         _SafeStr_4608.updateItemList(_SafeStr_5824);
         _SafeStr_4608.updateItemList(_SafeStr_5949);
         _SafeStr_4608.updateUserInterface();
         var _loc4_:FurniModel = _inventory.furniModel;
         if(_loc4_ != null)
         {
            _loc4_.updateItemLocks();
         }
      }
      
      public function updateNftItems(param1:_SafeCls_481, param2:_SafeCls_481, param3:Number, param4:Number) : *
      {
         if(_inventory == null)
         {
            return;
         }
         if(_ownUserNftItems != null)
         {
            _ownUserNftItems.dispose();
         }
         if(_otherUserNftItems != null)
         {
            _otherUserNftItems.dispose();
         }
         _SafeStr_5374 = false;
         _SafeStr_5783 = false;
         _ownUserNftItems = param1;
         _otherUserNftItems = param2;
         _ownUserNumNftItems = param3;
         _otherUserNumNftItems = param4;
         _SafeStr_4608.updateItemList(_SafeStr_5824);
         _SafeStr_4608.updateItemList(_SafeStr_5949);
         _SafeStr_4608.updateUserInterface();
         var _loc5_:CollectiblesModel = _inventory.collectiblesModel;
         if(_loc5_ != null)
         {
            _loc5_.updateItemLocks();
         }
      }
      
      public function getOwnItemIdsInTrade() : Array
      {
         var _loc5_:GroupItem = null;
         var _loc2_:_SafeCls_2039 = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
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
      
      public function get ownUserNumItems() : int
      {
         return _ownUserNumItems;
      }
      
      public function get ownHasAnyOffer() : Boolean
      {
         return _ownUserItems.length > 0 || _ownUserNftItems.length > 0;
      }
      
      public function get ownUserNumItemsTotal() : int
      {
         return _ownUserNumItems + _ownUserNumNftItems;
      }
      
      public function get ownUserNumCredits() : int
      {
         return _SafeStr_6417;
      }
      
      public function get otherUserNumItems() : int
      {
         return _otherUserNumItems;
      }
      
      public function get otherHasAnyOffer() : Boolean
      {
         return _otherUserItems.length > 0 || _otherUserNftItems.length > 0;
      }
      
      public function get otherUserNumItemsTotal() : int
      {
         return _otherUserNumItems + _otherUserNumNftItems;
      }
      
      public function get otherUserNumCredits() : int
      {
         return _SafeStr_6184;
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return _SafeStr_4608.getWindowContainer();
      }
      
      public function requestInitialization() : void
      {
      }
      
      public function subCategorySwitch(param1:String) : void
      {
         if(_SafeStr_5444)
         {
            if(_SafeStr_4597 != 0)
            {
               requestCancelTrading();
            }
         }
      }
      
      public function closingInventoryView() : void
      {
         if(_SafeStr_5444)
         {
            if(isConfirmingWeb3Trade())
            {
               _notifications.addItem(_localization.getLocalization("tradingdialog.minimize_web3"),"info","icon_curator_stamp_large_png");
            }
            else
            {
               close();
            }
         }
      }
      
      public function startConfirmCountdown() : void
      {
         _SafeStr_4608.startConfirmCountdown();
      }
      
      public function cancelConfirmCountdown() : void
      {
         _SafeStr_4608.cancelConfirmCountdown();
      }
      
      public function confirmCountdownReady() : void
      {
         if(_SafeStr_4597 == 2)
         {
            state = 3;
         }
      }
      
      public function handleMessageEvent(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_3989 = null;
         var _loc4_:_SafeCls_3565 = null;
         var _loc3_:_SafeCls_2855 = null;
         var _loc5_:_SafeCls_3250 = null;
         if(param1 is _SafeCls_3581)
         {
            _SafeCls_51.log("TRADING::TradingOpenFailedEvent");
            if(_SafeCls_3581(param1).getParser().reason == 7 || _SafeCls_3581(param1).getParser().reason == 8)
            {
               _SafeStr_4608.alertPopup(2);
            }
            else
            {
               _SafeStr_4608.alertTradeOpenFailed(_SafeCls_3581(param1));
            }
         }
         else if(param1 is _SafeCls_3275)
         {
            _SafeCls_51.log("TRADING::TradingAcceptEvent");
            if(_SafeCls_3275(param1).userID == _SafeStr_5824)
            {
               _SafeStr_5374 = _SafeCls_3275(param1).userAccepts != 0;
            }
            else
            {
               _SafeStr_5783 = _SafeCls_3275(param1).userAccepts != 0;
            }
            _SafeStr_4608.updateUserInterface();
         }
         else if(param1 is _SafeCls_3826)
         {
            _SafeCls_51.log("TRADING::TradingConfirmationEvent");
            state = 2;
         }
         else if(param1 is _SafeCls_3864)
         {
            _SafeCls_51.log("TRADING::TradingCompletedEvent");
            if(isConfirmingWeb3Trade())
            {
               _notifications.addItem(_localization.getLocalization("tradingdialog.done_messsage"),"info","icon_curator_stamp_large_png");
            }
            state = 5;
         }
         else if(param1 is _SafeCls_3989)
         {
            _SafeCls_51.log("TRADING::TradingCloseEvent");
            if(!_SafeStr_5444)
            {
               _SafeCls_51.log("Received TradingCloseEvent, but trading already stopped!!!");
               return;
            }
            _loc2_ = param1 as _SafeCls_3989;
            if(_loc2_.getParser().reason == 1)
            {
               if(_inventory.getBoolean("trading.commiterror.enabled"))
               {
                  _SafeStr_4608.windowManager.simpleAlert("${inventory.trading.notification.title}","${inventory.trading.notification.commiterror.caption}","${inventory.trading.notification.commiterror.info}");
               }
            }
            else if(_loc2_.getParser().userID != _SafeStr_5824)
            {
               _SafeStr_4608.alertPopup(1);
            }
            close();
         }
         else if(param1 is _SafeCls_3372)
         {
            _SafeCls_51.log("TRADING::TradingNotOpenEvent");
         }
         else if(param1 is _SafeCls_3845)
         {
            _SafeStr_4608.showOtherUserNotification("${inventory.trading.warning.others_account_disabled}");
         }
         else if(param1 is _SafeCls_3671)
         {
            _SafeStr_4608.showOwnUserNotification("${inventory.trading.warning.own_account_disabled}");
         }
         else if(param1 is _SafeCls_3565)
         {
            _loc4_ = param1 as _SafeCls_3565;
            _loc3_ = _loc4_.getParser();
            _SafeStr_7378 = _loc3_.playerSilver;
            _SafeStr_7116 = _loc3_.otherPlayerSilver;
            _SafeStr_4608.updateUserInterface();
         }
         else if(param1 is _SafeCls_3250)
         {
            _loc5_ = param1 as _SafeCls_3250;
            _SafeStr_7273 = _loc5_.getParser().silverFee;
            _SafeStr_4608.updateUserInterface();
         }
         else
         {
            _SafeCls_51.log("TRADING/Unknown message event: " + param1);
         }
      }
      
      public function tradeFeeReached() : Boolean
      {
         return _SafeStr_7378 + _SafeStr_7116 >= _SafeStr_7273;
      }
      
      public function requestFurniViewOpen() : void
      {
         _inventory.toggleInventoryPage("furni");
      }
      
      public function requestOpenTrading(param1:int) : void
      {
         _communication.connection.send(new _SafeCls_3377(param1));
      }
      
      public function requestAddItemsToTrading(param1:Vector.<int>, param2:Boolean, param3:int, param4:int, param5:Boolean, param6:IStuffData) : void
      {
         var _loc8_:* = undefined;
         if(!param5 && param1.length > 0)
         {
            _communication.connection.send(new _SafeCls_3237(param1.pop()));
         }
         else
         {
            _loc8_ = new Vector.<int>();
            for each(var _loc7_ in param1)
            {
               if(canAddItemToTrade(param2,param3,param4,param5,param6))
               {
                  _loc8_.push(_loc7_);
               }
            }
            if(_loc8_.length > 0)
            {
               if(_loc8_.length == 1)
               {
                  _communication.connection.send(new _SafeCls_3237(_loc8_.pop()));
               }
               else
               {
                  _communication.connection.send(new _SafeCls_3302(_loc8_));
               }
            }
         }
      }
      
      public function requestAddNftsToTrading(param1:Vector.<Number>) : void
      {
         var _loc3_:Vector.<int> = new Vector.<int>();
         for each(var _loc2_ in param1)
         {
            _loc3_.push(int(_loc2_));
         }
         _communication.connection.send(new _SafeCls_2741(_loc3_));
      }
      
      public function canAddItemToTrade(param1:Boolean, param2:int, param3:int, param4:Boolean, param5:IStuffData) : Boolean
      {
         var _loc6_:String = null;
         if(_SafeStr_5374)
         {
            return false;
         }
         if(_ownUserItems == null)
         {
            return false;
         }
         if(_ownUserItems.length < 9)
         {
            return true;
         }
         if(!param4)
         {
            return false;
         }
         _loc6_ = String(param2);
         if(param3 == 6)
         {
            _loc6_ = String(param2) + "poster" + param5.getLegacyString();
         }
         else if(param3 == 17)
         {
            _loc6_ = getGuildFurniType(param2,param5);
         }
         else
         {
            _loc6_ = (param1 ? "I" : "S") + _loc6_;
         }
         return _ownUserItems.getValue(_loc6_) != null;
      }
      
      public function requestRemoveItemFromTrading(param1:int) : void
      {
         var _loc5_:CollectibleGroupedItem = null;
         var _loc4_:* = undefined;
         var _loc3_:_SafeCls_2039 = null;
         if(_SafeStr_5374)
         {
            return;
         }
         var _loc2_:int = int(ownUserItems.length);
         if(param1 >= _loc2_)
         {
            _loc5_ = ownUserNftItems.getWithIndex(param1 - _loc2_);
            if(_loc5_ != null)
            {
               _loc4_ = _loc5_.pop(1);
               if(_loc4_ != null && _loc4_.length == 1)
               {
                  _communication.connection.send(new _SafeCls_3173(_loc4_[0]));
               }
            }
            return;
         }
         var _loc6_:GroupItem = ownUserItems.getWithIndex(param1);
         if(_loc6_)
         {
            _loc3_ = _loc6_.peek();
            if(_loc3_)
            {
               _communication.connection.send(new _SafeCls_2900(_loc3_.id));
            }
         }
      }
      
      public function requestAcceptTrading() : void
      {
         _communication.connection.send(new _SafeCls_2776());
      }
      
      public function requestUnacceptTrading() : void
      {
         _communication.connection.send(new _SafeCls_3892());
      }
      
      public function requestConfirmAcceptTrading() : void
      {
         state = 4;
         _communication.connection.send(new _SafeCls_3918());
      }
      
      public function requestConfirmDeclineTrading() : void
      {
         _communication.connection.send(new _SafeCls_3922());
      }
      
      public function requestCancelTrading() : void
      {
         if(!isConfirmingWeb3Trade())
         {
            _communication.connection.send(new _SafeCls_3298());
         }
      }
      
      public function addSilverFee(param1:Boolean) : void
      {
         _communication.connection.send(new _SafeCls_3713(param1));
      }
      
      public function isCreditFurniPresent() : Boolean
      {
         return _SafeStr_6417 > 0 || _SafeStr_6184 > 0;
      }
      
      private function get citizenshipTalentTrackEnabled() : Boolean
      {
         return _inventory.getBoolean("talent.track.citizenship.enabled");
      }
      
      public function updateView() : void
      {
      }
      
      public function selectItemById(param1:String) : void
      {
         _SafeCls_51.log("NOT SUPPORTED: TRADING VIEW SELECT BY ID");
      }
      
      public function get requiredSilverFee() : int
      {
         return _SafeStr_7273;
      }
      
      public function get playerSilver() : int
      {
         return _SafeStr_7378;
      }
      
      public function get otherPlayerSilver() : int
      {
         return _SafeStr_7116;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1826 = "_-yH"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeCls_2741 = "_-h1N"
 * @identifier _SafeCls_2776 = "_-Wg"
 * @identifier _SafeCls_2855 = "_-bC"
 * @identifier _SafeCls_2900 = "_-Pk"
 * @identifier _SafeCls_3173 = "_-Fb"
 * @identifier _SafeCls_3237 = "_-312"
 * @identifier _SafeCls_3250 = "_-P2F"
 * @identifier _SafeCls_3275 = "_-31Y"
 * @identifier _SafeCls_3298 = "_-21i"
 * @identifier _SafeCls_3302 = "_-x17"
 * @identifier _SafeCls_3372 = "_-WH"
 * @identifier _SafeCls_3377 = "_-jk"
 * @identifier _SafeCls_3565 = "_-n1n"
 * @identifier _SafeCls_3581 = "_-qw"
 * @identifier _SafeCls_3671 = "_-H1v"
 * @identifier _SafeCls_3713 = "_-K1P"
 * @identifier _SafeCls_3801 = "_-f1t"
 * @identifier _SafeCls_3826 = "_-c1P"
 * @identifier _SafeCls_3845 = "_-C2e"
 * @identifier _SafeCls_3864 = "_-R2v"
 * @identifier _SafeCls_3892 = "_-Vp"
 * @identifier _SafeCls_3918 = "_-61l"
 * @identifier _SafeCls_3922 = "_-p19"
 * @identifier _SafeCls_3934 = "_-12y"
 * @identifier _SafeCls_3989 = "_-62S"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafePkg_2651 = "_-vf"
 * @identifier _SafePkg_2742 = "_-iZ"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_4608 = "_-M20"
 * @identifier _SafeStr_5374 = "_-w1F"
 * @identifier _SafeStr_5444 = "_-62Y"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_5783 = "_-VQ"
 * @identifier _SafeStr_5824 = "_-s10"
 * @identifier _SafeStr_5949 = "_-VC"
 * @identifier _SafeStr_6149 = "_-U2a"
 * @identifier _SafeStr_6184 = "_-ey"
 * @identifier _SafeStr_6417 = "_-2I"
 * @identifier _SafeStr_7116 = "_-o1d"
 * @identifier _SafeStr_7273 = "_-K2L"
 * @identifier _SafeStr_7378 = "_-317"
 */
