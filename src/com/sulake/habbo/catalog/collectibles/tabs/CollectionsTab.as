package com.sulake.habbo.catalog.collectibles.tabs
{
   import _SafePkg_2127._SafeCls_3925;
   import _SafePkg_2127._SafeCls_3743;
   import _SafePkg_2127._SafeCls_3090;
   import _SafePkg_1741._SafeCls_3378;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.catalog.collectibles.renderer.collections.CollectionsNavigationNodeRenderer;
   import com.sulake.habbo.catalog.collectibles.tabs.subviews.CollectionView;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4484;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4342;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4301;
   
   public class CollectionsTab implements _SafeCls_64
   {
      
      public static var BG_STAR_ROTATE_SPEED:Number = 20;
      
      public static var _SafeStr_7248:Number = 90;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5556:CollectiblesView;
      
      private var _SafeStr_4729:CollectiblesController;
      
      private var _SafeStr_4649:_SafeCls_1828;
      
      private var _navigationList:IItemListWindow;
      
      private var _renderableItems:Vector.<CollectionsNavigationNodeRenderer>;
      
      private var _SafeStr_9551:_SafeCls_1728;
      
      private var _SafeStr_7599:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_5202:CollectionsNavigationNodeRenderer;
      
      private var _SafeStr_5458:CollectionView;
      
      private var _SafeStr_6510:IStaticBitmapWrapperWindow;
      
      private var _loadingIcon:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_5861:Boolean;
      
      private var _SafeStr_9580:_SafeCls_1828;
      
      private var _SafeStr_9412:_SafeCls_1828;
      
      private var _ignoreWalletSelectionEvents:Boolean;
      
      private var _SafeStr_6856:Array = [];
      
      public function CollectionsTab(param1:CollectiblesView, param2:CollectiblesController)
      {
         super();
         _SafeStr_5556 = param1;
         _SafeStr_4729 = param2;
         _SafeStr_4649 = _SafeCls_1828(_SafeStr_5556.window.findChildByName("collectionsContainer"));
         _navigationList = IItemListWindow(_SafeStr_4649.findChildByName("navigationList"));
         _SafeStr_9551 = _navigationList.removeListItem(_navigationList.getListItemByName("item_template"));
         _renderableItems = new Vector.<CollectionsNavigationNodeRenderer>();
         var _loc3_:IItemGridWindow = _SafeStr_4649.findChildByName("itemgrid_collection") as IItemGridWindow;
         _SafeStr_9580 = _loc3_.getGridItemAt(0) as _SafeCls_1828;
         _loc3_.removeGridItems();
         var _loc4_:IItemListWindow = _SafeStr_4649.findChildByName("product_info_list") as IItemListWindow;
         _SafeStr_9412 = _loc4_.getListItemAt(0) as _SafeCls_1828;
         _loc4_.removeListItems();
         setReady(false);
         addMessageEvents();
         if(_SafeStr_5556.walletAddresses)
         {
            initializeWallets(_SafeStr_5556.walletAddresses);
         }
         walletSelection.addEventListener("WE_SELECTED",onWalletSelectAction);
         populateSortOptions();
         sortSelection.addEventListener("WE_SELECTED",onSortSelectAction);
         searchInput.addEventListener("WE_CHANGE",onFilterChangeAction);
         clearSearchButton.addEventListener("WME_CLICK",onClearSearchAction);
         _SafeStr_6510 = IStaticBitmapWrapperWindow(_SafeStr_4649.findChildByName("bg_star"));
         _loadingIcon = IStaticBitmapWrapperWindow(_SafeStr_4649.findChildByName("loading_icon"));
         controller.registerUpdateReceiver(this,1);
      }
      
      private static function sortCollectionsByBonus(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc3_:Array = [];
         var _loc5_:Array = [];
         for each(var _loc4_ in param1)
         {
            if(_loc4_.canClaimBonus)
            {
               _loc2_.push(_loc4_);
            }
            else if(_loc4_.hasBonusItem && !_loc4_.isBonusSnapshotPassed())
            {
               _loc3_.push(_loc4_);
            }
            else
            {
               _loc5_.push(_loc4_);
            }
         }
         return _loc2_.concat(_loc3_,_loc5_);
      }
      
      private function addMessageEvents() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_3743(onNftCollectionsMessage));
         _messageEvents.push(new _SafeCls_3925(onBonusClaimResult));
         _messageEvents.push(new _SafeCls_3090(onRewardClaimResult));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4729.addMessageEvent(_loc1_);
         }
      }
      
      public function onWalletsAddressesUpdated(param1:Array) : void
      {
         initializeWallets(param1);
      }
      
      private function initializeWallets(param1:Array) : void
      {
         if(param1.length == 0)
         {
            walletSelection.color = 13421772;
            walletSelection.disable();
            return;
         }
         walletSelection.color = 16777215;
         walletSelection.enable();
         var _loc3_:Array = [];
         for each(var _loc2_ in param1)
         {
            _loc3_.push(_loc2_ == _SafeStr_5556.stardustWallet ? "Collector Wallet" : _loc2_);
         }
         walletSelection.populate(_loc3_);
      }
      
      private function populateSortOptions() : void
      {
         var _loc1_:Array = [];
         _loc1_.push(controller.localizationManager.getLocalization("collectibles.sort.default","Default"));
         _loc1_.push(controller.localizationManager.getLocalization("collectibles.sort.progress","Progress"));
         _loc1_.push(controller.localizationManager.getLocalization("collectibles.sort.score","Score"));
         sortSelection.populate(_loc1_);
      }
      
      private function onSortSelectAction(param1:_SafeCls_1884) : void
      {
         var _loc2_:CollectionsNavigationNodeRenderer = null;
         clearNavigationList();
         var _loc3_:Array = [];
         if(sortSelection.selection == 1)
         {
            _loc3_ = sortCollectionsByProgress(_SafeStr_6856);
         }
         else if(sortSelection.selection == 2)
         {
            _loc3_ = sortCollectionsByScore(_SafeStr_6856);
         }
         else
         {
            _loc3_ = sortCollectionsByBonus(_SafeStr_6856);
         }
         for each(var _loc4_ in _loc3_)
         {
            _loc2_ = new CollectionsNavigationNodeRenderer(this,_loc4_);
            _navigationList.addListItem(_loc2_.window);
            _renderableItems.push(_loc2_);
         }
         filterSearchResults();
      }
      
      private function onFilterChangeAction(param1:_SafeCls_1884) : void
      {
         filterSearchResults();
      }
      
      private function filterSearchResults() : void
      {
         var _loc2_:String = null;
         _navigationList.autoArrangeItems = false;
         for each(var _loc1_ in _renderableItems)
         {
            if(searchInput.text.length > 0)
            {
               _loc2_ = _loc1_.nftCollection.collectionName.toLowerCase();
               if(_loc2_.indexOf(searchInput.text) == -1)
               {
                  _loc1_.window.visible = false;
               }
               else
               {
                  _loc1_.window.visible = true;
               }
            }
            else
            {
               _loc1_.window.visible = true;
            }
         }
         _navigationList.autoArrangeItems = true;
         var _loc3_:Boolean = searchInput.text.length > 0;
         setSearchState(_loc3_);
      }
      
      private function setSearchState(param1:Boolean) : void
      {
         searchIcon.visible = param1;
         searchPlaceholder.visible = !param1;
      }
      
      private function onClearSearchAction(param1:WindowMouseEvent) : void
      {
         searchInput.text = "";
         filterSearchResults();
      }
      
      private function onWalletSelectAction(param1:_SafeCls_1884) : void
      {
         if(!_ignoreWalletSelectionEvents)
         {
            _SafeStr_5556.setActiveWalletIndex(walletSelection.selection);
         }
      }
      
      public function set activeWallet(param1:String) : void
      {
         var _loc3_:int = _SafeStr_5556.walletAddresses.indexOf(param1);
         if(_loc3_ == -1 && param1 != null)
         {
            _SafeCls_51.log("selected an unavailable wallet");
            return;
         }
         _ignoreWalletSelectionEvents = true;
         walletSelection.selection = _loc3_;
         _ignoreWalletSelectionEvents = false;
         setReady(false);
         requestCollections(param1);
         var _loc2_:String = walletSelection.enumerateSelection()[_loc3_];
         if(_loc2_ && _loc2_.length > 19)
         {
            walletSelection.caption = _loc2_.substring(0,19) + "...";
         }
      }
      
      private function onNftCollectionsMessage(param1:_SafeCls_3743) : void
      {
         if(!_SafeStr_7599 || _navigationList.numListItems != 0)
         {
            return;
         }
         _SafeStr_7599 = false;
         var _loc2_:Array = param1.getParser().nftCollections;
         _SafeStr_6856 = _loc2_;
         sortSelection.selection = 0;
         if(_renderableItems.length > 0)
         {
            activateCollection(_renderableItems[0]);
         }
         setReady(true);
         collectionContainer.visible = _renderableItems.length > 0;
      }
      
      private function sortCollectionsByScore(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc4_:Array = [];
         for each(var _loc3_ in param1)
         {
            if(_loc3_.collectionScore > 0)
            {
               _loc2_.push(_loc3_);
            }
            else
            {
               _loc4_.push(_loc3_);
            }
         }
         _loc2_.sort(compareByScore);
         return _loc2_.concat(_loc4_);
      }
      
      private function sortCollectionsByProgress(param1:Array) : Array
      {
         var _loc2_:Array = [];
         var _loc4_:Array = [];
         for each(var _loc3_ in param1)
         {
            if(_loc3_.progressPercentage > 0)
            {
               _loc2_.push(_loc3_);
            }
            else
            {
               _loc4_.push(_loc3_);
            }
         }
         _loc2_.sort(compareByProgress);
         return _loc2_.concat(_loc4_);
      }
      
      private function compareByProgress(param1:_SafeCls_4484, param2:_SafeCls_4484) : int
      {
         if(param1.progressPercentage >= param2.progressPercentage)
         {
            return -1;
         }
         if(param1.progressPercentage < param2.progressPercentage)
         {
            return 1;
         }
         return 0;
      }
      
      private function compareByScore(param1:_SafeCls_4484, param2:_SafeCls_4484) : int
      {
         if(param1.collectionScore >= param2.collectionScore)
         {
            return -1;
         }
         if(param1.collectionScore < param2.collectionScore)
         {
            return 1;
         }
         return 0;
      }
      
      private function sendClaimNotification(param1:Boolean) : void
      {
         controller.catalog.events.dispatchEvent(new CatalogEvent(param1 ? "COLLECTIBLE_CLAIM_SUCCESS" : "COLLECTIBLES_CLAIM_FAIL"));
      }
      
      public function sendClaimWaitNotification() : void
      {
         controller.catalog.events.dispatchEvent(new CatalogEvent("COLLECTIBLE_CLAIM_WAIT"));
      }
      
      private function onBonusClaimResult(param1:_SafeCls_3925) : void
      {
         var _loc2_:_SafeCls_4342 = param1.getParser();
         sendClaimNotification(_loc2_.success);
         if(_SafeStr_5556.activeWallet != _loc2_.walletAddress)
         {
            return;
         }
         var _loc3_:_SafeCls_4484 = getCollectionById(_loc2_.collectionId);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.claimBonusFinished(_loc2_.success);
         if(_SafeStr_5458 != null && _SafeStr_5458.nftCollection.collectionId == _loc2_.collectionId)
         {
            _SafeStr_5458.claimingFinished(true,_loc2_.success);
         }
      }
      
      private function onRewardClaimResult(param1:_SafeCls_3090) : void
      {
         var _loc2_:_SafeCls_4301 = param1.getParser();
         sendClaimNotification(_loc2_.success);
         if(_SafeStr_5556.activeWallet != _loc2_.walletAddress)
         {
            return;
         }
         var _loc3_:_SafeCls_4484 = getCollectionById(_loc2_.collectionId);
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.claimRewardFinished(_loc2_.success);
         if(_SafeStr_5458 != null && _SafeStr_5458.nftCollection.collectionId == _loc2_.collectionId)
         {
            _SafeStr_5458.claimingFinished(true,_loc2_.success);
         }
      }
      
      private function getCollectionById(param1:String) : _SafeCls_4484
      {
         var _loc3_:_SafeCls_4484 = null;
         if(_renderableItems == null)
         {
            return null;
         }
         for each(var _loc2_ in _renderableItems)
         {
            _loc3_ = _loc2_.nftCollection;
            if(_loc3_.collectionId == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      private function setReady(param1:Boolean) : void
      {
         loadedContainer.visible = param1;
         loadingContainer.visible = !param1;
         _SafeStr_5861 = param1;
      }
      
      private function requestCollections(param1:String) : void
      {
         clearNavigationList();
         _SafeStr_7599 = true;
         _SafeStr_4729.send(new _SafeCls_3378(param1 == null ? "" : param1));
      }
      
      public function get navigationItemTemplate() : _SafeCls_1728
      {
         return _SafeStr_9551;
      }
      
      public function activateCollection(param1:CollectionsNavigationNodeRenderer) : void
      {
         if(_SafeStr_5202 == param1)
         {
            return;
         }
         if(_SafeStr_5202 != null)
         {
            _SafeStr_5202.deactivate();
         }
         if(_SafeStr_5458 != null)
         {
            _SafeStr_5458.dispose();
         }
         _SafeStr_5202 = param1;
         _SafeStr_5458 = new CollectionView(this,collectionContainer,_SafeStr_5202.nftCollection);
         _SafeStr_5202.activate();
      }
      
      private function get collectionContainer() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("collection_content") as _SafeCls_1828;
      }
      
      private function get loadingContainer() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("loading_contents") as _SafeCls_1828;
      }
      
      private function get loadedContainer() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("loaded_content") as _SafeCls_1828;
      }
      
      private function clearNavigationList() : void
      {
         _SafeStr_5202 = null;
         _navigationList.removeListItems();
         for each(var _loc1_ in _renderableItems)
         {
            _loc1_.dispose();
         }
         _renderableItems.length = 0;
      }
      
      private function removeMessageEvents() : void
      {
         if(!_SafeStr_4729 || !_messageEvents)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4729.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         controller.removeUpdateReceiver(this);
         clearNavigationList();
         removeMessageEvents();
         if(_SafeStr_5202 != null)
         {
            _SafeStr_5202.dispose();
            _SafeStr_5202 = null;
         }
      }
      
      public function get controller() : CollectiblesController
      {
         return _SafeStr_4729;
      }
      
      public function get activeWallet() : String
      {
         return _SafeStr_5556.activeWallet;
      }
      
      public function get gridItemTemplate() : _SafeCls_1828
      {
         return _SafeStr_9580;
      }
      
      public function get productInfoEntryTemplate() : _SafeCls_1828
      {
         return _SafeStr_9412;
      }
      
      private function get walletSelection() : _SafeCls_2308
      {
         return _SafeStr_4649.findChildByName("wallet_selection") as _SafeCls_2308;
      }
      
      private function get sortSelection() : _SafeCls_2308
      {
         return _SafeStr_4649.findChildByName("sort_selection") as _SafeCls_2308;
      }
      
      private function get searchInput() : ITextFieldWindow
      {
         return _SafeStr_4649.findChildByName("search_input") as ITextFieldWindow;
      }
      
      private function get searchPlaceholder() : _SafeCls_1728
      {
         return _SafeStr_4649.findChildByName("search_placeholder") as _SafeCls_1728;
      }
      
      private function get searchIcon() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_4649.findChildByName("search_icon") as IStaticBitmapWrapperWindow;
      }
      
      private function get clearSearchButton() : _SafeCls_2013
      {
         return _SafeStr_4649.findChildByName("search_clear_button") as _SafeCls_2013;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:Number = NaN;
         _loc2_ = NaN;
         if(_SafeStr_5861)
         {
            _loc2_ = BG_STAR_ROTATE_SPEED * (param1 / 1000);
            _SafeStr_6510.rotation += _loc2_;
            _SafeStr_6510.rotation %= 360;
            _SafeStr_6510.invalidate();
            if(_SafeStr_5458 != null)
            {
               _SafeStr_5458.updateBonusProgressBar(false,param1);
            }
         }
         else
         {
            _loc2_ = _SafeStr_7248 * (param1 / 1000);
            _loadingIcon.rotation += _loc2_;
            _loadingIcon.rotation %= 360;
            _loadingIcon.invalidate();
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_3090 = "_-ko"
 * @identifier _SafeCls_3378 = "_-sX"
 * @identifier _SafeCls_3743 = "_-V1"
 * @identifier _SafeCls_3925 = "_-PX"
 * @identifier _SafeCls_4301 = "_-T2s"
 * @identifier _SafeCls_4342 = "_-R2D"
 * @identifier _SafeCls_4484 = "_-81z"
 * @identifier _SafePkg_1741 = "_-p1t"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4649 = "_-v1k"
 * @identifier _SafeStr_4729 = "_-ID"
 * @identifier _SafeStr_5202 = "_-r1p"
 * @identifier _SafeStr_5458 = "_-H2h"
 * @identifier _SafeStr_5556 = "_-M2Z"
 * @identifier _SafeStr_5861 = "_-dX"
 * @identifier _SafeStr_6510 = "_-qH"
 * @identifier _SafeStr_6856 = "_-PL"
 * @identifier _SafeStr_7248 = "_-r1d"
 * @identifier _SafeStr_7599 = "_-H1G"
 * @identifier _SafeStr_9412 = "_-D2U"
 * @identifier _SafeStr_9551 = "_-V1X"
 * @identifier _SafeStr_9580 = "_-R1z"
 */
