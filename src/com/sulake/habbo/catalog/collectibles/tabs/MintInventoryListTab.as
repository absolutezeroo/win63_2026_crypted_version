package com.sulake.habbo.catalog.collectibles.tabs
{
   import _SafePkg_2127._SafeCls_3257;
   import _SafePkg_2127._SafeCls_3101;
   import _SafePkg_2127._SafeCls_3362;
   import _SafePkg_2127._SafeCls_2669;
   import _SafePkg_2127._SafeCls_3160;
   import _SafePkg_1741._SafeCls_3740;
   import _SafePkg_1741._SafeCls_2815;
   import _SafePkg_1741._SafeCls_3908;
   import _SafePkg_1741._SafeCls_3590;
   import _SafePkg_1741._SafeCls_3456;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.catalog.collectibles.renderer.MintInventoryItemRenderer;
   import com.sulake.habbo.catalog.collectibles.renderer.model.MintableItemWrapper;
   import com.sulake.habbo.catalog.collectibles.tabs.subviews.CollectibleProductPreviewer;
   import com.sulake.habbo.catalog.event.CatalogEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2904;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4129;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4500;
   import com.sulake.habbo.inventory._SafeCls_588;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.utils.HabboWebTools;
   
   public class MintInventoryListTab implements _SafeCls_64
   {
      
      private static var PROGRESS_BAR_UPDATE_THRESHOLD:int = 1000;
      
      private var _disposed:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_6905:IItemGridWindow;
      
      private var _SafeStr_5556:CollectiblesView;
      
      private var _SafeStr_4649:_SafeCls_1828;
      
      private var _SafeStr_4729:CollectiblesController;
      
      private var _SafeStr_8774:_SafeCls_1828;
      
      private var _SafeStr_7820:Boolean;
      
      private var _SafeStr_7988:Boolean;
      
      private var _SafeStr_8252:Boolean;
      
      private var _SafeStr_8181:Boolean;
      
      private var _SafeStr_8230:Boolean;
      
      private var _SafeStr_5861:Boolean;
      
      private var _SafeStr_8618:int;
      
      private var _productItems:Vector.<_SafeCls_4500>;
      
      private var _SafeStr_9469:Boolean;
      
      private var _tokenOffers:Vector.<_SafeCls_2904>;
      
      private var _SafeStr_8141:Boolean;
      
      private var _SafeStr_4690:MintInventoryItemRenderer;
      
      private var _SafeStr_6819:CollectibleProductPreviewer;
      
      private var _SafeStr_6510:IStaticBitmapWrapperWindow;
      
      private var _loadingIcon:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_7449:Number;
      
      private var _items:Vector.<MintInventoryItemRenderer>;
      
      private var _SafeStr_8036:Boolean;
      
      public function MintInventoryListTab(param1:CollectiblesView, param2:CollectiblesController)
      {
         super();
         _SafeStr_5556 = param1;
         _SafeStr_4729 = param2;
         _items = new Vector.<MintInventoryItemRenderer>(0);
         _SafeStr_4649 = _SafeStr_5556.window.findChildByName("mintingContainer") as _SafeCls_1828;
         _SafeStr_6905 = _SafeStr_4649.findChildByName("itemgrid_inventory") as IItemGridWindow;
         _SafeStr_8774 = _SafeStr_6905.getGridItemAt(0) as _SafeCls_1828;
         _SafeStr_6905.removeGridItem(_SafeStr_8774);
         _SafeStr_6510 = IStaticBitmapWrapperWindow(_SafeStr_4649.findChildByName("bg_star"));
         _loadingIcon = IStaticBitmapWrapperWindow(_SafeStr_4649.findChildByName("loading_icon"));
         _SafeStr_6819 = new CollectibleProductPreviewer(productPreviewBitmap,null,null,null,avatarImageWidget,placeholderImage);
         _SafeStr_6819.setPlaceholder();
         addMessageEvents();
         initializeData();
         updateReadyState(false);
         param2.registerUpdateReceiver(this,1);
         createWalletButton.addEventListener("WME_CLICK",onClickCreateWallet);
         moreInfoButton.addEventListener("WME_CLICK",onClickMoreInfo);
         stampsPurchaseDropdown.addEventListener("WE_SELECTED",onSelectTokenOffer);
         stampBuyButton.addEventListener("WME_CLICK",onBuyStampsClicked);
         collectButton.addEventListener("WME_CLICK",onCollectClicked);
      }
      
      private function addMessageEvents() : void
      {
         if(!_SafeStr_4729)
         {
            return;
         }
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_3101(onCollectibleMintTokensMessage));
         _messageEvents.push(new _SafeCls_2669(onCollectibleMintingEnabledMessage));
         _messageEvents.push(new _SafeCls_3257(onCollectableMintableItemTypesMessage));
         _messageEvents.push(new _SafeCls_3362(onMintTokenOffersMessage));
         _messageEvents.push(new _SafeCls_3160(onMintItemResult));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4729.addMessageEvent(_loc1_);
         }
      }
      
      private function updateReadyState(param1:Boolean) : void
      {
         var _loc2_:Boolean = !_SafeStr_8181 && !_SafeStr_8230 && !_SafeStr_7988 && !_SafeStr_8252 && !_SafeStr_7820;
         if(_loc2_)
         {
            if(!_SafeStr_5861 && !_SafeStr_8036)
            {
               populateItems(_productItems);
            }
            else if(param1)
            {
               reloadPreview();
            }
         }
         _SafeStr_5861 = _loc2_;
         loadedContainer.visible = _SafeStr_5861;
         loadingContainer.visible = !_SafeStr_5861;
      }
      
      private function onCollectibleMintTokensMessage(param1:_SafeCls_3101) : void
      {
         _SafeStr_7820 = false;
         _SafeStr_8618 = param1.getParser().totalTokens;
         mintTokenBalanceText.caption = String(_SafeStr_8618);
         updateReadyState(true);
      }
      
      private function onCollectibleMintingEnabledMessage(param1:_SafeCls_2669) : void
      {
         _SafeStr_8252 = false;
         _SafeStr_9469 = param1.getParser().enabled;
         updateReadyState(true);
      }
      
      public function set activeWallet(param1:String) : void
      {
         _SafeStr_8181 = false;
         if(param1 != null)
         {
            _SafeStr_7820 = true;
            _SafeStr_4729.send(new _SafeCls_3908(param1));
         }
         updateReadyState(true);
         stampPurchasingContainer.visible = param1 != null;
         noWalletContainer.visible = param1 == null;
      }
      
      private function onCollectableMintableItemTypesMessage(param1:_SafeCls_3257) : void
      {
         _SafeStr_7988 = false;
         _productItems = param1.getParser().collectibleProductItems;
         updateReadyState(true);
      }
      
      private function onMintTokenOffersMessage(param1:_SafeCls_3362) : void
      {
         _tokenOffers = param1.getParser().tokenOffers;
         var _loc3_:Vector.<String> = new Vector.<String>();
         for each(var _loc2_ in _tokenOffers)
         {
            _loc3_.push(_loc2_.amountTokens);
         }
         stampsPurchaseDropdown.populateWithVector(_loc3_);
         if(_loc3_.length > 0)
         {
            stampsPurchaseDropdown.selection = 0;
            onSelectTokenOffer(null);
         }
      }
      
      private function onSelectTokenOffer(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_2904 = selectedTokenOffer;
         silverCost.caption = String(_loc2_.silverPrice);
         if(_loc2_.silverPrice <= _SafeStr_4729.catalog.getPurse().silverBalance)
         {
            stampBuyButton.enable();
         }
         else
         {
            stampBuyButton.disable();
         }
      }
      
      private function get selectedTokenOffer() : _SafeCls_2904
      {
         var _loc1_:int = stampsPurchaseDropdown.selection;
         if(_loc1_ < 0 || _loc1_ >= _tokenOffers.length)
         {
            return null;
         }
         return _tokenOffers[_loc1_];
      }
      
      private function onBuyStampsClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_2904 = selectedTokenOffer;
         var _loc3_:String = _SafeStr_5556.activeWallet;
         if(_loc2_ == null || _loc3_ == null)
         {
            return;
         }
         var _loc4_:MintTokenPurchaseOffer = new MintTokenPurchaseOffer(_loc2_);
         HabboCatalog(_SafeStr_4729.catalog).showPurchaseConfirmation(_loc4_,-1,_loc3_);
      }
      
      public function onInventoryInitialize(param1:String) : void
      {
         if(param1 != "furni")
         {
            return;
         }
         _SafeStr_8230 = false;
         updateReadyState(true);
      }
      
      public function amountChangedForItem(param1:String, param2:int, param3:Boolean) : void
      {
         var _loc5_:_SafeCls_4500 = null;
         var _loc6_:Boolean = false;
         var _loc7_:Array = null;
         if(param1 != "furni")
         {
            return;
         }
         if(_SafeStr_5861 && _items != null && _items.length > 0)
         {
            for each(var _loc4_ in _items)
            {
               _loc5_ = _loc4_.item;
               _loc6_ = _loc5_.itemType == "i" && param3 || _loc5_.itemType == "s" && !param3;
               if(_loc6_ && _loc5_.itemTypeId == param2)
               {
                  _loc7_ = getIdsInInventory(_loc5_);
                  (_loc4_.renderableItem as MintableItemWrapper).amount = _loc7_.length;
                  _loc4_.updateVisuals();
                  if(_loc4_ == _SafeStr_4690)
                  {
                     reloadPreview();
                  }
                  return;
               }
            }
         }
      }
      
      private function initializeData() : void
      {
         _SafeStr_7988 = true;
         _SafeStr_4729.send(new _SafeCls_3456());
         _SafeStr_8252 = true;
         _SafeStr_4729.send(new _SafeCls_3590());
         if(!_SafeStr_4729.inventory.checkCategoryInitilization("furni"))
         {
            _SafeStr_8230 = true;
         }
         _SafeStr_8181 = true;
         if(_SafeStr_5556.walletsLoaded())
         {
            activeWallet = _SafeStr_5556.activeWallet;
         }
         stampBuyButton.disable();
         _SafeStr_4729.send(new _SafeCls_2815());
      }
      
      public function populateItems(param1:Vector.<_SafeCls_4500>) : void
      {
         var _loc4_:_SafeCls_1828 = null;
         var _loc3_:MintInventoryItemRenderer = null;
         for each(var _loc2_ in param1)
         {
            _loc4_ = _SafeStr_8774.clone() as _SafeCls_1828;
            _loc3_ = new MintInventoryItemRenderer(_SafeStr_4729,_loc2_,_loc4_,this,getIdsInInventory(_loc2_).length);
            _SafeStr_6905.addGridItem(_loc4_);
            _items.push(_loc3_);
         }
         _SafeStr_8036 = true;
         if(_items.length > 0)
         {
            _SafeStr_4690 = _items[0];
            _SafeStr_4690.activate();
            initMintItemPreview();
         }
         previewWindow.visible = _items.length > 0;
      }
      
      private function getIdsInInventory(param1:_SafeCls_4500) : Array
      {
         var _loc4_:String = param1.itemType;
         var _loc2_:Boolean = false;
         if(_loc4_ == "i")
         {
            _loc2_ = true;
         }
         else if(_loc4_ != "s")
         {
            return [];
         }
         var _loc5_:_SafeCls_588 = _SafeStr_4729.inventory;
         var _loc3_:Array = _loc5_.getNonRentedInventoryIds("furni",param1.itemTypeId,_loc2_);
         return _loc3_ == null ? [] : _loc3_;
      }
      
      public function selectItem(param1:MintInventoryItemRenderer) : void
      {
         if(_SafeStr_4690 != null)
         {
            _SafeStr_4690.deactivate();
            _SafeStr_4690 = null;
         }
         if(param1 != null)
         {
            _SafeStr_4690 = param1;
            _SafeStr_4690.activate();
            initMintItemPreview();
         }
         else
         {
            _SafeStr_4690 = null;
         }
      }
      
      private function reloadPreview() : void
      {
         initMintItemPreview();
      }
      
      private function initMintItemPreview() : void
      {
         if(_SafeStr_4690 == null)
         {
            return;
         }
         var _loc3_:MintInventoryItemRenderer = _SafeStr_4690;
         _SafeStr_6819.clearPreviewer();
         _SafeStr_4729.previewImage(_loc3_.renderableItem,_SafeStr_6819);
         productNameText.caption = _SafeStr_4729.getProductName(_loc3_.renderableItem);
         var _loc5_:IRenderableCollectibleItem = _loc3_.renderableItem;
         var _loc1_:_SafeCls_4500 = _loc3_.item;
         var _loc2_:Boolean = _SafeStr_5556.activeWallet == null;
         var _loc4_:Boolean = _loc5_.amount == 0;
         var _loc6_:Boolean = _SafeStr_8618 < _loc1_.price;
         var _loc7_:Boolean = isMintPeriodExpired();
         stampPricingText.caption = String(_loc1_.price);
         noFurniNotification.visible = _loc4_;
         if(_loc1_.regionLocked)
         {
            mintLockedText.caption = localization.getLocalization("shop.minting.region_locked");
            mintLockClosedImage.visible = true;
            mintLockOpenImage.visible = false;
         }
         else
         {
            mintLockedText.caption = localization.getLocalization("shop.minting.region_unlocked");
            mintLockClosedImage.visible = false;
            mintLockOpenImage.visible = true;
         }
         updateProgressBar(true);
         if(_loc2_ || _loc4_ || _loc6_ || _loc7_ || !_SafeStr_9469 || _SafeStr_8141)
         {
            collectButton.disable();
         }
         else
         {
            collectButton.enable();
         }
      }
      
      private function onCollectClicked(param1:WindowMouseEvent) : void
      {
         collectButton.disable();
         var _loc2_:_SafeCls_1786 = _SafeStr_4729.windowManager.confirm("${shop.minting.confirm.title}","${shop.minting.confirm.description}",0,onCollectConfirmDialogConfirm);
         _loc2_.titleBarColor = 2763306;
      }
      
      private function onCollectConfirmDialogConfirm(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         var _loc3_:String = null;
         var _loc4_:Array = null;
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _loc3_ = _SafeStr_5556.activeWallet;
            if(_SafeStr_4690 == null || _loc3_ == null)
            {
               return;
            }
            _loc4_ = getIdsInInventory(_SafeStr_4690.item);
            if(_loc4_.length == 0)
            {
               return;
            }
            _SafeStr_8141 = true;
            _SafeStr_4729.send(new _SafeCls_3740(_loc4_[0],_loc3_));
         }
         reloadPreview();
      }
      
      private function onMintItemResult(param1:_SafeCls_3160) : void
      {
         var _loc2_:Boolean = param1.getParser().mintResult == _SafeCls_4129._SafeStr_8683;
         _SafeStr_4729.catalog.events.dispatchEvent(new CatalogEvent(_loc2_ ? "COLLECTIBLES_MINT_SUCCESS" : "COLLECTIBLES_MINT_FAIL"));
         _SafeStr_8141 = false;
         reloadPreview();
      }
      
      public function updateProgressBar(param1:Boolean = true, param2:uint = 0) : void
      {
         var _loc6_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc4_:Boolean = false;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:String = null;
         _SafeStr_7449 += param2;
         var _loc9_:Boolean = param1 || _SafeStr_7449 >= PROGRESS_BAR_UPDATE_THRESHOLD;
         if(!_loc9_ || !_SafeStr_4690)
         {
            return;
         }
         _SafeStr_7449 = 0;
         var _loc5_:Number = _SafeStr_4690.item.startTime * 1000;
         var _loc8_:Number = _SafeStr_4690.item.endTime * 1000;
         if(_loc5_ > 0 && _loc8_ > 0)
         {
            _loc6_ = new Date().time;
            _loc10_ = Math.max(0,_loc8_ - _loc6_);
            _loc3_ = _loc8_ - _loc5_;
            _loc7_ = Math.min(1,_loc10_ / _loc3_);
            _loc4_ = _loc7_ <= 0;
            _loc7_ = Math.max(0,_loc7_);
            _loc11_ = int(completionProgressBarPadded.width);
            _loc12_ = _loc11_ * _loc7_;
            completionProgressBarTop.width = _loc12_;
            completionProgressBarBottom.width = _loc12_;
            if(!_loc4_)
            {
               _loc13_ = FriendlyTime.getFriendlyTime(localization,_loc10_ / 1000);
               completionProgressBarText.caption = localization.getLocalizationWithParams("shop.minting.time_left") + ": " + _loc13_;
            }
            else
            {
               completionProgressBarText.caption = localization.getLocalizationWithParams("shop.minting.time_ended");
               collectButton.disable();
            }
         }
      }
      
      private function isMintPeriodExpired() : Boolean
      {
         if(_SafeStr_4690 == null)
         {
            return true;
         }
         return _SafeStr_4690.item.endTime * 1000 < new Date().time;
      }
      
      private function get localization() : _SafeCls_85
      {
         return _SafeStr_4729.localizationManager;
      }
      
      private function onClickCreateWallet(param1:WindowMouseEvent) : void
      {
         HabboWebTools.openWebPageAndMinimizeClient(_SafeStr_4729.getProperty("nft.wallet.create.url"));
      }
      
      private function onClickMoreInfo(param1:WindowMouseEvent) : void
      {
         HabboWebTools.openWebPageAndMinimizeClient(_SafeStr_4729.getProperty("web.settings.wallet.relativeUrl"));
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
      
      public function clearItems() : void
      {
         if(_items)
         {
            for each(var _loc1_ in _items)
            {
               _loc1_.dispose();
            }
            _items.length = 0;
         }
         if(_SafeStr_6905)
         {
            _SafeStr_6905.destroyGridItems();
         }
         _SafeStr_8036 = false;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         clearItems();
         removeMessageEvents();
         _SafeStr_4729.removeUpdateReceiver(this);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:Number = NaN;
         _loc2_ = NaN;
         if(_SafeStr_5861)
         {
            _loc2_ = CollectionsTab.BG_STAR_ROTATE_SPEED * (param1 / 1000);
            _SafeStr_6510.rotation += _loc2_;
            _SafeStr_6510.rotation %= 360;
            _SafeStr_6510.invalidate();
            updateProgressBar(false,param1);
         }
         else
         {
            _loc2_ = CollectionsTab._SafeStr_7248 * (param1 / 1000);
            _loadingIcon.rotation += _loc2_;
            _loadingIcon.rotation %= 360;
            _loadingIcon.invalidate();
         }
      }
      
      private function get loadingContainer() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("loading_contents") as _SafeCls_1828;
      }
      
      private function get loadedContainer() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("loaded_content") as _SafeCls_1828;
      }
      
      private function get previewWindow() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("preview_container") as _SafeCls_1828;
      }
      
      private function get productPreviewBitmap() : _SafeCls_2133
      {
         return _SafeStr_4649.findChildByName("product_preview") as _SafeCls_2133;
      }
      
      private function get avatarImageWidget() : _SafeCls_2270
      {
         return _SafeStr_4649.findChildByName("avatar_image_widget") as _SafeCls_2270;
      }
      
      private function get productNameText() : ITextWindow
      {
         return _SafeStr_4649.findChildByName("preview_furni_name") as ITextWindow;
      }
      
      private function get placeholderImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_4649.findChildByName("placeholder_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get stampPricingText() : ITextWindow
      {
         return _SafeStr_4649.findChildByName("stamp_pricing") as ITextWindow;
      }
      
      private function get collectButton() : _SafeCls_2013
      {
         return _SafeStr_4649.findChildByName("collect_button") as _SafeCls_2013;
      }
      
      private function get noFurniNotification() : _SafeCls_2254
      {
         return _SafeStr_4649.findChildByName("no_furni_notify") as _SafeCls_2254;
      }
      
      private function get mintLockedText() : _SafeCls_2117
      {
         return _SafeStr_4649.findChildByName("mint_lock_text") as _SafeCls_2117;
      }
      
      private function get mintLockOpenImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_4649.findChildByName("mint_lock_open_icon") as IStaticBitmapWrapperWindow;
      }
      
      private function get mintLockClosedImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_4649.findChildByName("mint_lock_closed_icon") as IStaticBitmapWrapperWindow;
      }
      
      private function get completionProgressBar() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("progress_bar") as _SafeCls_1828;
      }
      
      private function get completionProgressBarPadded() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("progress_padded_bar") as _SafeCls_1828;
      }
      
      private function get completionProgressBarTop() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("progress_bar_top") as _SafeCls_1828;
      }
      
      private function get completionProgressBarBottom() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("progress_bar_bottom") as _SafeCls_1828;
      }
      
      private function get completionProgressBarText() : ITextWindow
      {
         return _SafeStr_4649.findChildByName("progress_bar_text") as ITextWindow;
      }
      
      private function get stampPurchasingContainer() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("stamp_purchasing_container") as _SafeCls_1828;
      }
      
      private function get noWalletContainer() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("no_wallet_container") as _SafeCls_1828;
      }
      
      private function get createWalletButton() : _SafeCls_2013
      {
         return _SafeStr_4649.findChildByName("create_wallet_button") as _SafeCls_2013;
      }
      
      private function get moreInfoButton() : _SafeCls_2013
      {
         return _SafeStr_4649.findChildByName("more_info_button") as _SafeCls_2013;
      }
      
      private function get mintTokenBalanceText() : ITextWindow
      {
         return _SafeStr_4649.findChildByName("mint_token_balance") as ITextWindow;
      }
      
      private function get silverCost() : ITextWindow
      {
         return _SafeStr_4649.findChildByName("silver_cost_text") as ITextWindow;
      }
      
      private function get stampBuyButton() : _SafeCls_2013
      {
         return _SafeStr_4649.findChildByName("silver_buy_button") as _SafeCls_2013;
      }
      
      private function get stampsPurchaseDropdown() : _SafeCls_2308
      {
         return _SafeStr_4649.findChildByName("stamps_purchase_dropdown") as _SafeCls_2308;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_588 = "_-X2E"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2669 = "_-WC"
 * @identifier _SafeCls_2815 = "_-Le"
 * @identifier _SafeCls_2904 = "_-76"
 * @identifier _SafeCls_3101 = "_-FX"
 * @identifier _SafeCls_3160 = "_-bM"
 * @identifier _SafeCls_3257 = "_-617"
 * @identifier _SafeCls_3362 = "_-I2t"
 * @identifier _SafeCls_3456 = "_-d4"
 * @identifier _SafeCls_3590 = "_-a2u"
 * @identifier _SafeCls_3740 = "_-H2L"
 * @identifier _SafeCls_3908 = "_-V2K"
 * @identifier _SafeCls_4129 = "_-Z15"
 * @identifier _SafeCls_4500 = "_-ql"
 * @identifier _SafePkg_1741 = "_-p1t"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4649 = "_-v1k"
 * @identifier _SafeStr_4690 = "_-sK"
 * @identifier _SafeStr_4729 = "_-ID"
 * @identifier _SafeStr_5556 = "_-M2Z"
 * @identifier _SafeStr_5861 = "_-dX"
 * @identifier _SafeStr_6510 = "_-qH"
 * @identifier _SafeStr_6819 = "_-V1S"
 * @identifier _SafeStr_6905 = "_-33"
 * @identifier _SafeStr_7248 = "_-r1d"
 * @identifier _SafeStr_7449 = "_-Yx"
 * @identifier _SafeStr_7820 = "_-o9"
 * @identifier _SafeStr_7988 = "_-61W"
 * @identifier _SafeStr_8036 = "_-K2a"
 * @identifier _SafeStr_8141 = "_-523"
 * @identifier _SafeStr_8181 = "_-Sr"
 * @identifier _SafeStr_8230 = "_-62f"
 * @identifier _SafeStr_8252 = "_-d1I"
 * @identifier _SafeStr_8618 = "_-k1c"
 * @identifier _SafeStr_8683 = "_-t1w"
 * @identifier _SafeStr_8774 = "_-31z"
 * @identifier _SafeStr_9469 = "_-d5"
 */
