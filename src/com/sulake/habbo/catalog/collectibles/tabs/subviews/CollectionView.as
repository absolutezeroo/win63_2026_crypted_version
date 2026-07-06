package com.sulake.habbo.catalog.collectibles.tabs.subviews
{
   import _SafePkg_1741._SafeCls_3758;
   import _SafePkg_1741._SafeCls_3818;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.IRenderableCollectibleItem;
   import com.sulake.habbo.catalog.collectibles.renderer.collections.CollectibleItemRenderer;
   import com.sulake.habbo.catalog.collectibles.renderer.collections._SafeCls_4508;
   import com.sulake.habbo.catalog.collectibles.renderer.model.CollectionItemWrapper;
   import com.sulake.habbo.catalog.collectibles.tabs.CollectionsTab;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4484;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4507;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.utils.FriendlyTime;
   import flash.globalization.DateTimeFormatter;
   
   public class CollectionView implements _SafeCls_47
   {
      
      private static var PREVIEW_STATUS_NONE:int = 0;
      
      private static var PREVIEW_STATUS_BONUS:int = 1;
      
      private static var PREVIEW_STATUS_REWARD:int = 2;
      
      private static var PREVIEW_STATUS_COLLECTION:int = 3;
      
      private static var PREVIEW_STATUS_ITEM:int = 4;
      
      private static var BONUS_PROGRESS_ACTIVE_TOP_COLOR:uint = 37130;
      
      private static var BONUS_PROGRESS_ACTIVE_BOTTOM_COLOR:uint = 228352;
      
      private static var BONUS_PROGRESS_EXPIRED_TOP_COLOR:uint = 4294913325;
      
      private static var BONUS_PROGRESS_EXPIRED_BOTTOM_COLOR:uint = 4289724416;
      
      private static var PROGRESS_BAR_UPDATE_THRESHOLD:int = 1000;
      
      private var _SafeStr_5769:Boolean;
      
      private var _SafeStr_4908:CollectionsTab;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4700:_SafeCls_4484;
      
      private var _previewStatus:int;
      
      private var _SafeStr_7449:Number;
      
      private var _gridItems:Vector.<CollectibleItemRenderer>;
      
      private var _SafeStr_4690:CollectibleItemRenderer;
      
      private var _SafeStr_6819:CollectibleProductPreviewer;
      
      private var _SafeStr_7224:DateTimeFormatter;
      
      private var _SafeStr_6700:Boolean;
      
      public function CollectionView(param1:CollectionsTab, param2:_SafeCls_1828, param3:_SafeCls_4484)
      {
         super();
         _SafeStr_4908 = param1;
         _container = param2;
         _SafeStr_4700 = param3;
         _gridItems = new Vector.<CollectibleItemRenderer>();
         _SafeStr_7224 = new DateTimeFormatter("i-default");
         _SafeStr_7224.setDateTimePattern("dd/MM/yyyy");
         _previewStatus = PREVIEW_STATUS_NONE;
         _SafeStr_6819 = new CollectibleProductPreviewer(productPreviewBitmap,badgeImageWidget,petImageWidget,unknownImageWindow,avatarImageWidget,placeholderImage,effectImageWidget,param1.controller.avatarRenderManager);
         initHeader();
         initCollectionPreview();
         populateGridItems();
         productNameContainer.addEventListener("WME_OVER",onProductNameHover);
         productNameContainer.addEventListener("WME_OUT",onProductNameUnhover);
         claimButton.addEventListener("WME_CLICK",onClickClaim);
      }
      
      private function initHeader() : void
      {
         titleText.caption = localization.getLocalization("collectibles.set." + _SafeStr_4700.collectionId,_SafeStr_4700.collectionName);
         var _loc1_:int = _SafeStr_4700.collectedItemCount;
         var _loc2_:int = _SafeStr_4700.totalItemCount;
         progressText.caption = _loc1_ + "/" + _loc2_;
         var _loc3_:uint = _SafeCls_4508.getColor(_loc1_,_loc2_);
         progressColorContainer.color = _loc3_;
      }
      
      private function initCollectionPreview() : void
      {
         var _loc2_:_SafeCls_4507 = initRewardClaim();
         var _loc1_:Boolean = _SafeStr_4700.collectedItemCount == _SafeStr_4700.totalItemCount;
         collectionProgressContainer.visible = true;
         collectionProgressScoreText.caption = localization.getLocalizationWithParams("collectibles.preview.score","","progress","<font color=\"#00FF12\">" + _SafeStr_4700.collectionScore + "</font>","goal",_SafeStr_4700.collectionTotalScore + "");
         collectionProgressRewardText.caption = localization.getLocalizationWithParams(_loc1_ ? "collectibles.preview.reward_collected" : "collectibles.preview.reward","","amount","<font color=\"#FFC800\">" + _SafeStr_4700.collectionBoostScore + "</font>");
         productNameContainer.visible = false;
         productProgressContainer.visible = false;
         setProductInfoVisible(false);
         if(_loc2_ == null)
         {
            _SafeStr_6819.setPlaceholder();
         }
         else
         {
            _SafeStr_4908.controller.previewImage(new CollectionItemWrapper(_loc2_),_SafeStr_6819);
         }
      }
      
      private function initRewardClaim() : _SafeCls_4507
      {
         var _loc5_:Boolean = nftCollection.hasRewardItem;
         var _loc4_:Boolean = nftCollection.hasBonusItem;
         var _loc3_:Boolean = nftCollection.rewardClaimed;
         var _loc2_:Boolean = nftCollection.canClaimReward;
         var _loc1_:Boolean = nftCollection.bonusClaimed;
         var _loc6_:Boolean = nftCollection.canClaimBonus;
         if(_loc6_)
         {
            initRewardItem(_SafeStr_4700.bonusItem,true,true);
            return _SafeStr_4700.bonusItem;
         }
         if(_loc2_)
         {
            initRewardItem(_SafeStr_4700.rewardItem,true,false);
            return _SafeStr_4700.rewardItem;
         }
         if(_loc4_ && !_loc1_)
         {
            initRewardItem(_SafeStr_4700.bonusItem,_loc6_,true);
            return _SafeStr_4700.bonusItem;
         }
         if(_loc5_ && !_loc3_)
         {
            initRewardItem(_SafeStr_4700.rewardItem,_loc2_,false);
            return _SafeStr_4700.rewardItem;
         }
         _previewStatus = PREVIEW_STATUS_COLLECTION;
         completionContainer.visible = false;
         return null;
      }
      
      private function initRewardItem(param1:_SafeCls_4507, param2:Boolean, param3:Boolean) : void
      {
         _previewStatus = param3 ? PREVIEW_STATUS_BONUS : PREVIEW_STATUS_REWARD;
         completionContainer.visible = true;
         completionRewardNameText.caption = _SafeStr_4908.controller.getProductName(new CollectionItemWrapper(param1));
         completionProgressBar.visible = param3;
         completionHeaderContainer.height = param3 ? 60 : 38;
         if(param3)
         {
            updateBonusProgressBar();
         }
         var _loc4_:int = param3 ? nftCollection.claimingBonusStatus : nftCollection.claimingRewardStatus;
         if(_loc4_ == _SafeCls_4484._SafeStr_6291)
         {
            claimButton.enable();
         }
         else
         {
            claimButton.disable();
         }
         claimButton.visible = param2;
      }
      
      private function onClickClaim(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4908.activeWallet == null)
         {
            return;
         }
         if(_previewStatus == PREVIEW_STATUS_BONUS)
         {
            _SafeStr_4700.claimBonusAwaiting();
            _SafeStr_4908.controller.send(new _SafeCls_3818(nftCollection.collectionId,_SafeStr_4908.activeWallet));
            _SafeStr_4908.sendClaimWaitNotification();
         }
         else
         {
            if(_previewStatus != PREVIEW_STATUS_REWARD)
            {
               return;
            }
            _SafeStr_4700.claimRewardAwaiting();
            _SafeStr_4908.controller.send(new _SafeCls_3758(nftCollection.collectionId,_SafeStr_4908.activeWallet));
            _SafeStr_4908.sendClaimWaitNotification();
         }
         claimButton.disable();
      }
      
      public function claimingFinished(param1:Boolean, param2:Boolean) : void
      {
         if(_previewStatus == PREVIEW_STATUS_REWARD || _previewStatus == PREVIEW_STATUS_BONUS)
         {
            initCollectionPreview();
         }
      }
      
      public function updateBonusProgressBar(param1:Boolean = true, param2:uint = 0) : void
      {
         _SafeStr_7449 += param2;
         if(_previewStatus != PREVIEW_STATUS_BONUS)
         {
            return;
         }
         var _loc4_:Number = _SafeStr_4700.releasedTime;
         var _loc5_:Number = _SafeStr_4700.snapshotTime;
         var _loc3_:Number = new Date().time;
         var _loc6_:Boolean = param1 || _SafeStr_7449 >= PROGRESS_BAR_UPDATE_THRESHOLD || hasBonusClaimWindow(_loc4_,_loc5_) && _loc3_ >= _loc5_ && !_SafeStr_6700;
         if(!_loc6_)
         {
            return;
         }
         _SafeStr_7449 = 0;
         if(!hasBonusClaimWindow(_loc4_,_loc5_))
         {
            _SafeStr_6700 = false;
            completionProgressBar.visible = false;
            completionHeaderContainer.height = 38;
            return;
         }
         completionProgressBar.visible = true;
         completionHeaderContainer.height = 60;
         if(_loc3_ >= _loc5_)
         {
            showExpiredBonusClaimState(_loc5_);
            _SafeStr_6700 = true;
            return;
         }
         _SafeStr_6700 = false;
         showActiveBonusClaimTimer(_loc4_,_loc5_,_loc3_);
      }
      
      private function hasBonusClaimWindow(param1:Number, param2:Number) : Boolean
      {
         return !isNaN(param1) && !isNaN(param2) && param1 != -1 && param2 != -1;
      }
      
      private function showActiveBonusClaimTimer(param1:Number, param2:Number, param3:Number) : void
      {
         completionProgressBarTop.color = BONUS_PROGRESS_ACTIVE_TOP_COLOR;
         completionProgressBarBottom.color = BONUS_PROGRESS_ACTIVE_BOTTOM_COLOR;
         var _loc6_:Number = Math.max(0,param2 - param3);
         var _loc4_:Number = param2 - param1;
         var _loc5_:Number = _loc4_ <= 0 ? 1 : Math.min(1,Math.max(0,_loc6_ / _loc4_));
         var _loc7_:int = completionProgressBarPadded.width * _loc5_;
         completionProgressBarTop.width = _loc7_;
         completionProgressBarBottom.width = _loc7_;
         completionProgressBarTop.invalidate();
         completionProgressBarBottom.invalidate();
         var _loc8_:String = FriendlyTime.getFriendlyTime(localization,_loc6_ / 1000);
         completionProgressBarText.caption = localization.getLocalizationWithParams("collectibles.preview.time_left","") + ": " + _loc8_;
      }
      
      private function showExpiredBonusClaimState(param1:Number) : void
      {
         completionProgressBarTop.color = BONUS_PROGRESS_EXPIRED_TOP_COLOR;
         completionProgressBarBottom.color = BONUS_PROGRESS_EXPIRED_BOTTOM_COLOR;
         completionProgressBarTop.width = completionProgressBarPadded.width;
         completionProgressBarBottom.width = completionProgressBarPadded.width;
         completionProgressBarTop.invalidate();
         completionProgressBarBottom.invalidate();
         var _loc2_:String = _SafeStr_7224.format(new Date(param1));
         completionProgressBarText.caption = localization.getLocalizationWithParams("collectibles.preview.bonus_claim_ended","Bonus item claim period ended - %date%","date",_loc2_);
      }
      
      private function initMintedItemPreview(param1:_SafeCls_4507) : void
      {
         _previewStatus = PREVIEW_STATUS_ITEM;
         completionContainer.visible = false;
         collectionProgressContainer.visible = false;
         _SafeStr_6819.clearPreviewer();
         var _loc2_:IRenderableCollectibleItem = new CollectionItemWrapper(param1);
         _SafeStr_4908.controller.previewImage(_loc2_,_SafeStr_6819);
         productNameContainer.visible = true;
         productNameText.caption = _SafeStr_4908.controller.getProductName(_loc2_);
         productProgressContainer.visible = true;
         productProgressScoreText.caption = localization.getLocalizationWithParams(param1.amount > 0 ? "collectibles.preview.product.complete" : "collectibles.preview.product.incomplete","","amount","<font color=\"#FFC800\">" + param1.score + "</font>");
         initInfoEntries(param1);
      }
      
      private function initInfoEntries(param1:_SafeCls_4507) : void
      {
         clearInfoEntries();
         var _loc3_:String = localization.getLocalization("collectibles.item.type");
         var _loc6_:String = localization.getLocalization("collectibles.item.rarity");
         var _loc7_:String = localization.getLocalization("collectibles.item.xp");
         var _loc5_:String = _SafeStr_4908.controller.getProductType(new CollectionItemWrapper(param1));
         var _loc2_:String = param1.rarity;
         var _loc4_:String = String(param1.score);
         addInfoEntry(_loc3_,_loc5_);
         addInfoEntry(_loc6_,_loc2_);
         addInfoEntry(_loc7_,_loc4_);
      }
      
      private function addInfoEntry(param1:String, param2:String) : void
      {
         var _loc3_:_SafeCls_1828 = _SafeStr_4908.productInfoEntryTemplate.clone() as _SafeCls_1828;
         _loc3_.findChildByName("product_info_key").caption = param1;
         _loc3_.findChildByName("product_info_value").caption = param2;
         productInfoList.addListItem(_loc3_);
      }
      
      private function clearInfoEntries() : void
      {
         productInfoList.removeListItems();
      }
      
      private function setProductInfoVisible(param1:Boolean) : void
      {
         productInfoContainer.visible = param1;
      }
      
      private function onProductNameUnhover(param1:WindowMouseEvent) : void
      {
         setProductInfoVisible(false);
      }
      
      private function onProductNameHover(param1:WindowMouseEvent) : void
      {
         setProductInfoVisible(true);
      }
      
      public function populateGridItems() : void
      {
         var _loc4_:_SafeCls_1828 = null;
         var _loc3_:CollectibleItemRenderer = null;
         clearGridItems();
         var _loc1_:_SafeCls_1828 = _SafeStr_4908.gridItemTemplate;
         for each(var _loc2_ in _SafeStr_4700.items)
         {
            _loc4_ = _loc1_.clone() as _SafeCls_1828;
            _loc3_ = new CollectibleItemRenderer(_SafeStr_4908.controller,_loc2_,_loc4_,this);
            itemGrid.addGridItem(_loc4_);
            _gridItems.push(_loc3_);
         }
      }
      
      public function clearGridItems() : void
      {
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
      
      public function get nftCollection() : _SafeCls_4484
      {
         return _SafeStr_4700;
      }
      
      public function selectItem(param1:CollectibleItemRenderer) : void
      {
         if(_SafeStr_4690 == param1)
         {
            _SafeStr_4690.deactivate();
            _SafeStr_4690 = null;
            initCollectionPreview();
            return;
         }
         if(_SafeStr_4690 != null)
         {
            _SafeStr_4690.deactivate();
            _SafeStr_4690 = null;
         }
         if(param1 != null)
         {
            _SafeStr_4690 = param1;
            _SafeStr_4690.activate();
            initMintedItemPreview(param1.item);
         }
         else
         {
            _SafeStr_4690 = null;
            initCollectionPreview();
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _SafeStr_6819.clearPreviewer();
         clearInfoEntries();
         clearGridItems();
         productNameContainer.removeEventListener("WME_OVER",onProductNameHover);
         productNameContainer.removeEventListener("WME_OUT",onProductNameUnhover);
         claimButton.removeEventListener("WME_CLICK",onClickClaim);
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      private function get localization() : _SafeCls_85
      {
         return _SafeStr_4908.controller.localizationManager;
      }
      
      private function get titleText() : ITextWindow
      {
         return _container.findChildByName("collection_name") as ITextWindow;
      }
      
      private function get progressColorContainer() : _SafeCls_2254
      {
         return _container.findChildByName("progress_color") as _SafeCls_2254;
      }
      
      private function get progressText() : ITextWindow
      {
         return _container.findChildByName("progress_text") as ITextWindow;
      }
      
      private function get completionContainer() : _SafeCls_1828
      {
         return _container.findChildByName("bonus_or_reward_container") as _SafeCls_1828;
      }
      
      private function get completionHeaderContainer() : _SafeCls_1828
      {
         return _container.findChildByName("completion_header_container") as _SafeCls_1828;
      }
      
      private function get completionRewardNameText() : ITextWindow
      {
         return _container.findChildByName("reward_furni_name") as ITextWindow;
      }
      
      private function get completionProgressBar() : _SafeCls_1828
      {
         return _container.findChildByName("progress_bar") as _SafeCls_1828;
      }
      
      private function get completionProgressBarPadded() : _SafeCls_1828
      {
         return _container.findChildByName("progress_padded_bar") as _SafeCls_1828;
      }
      
      private function get completionProgressBarTop() : _SafeCls_1828
      {
         return _container.findChildByName("progress_bar_top") as _SafeCls_1828;
      }
      
      private function get completionProgressBarBottom() : _SafeCls_1828
      {
         return _container.findChildByName("progress_bar_bottom") as _SafeCls_1828;
      }
      
      private function get completionProgressBarText() : ITextWindow
      {
         return _container.findChildByName("progress_bar_text") as ITextWindow;
      }
      
      private function get claimButton() : _SafeCls_2013
      {
         return _container.findChildByName("claim_button") as _SafeCls_2013;
      }
      
      private function get collectionProgressContainer() : _SafeCls_1828
      {
         return _container.findChildByName("collection_progress_container") as _SafeCls_1828;
      }
      
      private function get collectionProgressScoreText() : ITextWindow
      {
         return _container.findChildByName("preview_score_text") as ITextWindow;
      }
      
      private function get collectionProgressRewardText() : ITextWindow
      {
         return _container.findChildByName("preview_reward_text") as ITextWindow;
      }
      
      private function get placeholderImage() : IStaticBitmapWrapperWindow
      {
         return _container.findChildByName("placeholder_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get productPreviewBitmap() : _SafeCls_2133
      {
         return _container.findChildByName("product_preview") as _SafeCls_2133;
      }
      
      private function get productNameContainer() : _SafeCls_1828
      {
         return _container.findChildByName("product_name_container") as _SafeCls_1828;
      }
      
      private function get productNameText() : ITextWindow
      {
         return _container.findChildByName("preview_furni_name") as ITextWindow;
      }
      
      private function get productInfoContainer() : _SafeCls_1828
      {
         return _container.findChildByName("product_info_container") as _SafeCls_1828;
      }
      
      private function get productInfoList() : IItemListWindow
      {
         return _container.findChildByName("product_info_list") as IItemListWindow;
      }
      
      private function get productProgressContainer() : _SafeCls_1828
      {
         return _container.findChildByName("product_progress_container") as _SafeCls_1828;
      }
      
      private function get productProgressScoreText() : ITextWindow
      {
         return _container.findChildByName("procuct_score_text") as ITextWindow;
      }
      
      private function get itemGrid() : IItemGridWindow
      {
         return _container.findChildByName("itemgrid_collection") as IItemGridWindow;
      }
      
      private function get avatarImageWidget() : _SafeCls_2270
      {
         return _container.findChildByName("avatar_image_widget") as _SafeCls_2270;
      }
      
      private function get badgeImageWidget() : _SafeCls_2270
      {
         return _container.findChildByName("badge_image_widget") as _SafeCls_2270;
      }
      
      private function get petImageWidget() : _SafeCls_2270
      {
         return _container.findChildByName("pet_image_widget") as _SafeCls_2270;
      }
      
      private function get effectImageWidget() : _SafeCls_2270
      {
         return _container.findChildByName("effect_image_widget") as _SafeCls_2270;
      }
      
      private function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return _container.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3758 = "_-81T"
 * @identifier _SafeCls_3818 = "_-Od"
 * @identifier _SafeCls_4484 = "_-81z"
 * @identifier _SafeCls_4507 = "_-LA"
 * @identifier _SafeCls_4508 = "_-C19"
 * @identifier _SafePkg_1741 = "_-p1t"
 * @identifier _SafeStr_4690 = "_-sK"
 * @identifier _SafeStr_4700 = "_-P2v"
 * @identifier _SafeStr_4908 = "_-Lz"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_6291 = "_-y1x"
 * @identifier _SafeStr_6700 = "_-p13"
 * @identifier _SafeStr_6819 = "_-V1S"
 * @identifier _SafeStr_7224 = "_-ow"
 * @identifier _SafeStr_7449 = "_-Yx"
 */
