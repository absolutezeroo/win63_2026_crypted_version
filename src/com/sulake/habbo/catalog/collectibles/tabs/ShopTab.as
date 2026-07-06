package com.sulake.habbo.catalog.collectibles.tabs
{
   import _SafePkg_2127._SafeCls_3611;
   import _SafePkg_1741._SafeCls_3050;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.catalog.collectibles.renderer.ShopCollectibleItemRenderer;
   import com.sulake.habbo.catalog.collectibles.renderer.collections.CollectionsNavigationNodeRenderer;
   import com.sulake.habbo.catalog.collectibles.renderer.collections.ShopNavigationNodeRenderer;
   import com.sulake.habbo.catalog.collectibles.tabs.subviews.CollectibleProductPreviewer;
   import com.sulake.habbo.catalog.collectibles.tabs.subviews.CollectionView;
   import com.sulake.habbo.catalog.purse._SafeCls_2006;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_3898;
   
   public class ShopTab implements _SafeCls_64
   {
      
      public static var BG_STAR_ROTATE_SPEED:Number = 20;
      
      public static var _SafeStr_7248:Number = 90;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5556:CollectiblesView;
      
      private var _SafeStr_4729:CollectiblesController;
      
      private var _SafeStr_4649:_SafeCls_1828;
      
      private var _navigationList:IItemListWindow;
      
      private var _renderableItems:Vector.<ShopNavigationNodeRenderer>;
      
      private var _SafeStr_9551:_SafeCls_1728;
      
      private var _waitingForOffers:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_5202:ShopNavigationNodeRenderer;
      
      private var _SafeStr_5458:CollectionView;
      
      private var _SafeStr_6510:IStaticBitmapWrapperWindow;
      
      private var _loadingIcon:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_5861:Boolean;
      
      private var _SafeStr_9580:_SafeCls_1828;
      
      private var _SafeStr_10090:IItemGridWindow;
      
      private var _gridItems:Vector.<ShopCollectibleItemRenderer>;
      
      private var _SafeStr_4690:ShopCollectibleItemRenderer;
      
      private var _SafeStr_6819:CollectibleProductPreviewer;
      
      private var _currentOffers:Array = [];
      
      private var _offersByCategory:Object = {};
      
      public function ShopTab(param1:CollectiblesView, param2:CollectiblesController)
      {
         super();
         _SafeStr_5556 = param1;
         _SafeStr_4729 = param2;
         _SafeStr_4649 = _SafeCls_1828(_SafeStr_5556.window.findChildByName("shopContainer"));
         _navigationList = IItemListWindow(_SafeStr_4649.findChildByName("navigationList"));
         _SafeStr_9551 = _navigationList.removeListItem(_navigationList.getListItemByName("item_template"));
         _renderableItems = new Vector.<ShopNavigationNodeRenderer>();
         var _loc3_:IItemGridWindow = _SafeStr_4649.findChildByName("itemgrid_shop") as IItemGridWindow;
         _SafeStr_10090 = _loc3_;
         _SafeStr_9580 = _loc3_.getGridItemAt(0) as _SafeCls_1828;
         _loc3_.removeGridItems();
         _gridItems = new Vector.<ShopCollectibleItemRenderer>();
         _SafeStr_6819 = new CollectibleProductPreviewer(productPreviewBitmap,badgeImageWidget,petImageWidget,unknownImageWindow,avatarImageWidget,placeholderImage,effectImageWidget,controller.avatarRenderManager);
         _SafeStr_6819.setPlaceholder();
         setReady(false);
         addMessageEvents();
         requestNftStoreOffers();
         buyButton.addEventListener("WME_CLICK",onClickBuy);
         _SafeStr_6510 = IStaticBitmapWrapperWindow(_SafeStr_4649.findChildByName("bg_star"));
         _loadingIcon = IStaticBitmapWrapperWindow(_SafeStr_4649.findChildByName("loading_icon"));
         controller.registerUpdateReceiver(this,1);
      }
      
      private function addMessageEvents() : void
      {
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_3611(onNftStoreOffers));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4729.addMessageEvent(_loc1_);
         }
      }
      
      private function onNftStoreOffers(param1:_SafeCls_3611) : void
      {
         if(!_waitingForOffers || _navigationList.numListItems != 0)
         {
            return;
         }
         _waitingForOffers = false;
         var _loc2_:Array = param1.getParser().nftStoreOffers;
         _currentOffers = _loc2_;
         createNavigationNodes();
         if(_renderableItems.length > 0)
         {
            activateCategory(_renderableItems[0]);
         }
         setReady(true);
         collectionContainer.visible = _renderableItems.length > 0;
      }
      
      private function createNavigationNodes() : void
      {
         var _loc3_:String = null;
         var _loc2_:ShopNavigationNodeRenderer = null;
         for each(var _loc1_ in _currentOffers)
         {
            if(_loc1_ != null)
            {
               _loc3_ = _SafeStr_4729.localizationManager.getLocalization(getNavigationCategory(_loc1_.productInfo.productTypeId));
               if(!_offersByCategory.hasOwnProperty(_loc3_))
               {
                  _offersByCategory[_loc3_] = [];
                  _loc2_ = new ShopNavigationNodeRenderer(this,_loc3_);
                  _navigationList.addListItem(_loc2_.window);
                  _renderableItems.push(_loc2_);
               }
               _offersByCategory[_loc3_].push(_loc1_);
            }
         }
      }
      
      private function getNavigationCategory(param1:int) : String
      {
         switch(param1)
         {
            case 0:
            case 1:
               return "shop.furni.title";
            case 10:
               return "shop.pets.title";
            case 11:
               return "shop.clothes.title";
            default:
               return "product.type.other";
         }
      }
      
      private function setReady(param1:Boolean) : void
      {
         loadedContainer.visible = param1;
         loadingContainer.visible = !param1;
         _SafeStr_5861 = param1;
      }
      
      private function requestNftStoreOffers() : void
      {
         clearNavigationList();
         _waitingForOffers = true;
         _SafeStr_4729.send(new _SafeCls_3050());
      }
      
      public function activateCategory(param1:ShopNavigationNodeRenderer) : void
      {
         if(_SafeStr_5202 == param1)
         {
            return;
         }
         if(_SafeStr_5202 != null)
         {
            _SafeStr_5202.deactivate();
         }
         _SafeStr_5202 = param1;
         _SafeStr_5202.activate();
         populateGridItems();
      }
      
      public function populateGridItems() : void
      {
         var _loc4_:_SafeCls_1828 = null;
         var _loc3_:ShopCollectibleItemRenderer = null;
         clearGridItems();
         if(_offersByCategory[_SafeStr_5202.category].length <= 0)
         {
            return;
         }
         var _loc1_:_SafeCls_1828 = gridItemTemplate;
         for each(var _loc2_ in _offersByCategory[_SafeStr_5202.category])
         {
            _loc4_ = _loc1_.clone() as _SafeCls_1828;
            _loc3_ = new ShopCollectibleItemRenderer(controller,_loc2_,_loc4_,this);
            itemGrid.addGridItem(_loc4_);
            _gridItems.push(_loc3_);
         }
         selectItem(_gridItems[0]);
      }
      
      public function clearGridItems() : void
      {
         _SafeStr_4690 = null;
         if(_gridItems)
         {
            for each(var _loc1_ in _gridItems)
            {
               _loc1_.dispose();
            }
            _gridItems.length = 0;
         }
         if(itemGrid)
         {
            itemGrid.destroyGridItems();
         }
      }
      
      public function selectItem(param1:ShopCollectibleItemRenderer) : void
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
            initItemPreview();
         }
         else
         {
            _SafeStr_4690 = null;
         }
      }
      
      private function initItemPreview() : void
      {
         if(_SafeStr_4690 == null)
         {
            return;
         }
         var _loc2_:ShopCollectibleItemRenderer = _SafeStr_4690;
         var _loc1_:_SafeCls_3898 = _loc2_.offer;
         _SafeStr_6819.clearPreviewer();
         _SafeStr_4729.previewImage(_loc2_.renderableItem,_SafeStr_6819);
         productNameText.caption = _SafeStr_4729.getProductName(_loc2_.renderableItem);
         emeraldPriceText.caption = _loc1_.emeraldPrice.toString();
         var _loc3_:Boolean = _loc1_.mintLimit > 0;
         mintLimitContainer.visible = _loc3_;
         if(_loc3_)
         {
            mintLimitText.caption = _loc1_.mintedCount + "/" + _loc1_.mintLimit;
         }
         if(_loc1_.mintedCount < _loc1_.mintLimit || _loc1_.mintLimit == -1)
         {
            buyButton.enable();
         }
         else
         {
            buyButton.disable();
         }
      }
      
      private function onClickBuy(param1:WindowMouseEvent) : void
      {
         var _loc2_:NftStorePurchaseOffer = new NftStorePurchaseOffer(_SafeStr_4690.offer);
         var _loc3_:_SafeCls_2006 = controller.catalog.getPurse();
         if(_loc3_.emeraldBalance < _loc2_.priceInEmerald)
         {
            HabboCatalog(_SafeStr_4729.catalog).showNotEnoughActivityPointsAlert(1001);
            return;
         }
         HabboCatalog(_SafeStr_4729.catalog).showPurchaseConfirmation(_loc2_,-1,activeWallet);
      }
      
      public function get navigationItemTemplate() : _SafeCls_1728
      {
         return _SafeStr_9551;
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
         _SafeStr_6819.clearPreviewer();
         clearNavigationList();
         clearGridItems();
         removeMessageEvents();
         buyButton.removeEventListener("WME_CLICK",onClickBuy);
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
      
      public function get itemGrid() : IItemGridWindow
      {
         return _SafeStr_10090;
      }
      
      private function get avatarImageWidget() : _SafeCls_2270
      {
         return _SafeStr_4649.findChildByName("avatar_image_widget") as _SafeCls_2270;
      }
      
      private function get badgeImageWidget() : _SafeCls_2270
      {
         return _SafeStr_4649.findChildByName("badge_image_widget") as _SafeCls_2270;
      }
      
      private function get petImageWidget() : _SafeCls_2270
      {
         return _SafeStr_4649.findChildByName("pet_image_widget") as _SafeCls_2270;
      }
      
      private function get effectImageWidget() : _SafeCls_2270
      {
         return _SafeStr_4649.findChildByName("effect_image_widget") as _SafeCls_2270;
      }
      
      private function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_4649.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get placeholderImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_4649.findChildByName("placeholder_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get productPreviewBitmap() : _SafeCls_2133
      {
         return _SafeStr_4649.findChildByName("product_preview") as _SafeCls_2133;
      }
      
      private function get productNameText() : ITextWindow
      {
         return _SafeStr_4649.findChildByName("preview_furni_name") as ITextWindow;
      }
      
      private function get buyButton() : _SafeCls_2013
      {
         return _SafeStr_4649.findChildByName("buy_button") as _SafeCls_2013;
      }
      
      private function get emeraldPriceText() : ITextWindow
      {
         return _SafeStr_4649.findChildByName("price_text") as ITextWindow;
      }
      
      private function get mintLimitText() : ITextWindow
      {
         return _SafeStr_4649.findChildByName("mintlimit_text") as ITextWindow;
      }
      
      private function get mintLimitContainer() : _SafeCls_1728
      {
         return _SafeStr_4649.findChildByName("mintlimit_container") as _SafeCls_1728;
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
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2006 = "_-G6"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3050 = "_-f1W"
 * @identifier _SafeCls_3611 = "_-32o"
 * @identifier _SafeCls_3898 = "_-F18"
 * @identifier _SafePkg_1741 = "_-p1t"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4649 = "_-v1k"
 * @identifier _SafeStr_4690 = "_-sK"
 * @identifier _SafeStr_4729 = "_-ID"
 * @identifier _SafeStr_5202 = "_-r1p"
 * @identifier _SafeStr_5458 = "_-H2h"
 * @identifier _SafeStr_5556 = "_-M2Z"
 * @identifier _SafeStr_5861 = "_-dX"
 * @identifier _SafeStr_6510 = "_-qH"
 * @identifier _SafeStr_6819 = "_-V1S"
 * @identifier _SafeStr_7248 = "_-r1d"
 * @identifier _SafeStr_9551 = "_-V1X"
 * @identifier _SafeStr_9580 = "_-R1z"
 * @identifier _SafeStr_10090 = "_-tB"
 */
