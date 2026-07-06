package com.sulake.habbo.catalog.habbicons
{
   import _SafePkg_2395._SafeCls_2718;
   import _SafePkg_2395._SafeCls_3712;
   import _SafePkg_2395._SafeCls_2848;
   import _SafePkg_2395._SafeCls_3805;
   import _SafePkg_2395._SafeCls_3471;
   import _SafePkg_2395._SafeCls_3482;
   import _SafePkg_2395._SafeCls_2394;
   import _SafePkg_2102._SafeCls_2836;
   import _SafePkg_1716._SafeCls_2304;
   import _SafePkg_1716._SafeCls_2266;
   import _SafePkg_1716._SafeCls_2040;
   import _SafePkg_1920._SafeCls_3640;
   import _SafePkg_1920._SafeCls_3291;
   import _SafePkg_1920._SafeCls_1919;
   import _SafePkg_1920._SafeCls_3969;
   import _SafePkg_1920._SafeCls_3936;
   import _SafePkg_1920._SafeCls_2626;
   import _SafePkg_1920._SafeCls_3736;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.configuration._SafeCls_482;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import com.sulake.habbo.inventory._SafeCls_588;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.notifications._SafeCls_180;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboInventory;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDHabboNotifications;
   import com.sulake.iid.IIDHabboWindowManager;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.utils.Dictionary;
   
   public class HabbiconController extends _SafeCls_50 implements ILinkEventTracker, _SafeCls_1815
   {
      
      private static const RECENT_HABBICON_LIMIT:int = 10;
      
      private var _communicationManager:_SafeCls_73;
      
      private var _configurationManager:_SafeCls_482;
      
      private var _inventory:_SafeCls_588;
      
      private var _localizationManager:_SafeCls_85;
      
      private var _notifications:_SafeCls_180;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_4550:HabbiconView;
      
      private var _SafeStr_5190:HabbiconPurchaseConfirmationView;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_4887:EventDispatcher;
      
      private var _SafeStr_5104:Dictionary;
      
      private var _SafeStr_5260:Array;
      
      private var _SafeStr_6260:Dictionary;
      
      private var _SafeStr_5558:Dictionary;
      
      private var _SafeStr_6004:Vector.<_SafeCls_3291>;
      
      private var _hasLoadedOwnedHabbicons:Boolean;
      
      private var _SafeStr_8406:Boolean;
      
      private var _SafeStr_10242:Boolean;
      
      private var _SafeStr_7555:Boolean;
      
      private var _pendingPurchaseRefresh:Boolean;
      
      public function HabbiconController(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDHabboCommunicationManager(),function(param1:_SafeCls_73):void
         {
            _communicationManager = param1;
         },true),new ComponentDependency(new IIDHabboConfigurationManager(),function(param1:_SafeCls_482):void
         {
            _configurationManager = param1;
         },true),new ComponentDependency(new IIDHabboInventory(),function(param1:_SafeCls_588):void
         {
            _inventory = param1;
         },false),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localizationManager = param1;
         },true),new ComponentDependency(new IIDHabboNotifications(),function(param1:_SafeCls_180):void
         {
            _notifications = param1;
         },false),new ComponentDependency(new IIDHabboWindowManager(),function(param1:_SafeCls_63):void
         {
            _windowManager = param1;
         })]);
      }
      
      override protected function initComponent() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         _SafeStr_4887 = new EventDispatcher();
         _SafeStr_5104 = new Dictionary();
         _SafeStr_5260 = [];
         _SafeStr_6260 = new Dictionary();
         _SafeStr_5558 = new Dictionary();
         _SafeStr_6004 = new Vector.<_SafeCls_3291>(0);
         if(!habbiconsEnabled())
         {
            return;
         }
         context.addLinkEventTracker(this);
         addMessageEvent(new _SafeCls_3640(onUserHabbicons));
         addMessageEvent(new _SafeCls_3736(onUserHabbiconStatusChanged));
         addMessageEvent(new _SafeCls_3936(onHabbiconShopData));
         addMessageEvent(new _SafeCls_3969(onHabbiconInfo));
         addMessageEvent(new _SafeCls_2836(onRoomUseHabbicon));
         addMessageEvent(new _SafeCls_2040(onPurchaseOk));
         addMessageEvent(new _SafeCls_2304(onPurchaseFailed));
         addMessageEvent(new _SafeCls_2266(onPurchaseFailed));
         HabbiconAssetManager.configure(_configurationManager);
         HabbiconAssetManager.addEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
         HabbiconAssetManager.preload();
      }
      
      public function get linkPattern() : String
      {
         return "habbicons/";
      }
      
      public function get configuration() : _SafeCls_482
      {
         return _configurationManager;
      }
      
      public function linkReceived(param1:String) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length < 2)
         {
            return;
         }
         if(_loc2_[1] == "open")
         {
            openHabbiconHub();
         }
      }
      
      public function openHabbiconHub() : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         resetUnseenHabbicons();
         if(!_SafeStr_4550 || _SafeStr_4550.disposed)
         {
            _SafeStr_4550 = new HabbiconView(this,_windowManager);
         }
         _SafeStr_4550.showWindow();
      }
      
      public function get hasLoadedOwnedHabbicons() : Boolean
      {
         return _hasLoadedOwnedHabbicons;
      }
      
      public function get hasLoadedShopData() : Boolean
      {
         return _SafeStr_8406;
      }
      
      public function get ownedHabbicons() : Array
      {
         var _loc1_:Array = [];
         for each(var _loc2_ in _SafeStr_5104)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function get recentHabbiconIds() : Array
      {
         return _SafeStr_5260.concat();
      }
      
      public function get shopCollections() : Vector.<_SafeCls_3291>
      {
         return _SafeStr_6004.concat();
      }
      
      public function get unseenHabbiconCount() : int
      {
         if(_inventory == null || _inventory.unseenItemTracker == null)
         {
            return 0;
         }
         return _inventory.unseenItemTracker.getCount(8);
      }
      
      public function get localizationManager() : _SafeCls_85
      {
         return _localizationManager;
      }
      
      public function addEventListener(param1:String, param2:Function) : void
      {
         _SafeStr_4887.addEventListener(param1,param2);
      }
      
      public function removeEventListener(param1:String, param2:Function) : void
      {
         _SafeStr_4887.removeEventListener(param1,param2);
      }
      
      public function getShopData(param1:Boolean = false) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         if(_SafeStr_8406 && !param1)
         {
            _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_shop_data_updated"));
            return;
         }
         if(_SafeStr_7555)
         {
            return;
         }
         _SafeStr_7555 = send(new _SafeCls_2718());
      }
      
      public function getHabbiconInfo(param1:int) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         send(new _SafeCls_3805(param1));
      }
      
      public function noteHabbiconUsed(param1:int) : void
      {
         if(!habbiconsEnabled() || param1 <= 0)
         {
            return;
         }
         addRecentHabbiconId(param1);
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_recent_habbicons_updated",param1));
      }
      
      public function isUnseenHabbicon(param1:int) : Boolean
      {
         return _inventory != null && _inventory.unseenItemTracker != null && _inventory.unseenItemTracker.isUnseen(8,param1);
      }
      
      public function removeUnseenHabbicon(param1:int) : void
      {
         if(_inventory == null || _inventory.unseenItemTracker == null)
         {
            return;
         }
         _inventory.unseenItemTracker.removeUnseen(8,param1);
         _inventory.unseenItemTracker.resetCategoryIfEmpty(8);
      }
      
      public function resetUnseenHabbicons() : void
      {
         if(_inventory == null || _inventory.unseenItemTracker == null)
         {
            return;
         }
         _inventory.unseenItemTracker.resetCategory(8);
      }
      
      public function buyHabbicon(param1:int) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         _pendingPurchaseRefresh = true;
         send(new _SafeCls_3471(param1));
      }
      
      public function buyHabbiconCollection(param1:int) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         _pendingPurchaseRefresh = true;
         send(new _SafeCls_2394(param1));
      }
      
      public function openHabbiconPurchaseConfirmation(param1:HabbiconEntryModel) : void
      {
         if(!habbiconsEnabled() || param1 == null || !param1.purchasable)
         {
            return;
         }
         closeHabbiconPurchaseConfirmation();
         _SafeStr_5190 = new HabbiconPurchaseConfirmationView(this,_windowManager);
         _SafeStr_5190.initializeForHabbicon(param1);
         _SafeStr_5190.show();
      }
      
      public function openHabbiconSetPurchaseConfirmation(param1:HabbiconSetModel) : void
      {
         if(!habbiconsEnabled() || param1 == null || !param1.canBuy)
         {
            return;
         }
         closeHabbiconPurchaseConfirmation();
         _SafeStr_5190 = new HabbiconPurchaseConfirmationView(this,_windowManager);
         _SafeStr_5190.initializeForSet(param1);
         _SafeStr_5190.show();
      }
      
      public function closeHabbiconPurchaseConfirmation() : void
      {
         if(_SafeStr_5190 == null)
         {
            return;
         }
         _SafeStr_5190.dispose();
         _SafeStr_5190 = null;
      }
      
      public function claimHabbicon(param1:int) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         _pendingPurchaseRefresh = true;
         send(new _SafeCls_2848(param1));
      }
      
      public function favoriteHabbicon(param1:int) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         send(new _SafeCls_3482(param1));
      }
      
      public function unfavoriteHabbicon(param1:int) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         send(new _SafeCls_3712(param1));
      }
      
      public function tryGetOwnedHabbicon(param1:int) : _SafeCls_1919
      {
         return _SafeStr_5104[param1] as _SafeCls_1919;
      }
      
      public function tryGetShopItem(param1:int) : _SafeCls_2626
      {
         return _SafeStr_5558[param1] as _SafeCls_2626;
      }
      
      private function addMessageEvent(param1:IMessageEvent) : void
      {
         if(_communicationManager == null)
         {
            return;
         }
         _messageEvents.push(_communicationManager.addHabboConnectionMessageEvent(param1));
      }
      
      private function removeMessageEvent(param1:IMessageEvent) : void
      {
         if(_communicationManager == null)
         {
            return;
         }
         _communicationManager.removeHabboConnectionMessageEvent(param1);
      }
      
      private function send(param1:*) : Boolean
      {
         if(_communicationManager == null || _communicationManager.connection == null)
         {
            return false;
         }
         _communicationManager.connection.send(param1);
         return true;
      }
      
      private function onUserHabbicons(param1:_SafeCls_3640) : void
      {
         var _loc6_:int = 0;
         var _loc4_:_SafeCls_1919 = null;
         var _loc8_:_SafeCls_1919 = null;
         var _loc3_:_SafeCls_4256 = param1.getParser();
         var _loc2_:Array = _loc3_.habbicons;
         var _loc5_:Boolean = _hasLoadedOwnedHabbicons;
         var _loc7_:Dictionary = _SafeStr_5104;
         _SafeStr_5104 = new Dictionary();
         _loc6_ = 0;
         while(_loc6_ < _loc2_.length)
         {
            _loc4_ = _loc2_[_loc6_] as _SafeCls_1919;
            if(_loc4_ != null)
            {
               _loc8_ = _loc7_[_loc4_.habbiconId] as _SafeCls_1919;
               _SafeStr_5104[_loc4_.habbiconId] = _loc4_;
               if(_loc5_ && isStoredUserState(_loc4_.habbiconState) && (_loc8_ == null || isClaimedRewardTransition(_loc8_.habbiconState,_loc4_.habbiconState)))
               {
                  handleNewOwnedHabbicon(_loc4_.habbiconId);
               }
            }
            _loc6_++;
         }
         setRecentHabbiconIds(_loc3_.recentHabbiconIds);
         _hasLoadedOwnedHabbicons = true;
         _SafeStr_10242 = false;
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_owned_habbicons_updated"));
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_shop_data_updated"));
      }
      
      private function onUserHabbiconStatusChanged(param1:_SafeCls_3736) : void
      {
         var _loc4_:_SafeCls_1919 = null;
         var _loc3_:_SafeCls_4372 = param1.getParser();
         var _loc6_:int = _loc3_.habbiconState;
         var _loc2_:int = _loc3_.habbiconId;
         var _loc5_:int = 0;
         if(isStoredUserState(_loc6_))
         {
            _loc4_ = _SafeStr_5104[_loc2_] as _SafeCls_1919;
            if(_loc4_ == null)
            {
               _loc4_ = new _SafeCls_1919();
               _loc4_.habbiconId = _loc2_;
               _SafeStr_5104[_loc2_] = _loc4_;
               handleNewOwnedHabbicon(_loc2_);
            }
            else
            {
               _loc5_ = _loc4_.habbiconState;
            }
            _loc4_.habbiconState = _loc6_;
            if(isClaimedRewardTransition(_loc5_,_loc6_))
            {
               handleNewOwnedHabbicon(_loc2_);
            }
         }
         else
         {
            delete _SafeStr_5104[_loc2_];
         }
         updateCachedShopItemState(_loc2_,_loc6_,null);
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_habbicon_status_changed",_loc2_));
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_owned_habbicons_updated",_loc2_));
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_shop_data_updated",_loc2_));
      }
      
      private function onHabbiconShopData(param1:_SafeCls_3936) : void
      {
         var _loc8_:_SafeCls_3291 = null;
         var _loc2_:Array = null;
         var _loc5_:_SafeCls_2626 = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc3_:_SafeCls_4183 = param1.getParser();
         var _loc4_:Array = _loc3_.collections;
         _SafeStr_6260 = new Dictionary();
         _SafeStr_5558 = new Dictionary();
         _SafeStr_6004 = new Vector.<_SafeCls_3291>(0);
         _loc6_ = 0;
         while(_loc6_ < _loc4_.length)
         {
            _loc8_ = _loc4_[_loc6_] as _SafeCls_3291;
            if(_loc8_ != null)
            {
               _SafeStr_6260[_loc8_.collectionId] = _loc8_;
               _SafeStr_6004.push(_loc8_);
               _loc2_ = _loc8_.habbicons;
               if(_loc2_ != null)
               {
                  _loc7_ = 0;
                  while(_loc7_ < _loc2_.length)
                  {
                     _loc5_ = _loc2_[_loc7_] as _SafeCls_2626;
                     if(_loc5_ != null)
                     {
                        _SafeStr_5558[_loc5_.habbiconId] = _loc5_;
                     }
                     _loc7_++;
                  }
               }
            }
            _loc6_++;
         }
         _SafeStr_8406 = true;
         _SafeStr_7555 = false;
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_shop_data_updated"));
      }
      
      private function onHabbiconInfo(param1:_SafeCls_3969) : void
      {
         var _loc2_:_SafeCls_4081 = param1.getParser();
         var _loc3_:_SafeCls_2626 = _loc2_.habbicon as _SafeCls_2626;
         if(_loc3_ == null)
         {
            return;
         }
         _SafeStr_5558[_loc3_.habbiconId] = _loc3_;
         updateCachedShopItemState(_loc3_.habbiconId,_loc3_.state,_loc3_);
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_shop_data_updated",_loc3_.habbiconId,_loc3_.collectionId));
      }
      
      private function onRoomUseHabbicon(param1:_SafeCls_2836) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         var _loc2_:_SafeCls_4246 = param1.getParser();
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_room_use_habbicon",_loc2_.habbiconId,0,_loc2_.roomIndex));
      }
      
      private function onPurchaseOk(param1:_SafeCls_2040) : void
      {
         if(!_pendingPurchaseRefresh)
         {
            return;
         }
         _pendingPurchaseRefresh = false;
         closeHabbiconPurchaseConfirmation();
         getShopData(true);
      }
      
      private function onPurchaseFailed(param1:IMessageEvent) : void
      {
         if(!_pendingPurchaseRefresh)
         {
            return;
         }
         _pendingPurchaseRefresh = false;
         if(_SafeStr_5190 != null)
         {
            _SafeStr_5190.purchaseFailed();
         }
      }
      
      private function onHabbiconAssetsLoaded(param1:Event) : void
      {
         if(!habbiconsEnabled())
         {
            return;
         }
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_owned_habbicons_updated"));
         _SafeStr_4887.dispatchEvent(new HabbiconControllerEvent("hce_shop_data_updated"));
      }
      
      private function handleNewOwnedHabbicon(param1:int) : void
      {
         if(_inventory != null && _inventory.unseenItemTracker != null)
         {
            _inventory.unseenItemTracker.setUnseenItem(8,param1);
         }
         showNewHabbiconNotification(param1);
      }
      
      private function showNewHabbiconNotification(param1:int) : void
      {
         if(_notifications == null || _localizationManager == null)
         {
            return;
         }
         var _loc3_:String = resolveHabbiconDisplayName(param1);
         _localizationManager.registerParameter("notification.new.habbicon","habbicon_name",_loc3_);
         var _loc2_:String = _localizationManager.getLocalization("notification.new.habbicon");
         _notifications.addItemWithBitmap(_loc2_,"habbicon_received",createHabbiconNotificationIcon(param1),"habbicons/open");
      }
      
      private function resolveHabbiconDisplayName(param1:int) : String
      {
         var _loc2_:String = HabbiconAssetManager.getHabbiconNameKey(param1);
         if(_loc2_ != null && _loc2_.length > 0)
         {
            return _localizationManager.getLocalization("habbicon_" + _loc2_ + "_name",_loc2_);
         }
         return param1.toString();
      }
      
      private function createHabbiconNotificationIcon(param1:int) : BitmapData
      {
         var _loc2_:BitmapData = HabbiconAssetManager.getPreviewBitmap(param1,false);
         return _loc2_ != null ? _loc2_.clone() : null;
      }
      
      private function habbiconsEnabled() : Boolean
      {
         return _configurationManager != null && Boolean(_configurationManager.getBoolean("habbicons.enabled"));
      }
      
      private function updateCachedShopItemState(param1:int, param2:int, param3:_SafeCls_2626 = null) : void
      {
         var _loc5_:int = 0;
         var _loc4_:_SafeCls_2626 = null;
         if(updateCachedRewardState(param1,param2))
         {
            return;
         }
         if(param3 != null)
         {
            _SafeStr_5558[param1] = param3;
         }
         else
         {
            param3 = _SafeStr_5558[param1] as _SafeCls_2626;
            if(param3 == null)
            {
               return;
            }
         }
         param3.state = param2;
         var _loc6_:_SafeCls_3291 = _SafeStr_6260[param3.collectionId] as _SafeCls_3291;
         if(_loc6_ == null || _loc6_.habbicons == null)
         {
            return;
         }
         _loc5_ = 0;
         while(_loc5_ < _loc6_.habbicons.length)
         {
            _loc4_ = _loc6_.habbicons[_loc5_] as _SafeCls_2626;
            if(!(_loc4_ == null || _loc4_.habbiconId != param1))
            {
               _loc6_.habbicons[_loc5_] = param3;
               break;
            }
            _loc5_++;
         }
         _loc6_.completed = isCollectionCompleted(_loc6_);
         if(_loc6_.completed)
         {
            markCollectionRewardClaimable(_loc6_);
         }
      }
      
      private function updateCachedRewardState(param1:int, param2:int) : Boolean
      {
         for each(var _loc3_ in _SafeStr_6004)
         {
            if(!(_loc3_ == null || _loc3_._SafeStr_5049 != param1))
            {
               _loc3_._SafeStr_7245 = param2;
               return true;
            }
         }
         return false;
      }
      
      private function markCollectionRewardClaimable(param1:_SafeCls_3291) : void
      {
         var _loc2_:_SafeCls_1919 = null;
         if(param1 == null || param1._SafeStr_5049 <= 0)
         {
            return;
         }
         if(param1._SafeStr_7245 == 2 || param1._SafeStr_7245 == 3)
         {
            return;
         }
         param1._SafeStr_7245 = 1;
         _loc2_ = _SafeStr_5104[param1._SafeStr_5049] as _SafeCls_1919;
         if(_loc2_ == null)
         {
            _loc2_ = new _SafeCls_1919();
            _loc2_.habbiconId = param1._SafeStr_5049;
            _SafeStr_5104[param1._SafeStr_5049] = _loc2_;
         }
         _loc2_.habbiconState = 1;
      }
      
      private function isStoredUserState(param1:int) : Boolean
      {
         return param1 == 1 || param1 == 2 || param1 == 3;
      }
      
      private function isClaimedRewardTransition(param1:int, param2:int) : Boolean
      {
         return param1 == 1 && (param2 == 2 || param2 == 3);
      }
      
      private function isCollectionCompleted(param1:_SafeCls_3291) : Boolean
      {
         var _loc2_:Array = null;
         var _loc3_:* = null;
         if(param1 == null || param1.habbicons == null || param1.habbicons.length == 0)
         {
            return false;
         }
         _loc2_ = param1.habbicons;
         for each(_loc3_ in _loc2_)
         {
            if(_loc3_ == null || !isStoredUserState(_loc3_.state))
            {
               return false;
            }
         }
         return true;
      }
      
      private function setRecentHabbiconIds(param1:Array) : void
      {
         _SafeStr_5260 = [];
         if(param1 == null)
         {
            return;
         }
         for each(var _loc2_ in param1)
         {
            _SafeStr_5260.push(_loc2_);
         }
      }
      
      private function addRecentHabbiconId(param1:int) : void
      {
         if(param1 <= 0)
         {
            return;
         }
         var _loc2_:int = _SafeStr_5260.indexOf(param1);
         if(_loc2_ >= 0)
         {
            _SafeStr_5260.splice(_loc2_,1);
         }
         _SafeStr_5260.unshift(param1);
         if(_SafeStr_5260.length > 10)
         {
            _SafeStr_5260.length = 10;
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            removeMessageEvent(_loc1_);
         }
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         closeHabbiconPurchaseConfirmation();
         HabbiconAssetManager.removeEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
         _messageEvents = null;
         _SafeStr_4887 = null;
         _SafeStr_5104 = null;
         _SafeStr_5260 = null;
         _SafeStr_6260 = null;
         _SafeStr_5558 = null;
         _SafeStr_6004 = null;
         _communicationManager = null;
         _configurationManager = null;
         _localizationManager = null;
         _windowManager = null;
         super.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_180 = "_-B2P"
 * @identifier _SafeCls_482 = "_-d7"
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_1815 = "_-P1V"
 * @identifier _SafeCls_1919 = "_-I1q"
 * @identifier _SafeCls_2040 = "_-P1J"
 * @identifier _SafeCls_2266 = "_-AA"
 * @identifier _SafeCls_2304 = "_-418"
 * @identifier _SafeCls_2394 = "_-m1m"
 * @identifier _SafeCls_2626 = "_-X1z"
 * @identifier _SafeCls_2718 = "_-32v"
 * @identifier _SafeCls_2836 = "_-w19"
 * @identifier _SafeCls_2848 = "_-P2k"
 * @identifier _SafeCls_3291 = "_-G2X"
 * @identifier _SafeCls_3471 = "_-S1f"
 * @identifier _SafeCls_3482 = "_-T1E"
 * @identifier _SafeCls_3640 = "_-G1Q"
 * @identifier _SafeCls_3712 = "_-C2B"
 * @identifier _SafeCls_3736 = "_-m1x"
 * @identifier _SafeCls_3805 = "_-R1B"
 * @identifier _SafeCls_3936 = "_-T1f"
 * @identifier _SafeCls_3969 = "_-Mp"
 * @identifier _SafeCls_4081 = "_-Eo"
 * @identifier _SafeCls_4183 = "_-b1g"
 * @identifier _SafeCls_4246 = "_-Z2J"
 * @identifier _SafeCls_4256 = "_-v1I"
 * @identifier _SafeCls_4372 = "_-D2B"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafePkg_2102 = "_-Us"
 * @identifier _SafePkg_2395 = "_-R1L"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4887 = "_-02C"
 * @identifier _SafeStr_5049 = "_-Ev"
 * @identifier _SafeStr_5104 = "_-Y6"
 * @identifier _SafeStr_5190 = "_-72j"
 * @identifier _SafeStr_5260 = "_-84"
 * @identifier _SafeStr_5558 = "_-up"
 * @identifier _SafeStr_6004 = "_-Y21"
 * @identifier _SafeStr_6260 = "_-227"
 * @identifier _SafeStr_7245 = "_-SP"
 * @identifier _SafeStr_7555 = "_-53"
 * @identifier _SafeStr_8406 = "_-E2X"
 * @identifier _SafeStr_10242 = "_-H1s"
 */
