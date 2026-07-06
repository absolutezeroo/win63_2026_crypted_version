package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.catalog.marketplace.IMarketPlace;
   import com.sulake.habbo.catalog.marketplace.IMarketPlaceVisualization;
   import com.sulake.habbo.catalog.marketplace.MarketPlaceOfferData;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets.ILimitedItemGridOverlayWidget;
   import com.sulake.habbo.window.widgets.IRarityItemGridOverlayWidget;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class MarketPlaceOwnItemsCatalogWidget extends CatalogWidget implements _SafeCls_2805, _SafeCls_1739, IMarketPlaceVisualization
   {
      
      private static const ITEM_POOL_MAX_SIZE:int = 2000;
      
      private const STATUS_SEARCHING:int = 1;
      
      private const STATUS_LIST_AVAILABLE:int = 2;
      
      private const MAX_SEARCH_STRING_LENGTH:int = 40;
      
      private var _itemTemplates:_SafeCls_481;
      
      private var _itemPools:_SafeCls_481;
      
      private var _itemList:IItemListWindow;
      
      private var _allOffers:_SafeCls_481;
      
      private var _offers:_SafeCls_481;
      
      private var _offerWindowsById:_SafeCls_481;
      
      private var _SafeStr_7012:String = "";
      
      private var _SafeStr_7182:int = 1;
      
      private var _ignoreCategorySelectionEvents:Boolean = false;
      
      public function MarketPlaceOwnItemsCatalogWidget(param1:_SafeCls_1828)
      {
         super(param1);
         _itemTemplates = new _SafeCls_481();
         _itemPools = new _SafeCls_481();
         _offerWindowsById = new _SafeCls_481();
      }
      
      override public function dispose() : void
      {
         clearVisibleItems();
         if(_itemTemplates != null)
         {
            for each(var _loc1_ in _itemTemplates)
            {
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
            }
            _itemTemplates.dispose();
            _itemTemplates = null;
         }
         if(_itemPools != null)
         {
            for each(var _loc2_ in _itemPools)
            {
               disposeItemPool(_loc2_);
            }
            _itemPools.dispose();
            _itemPools = null;
         }
         if(_offerWindowsById != null)
         {
            _offerWindowsById.dispose();
            _offerWindowsById = null;
         }
         if(_offers != null)
         {
            _offers.dispose();
            _offers = null;
         }
         _allOffers = null;
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         if(marketPlace == null)
         {
            return false;
         }
         var _loc3_:_SafeCls_63 = marketPlace.windowManager;
         if(_loc3_ == null)
         {
            return false;
         }
         displayMainView();
         var _loc2_:IItemListWindow = _window.findChildByName("item_list") as IItemListWindow;
         _itemTemplates.add(1,_loc2_.removeListItem(_loc2_.getListItemByName("ongoing_item")));
         _itemTemplates.add(2,_loc2_.removeListItem(_loc2_.getListItemByName("sold_item")));
         _itemTemplates.add(3,_loc2_.removeListItem(_loc2_.getListItemByName("expired_item")));
         var _loc1_:ITextFieldWindow = _window.findChildByName("search_input") as ITextFieldWindow;
         if(_loc1_ != null)
         {
            _loc1_.text = "";
         }
         updateSearchUiState();
         populateCategoryDropMenu();
         marketPlace.registerVisualization(this);
         setSelectedCategory(1);
         return true;
      }
      
      private function showRedeemInfo(param1:Boolean) : void
      {
         if(!window)
         {
            return;
         }
         var _loc2_:_SafeCls_1828 = window.findChildByName("redeem_border") as _SafeCls_1828;
         if(_loc2_)
         {
            _loc2_.visible = param1;
         }
      }
      
      private function updateBottomActionButtons(param1:Boolean) : void
      {
         if(!window)
         {
            return;
         }
         var _loc2_:Boolean = _SafeStr_7182 == 1;
         var _loc3_:_SafeCls_2013 = window.findChildByName("recall_all_button") as _SafeCls_2013;
         if(_loc3_ != null)
         {
            _loc3_.visible = _loc2_;
            if(param1 && _loc2_)
            {
               _loc3_.enable();
            }
            else
            {
               _loc3_.disable();
            }
         }
         var _loc4_:_SafeCls_2013 = window.findChildByName("mark_as_seen_button") as _SafeCls_2013;
         if(_loc4_ != null)
         {
            _loc4_.visible = !_loc2_;
            if(param1 && !_loc2_)
            {
               _loc4_.enable();
            }
            else
            {
               _loc4_.disable();
            }
         }
      }
      
      public function listUpdatedNotify() : void
      {
         if(marketPlace == null)
         {
            return;
         }
         _allOffers = marketPlace.latestOwnOffers();
         applySearchFilter();
      }
      
      public function removeOfferIds(param1:Array) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc4_:_SafeCls_1728 = null;
         if(!_itemList || !_offers || !_offerWindowsById || param1 == null)
         {
            return;
         }
         _itemList.autoArrangeItems = false;
         for each(var _loc3_ in param1)
         {
            if(_offers != null)
            {
               _offers.remove(_loc3_);
            }
            _loc2_ = _offerWindowsById.remove(_loc3_) as _SafeCls_1728;
            if(_loc2_ != null)
            {
               _loc4_ = _itemList.removeListItem(_loc2_);
               if(_loc4_ != null)
               {
                  recycleItemWindow(_loc4_ as _SafeCls_1828);
               }
            }
         }
         _itemList.autoArrangeItems = true;
         updateListSummary();
      }
      
      private function applySearchFilter() : void
      {
         if(_allOffers == null)
         {
            return;
         }
         if(_offers != null)
         {
            _offers.dispose();
         }
         _offers = new _SafeCls_481();
         for each(var _loc1_ in _allOffers)
         {
            if(matchesSearch(_loc1_))
            {
               _offers.add(_loc1_.offerId,_loc1_);
            }
         }
         updateList(_offers);
      }
      
      private function updateStatusDisplay(param1:int, param2:int = -1) : void
      {
         var _loc5_:String = null;
         if(!marketPlace || !window)
         {
            return;
         }
         var _loc3_:_SafeCls_85 = marketPlace.localization;
         if(!_loc3_)
         {
            return;
         }
         var _loc4_:_SafeCls_1728 = window.findChildByName("status_text");
         if(_loc4_ == null)
         {
            return;
         }
         if(param1 == 1)
         {
            _loc5_ = _loc3_.getLocalization("catalog.marketplace.searching");
         }
         else if(param1 == 2)
         {
            if(param2 > 0)
            {
               _loc5_ = _loc3_.getLocalization("catalog.marketplace.items_found");
               _loc5_ = _loc5_.replace("%count%",param2);
            }
            else
            {
               _loc5_ = _loc3_.getLocalization("catalog.marketplace.no_items");
            }
         }
         _loc4_.caption = _loc5_;
      }
      
      private function get marketPlace() : IMarketPlace
      {
         if(!page || !page.viewer || !page.viewer.catalog)
         {
            return null;
         }
         return page.viewer.catalog.getMarketPlace();
      }
      
      private function updateList(param1:_SafeCls_481) : void
      {
         var _loc19_:int = 0;
         var _loc13_:int = 0;
         var _loc15_:MarketPlaceOfferData = null;
         var _loc4_:_SafeCls_1828 = null;
         var _loc7_:_SafeCls_1728 = null;
         var _loc10_:_SafeCls_1728 = null;
         var _loc27_:_SafeCls_1728 = null;
         var _loc11_:String = null;
         var _loc9_:_SafeCls_1728 = null;
         var _loc23_:int = 0;
         var _loc16_:int = 0;
         var _loc18_:int = 0;
         var _loc12_:String = null;
         var _loc26_:String = null;
         var _loc20_:_SafeCls_1728 = null;
         var _loc14_:_SafeCls_1728 = null;
         var _loc6_:_SafeCls_2163 = null;
         var _loc21_:_SafeCls_2133 = null;
         var _loc8_:Point = null;
         var _loc25_:_SafeCls_1728 = null;
         var _loc17_:_SafeCls_2270 = null;
         var _loc24_:ILimitedItemGridOverlayWidget = null;
         var _loc22_:_SafeCls_2270 = null;
         var _loc3_:IRarityItemGridOverlayWidget = null;
         if(!param1 || !marketPlace || !window)
         {
            return;
         }
         var _loc2_:_SafeCls_85 = marketPlace.localization;
         if(!_loc2_)
         {
            return;
         }
         if(!_itemList)
         {
            return;
         }
         clearVisibleItems();
         var _loc5_:Array = param1.getKeys();
         if(!_loc5_)
         {
            return;
         }
         _loc19_ = 0;
         while(_loc19_ < _loc5_.length)
         {
            _loc13_ = int(_loc5_[_loc19_]);
            _loc15_ = param1.getValue(_loc13_) as MarketPlaceOfferData;
            _loc4_ = claimItemWindow(_loc15_.status);
            if(!(!_loc4_ || Boolean(_loc4_.disposed)))
            {
               _loc7_ = _loc4_.findChildByName("item_name");
               if(_loc7_ != null)
               {
                  _loc7_.caption = marketPlace != null ? "${" + marketPlace.getNameLocalizationKey(_loc15_) + "}" : "";
               }
               _loc10_ = _loc4_.findChildByName("item_desc");
               if(_loc10_ != null)
               {
                  _loc10_.caption = marketPlace != null ? "${" + marketPlace.getDescriptionLocalizationKey(_loc15_) + "}" : "";
               }
               _loc27_ = _loc4_.findChildByName("item_price");
               if(_loc27_ != null)
               {
                  _loc11_ = _loc2_.getLocalization("catalog.marketplace.offer.price_own_item");
                  _loc11_ = _loc11_.replace("%price%",_loc15_.price);
                  _loc27_.caption = _loc11_;
               }
               if(_loc15_.status == 1)
               {
                  _loc9_ = _loc4_.findChildByName("item_time");
                  if(_loc9_ != null)
                  {
                     _loc23_ = Math.max(1,_loc15_.timeLeftMinutes);
                     _loc16_ = Math.floor(_loc23_ / 60);
                     _loc18_ = _loc23_ - _loc16_ * 60;
                     _loc12_ = _loc18_ + " " + _loc2_.getLocalization("catalog.marketplace.offer.minutes");
                     if(_loc16_ > 0)
                     {
                        _loc12_ = _loc16_ + " " + _loc2_.getLocalization("catalog.marketplace.offer.hours") + " " + _loc12_;
                     }
                     _loc26_ = _loc2_.getLocalization("catalog.marketplace.offer.time_left");
                     _loc26_ = _loc26_.replace("%time%",_loc12_);
                     _loc9_.caption = _loc26_;
                  }
               }
               if(_loc15_.status == 2)
               {
                  _loc20_ = _loc4_.findChildByName("item_sold");
                  if(_loc20_ != null)
                  {
                     _loc20_.caption = getStatusText(_loc2_,_loc15_,"catalog.marketplace.offer.sold","catalog.marketplace.offer.sold_at");
                  }
               }
               if(_loc15_.status == 3)
               {
                  _loc14_ = _loc4_.findChildByName("item_expired");
                  if(_loc14_ != null)
                  {
                     _loc14_.caption = getStatusText(_loc2_,_loc15_,"catalog.marketplace.offer.expired","catalog.marketplace.offer.expired_at");
                  }
               }
               if(_loc15_.image == null)
               {
                  _loc6_ = getFurniImageResult(_loc15_.furniId,_loc15_.furniType,_loc15_.extraData);
                  if(_loc6_ != null)
                  {
                     if(_loc6_.data != null)
                     {
                        _loc15_.image = _loc6_.data as BitmapData;
                     }
                     else
                     {
                        _loc15_.imageCallback = _loc6_.id;
                        _loc4_.id = _loc6_.id;
                     }
                  }
               }
               if(_loc15_.image != null)
               {
                  _loc21_ = _loc4_.findChildByName("item_image") as _SafeCls_2133;
                  if(_loc21_ != null)
                  {
                     _loc8_ = new Point((_loc21_.width - _loc15_.image.width) / 2,(_loc21_.height - _loc15_.image.height) / 2);
                     _loc21_.bitmap = new BitmapData(_loc21_.width,_loc21_.height,true,0);
                     _loc21_.bitmap.copyPixels(_loc15_.image,_loc15_.image.rect,_loc8_);
                  }
               }
               if(_loc15_.isUniqueLimitedItem)
               {
                  _loc25_ = _loc4_.findChildByName("unique_item_background_bitmap");
                  _loc17_ = _SafeCls_2270(_loc4_.findChildByName("unique_item_overlay_widget"));
                  _loc24_ = ILimitedItemGridOverlayWidget(_loc17_.widget);
                  _loc24_.serialNumber = _loc15_.stuffData.uniqueSerialNumber;
                  _loc24_.animated = true;
                  _loc25_.visible = true;
                  _loc17_.visible = true;
               }
               if(_loc15_.stuffData && _loc15_.stuffData.rarityLevel >= 0)
               {
                  _loc22_ = _SafeCls_2270(_loc4_.findChildByName("rarity_item_overlay_widget"));
                  _loc3_ = IRarityItemGridOverlayWidget(_loc22_.widget);
                  _loc22_.visible = true;
                  _loc3_.rarityLevel = _loc15_.stuffData.rarityLevel;
               }
               _itemList.addListItem(_loc4_);
               _offerWindowsById.add(_loc15_.offerId,_loc4_);
               _loc4_.procedure = onGridEvent;
            }
            _loc19_++;
         }
         updateListSummary();
      }
      
      private function updateListSummary() : void
      {
         if(!marketPlace || !_allOffers || !_offers || !window)
         {
            return;
         }
         var _loc1_:_SafeCls_85 = marketPlace.localization;
         if(!_loc1_)
         {
            return;
         }
         updateStatusDisplay(2,_offers.length);
         showRedeemInfo(true);
         updateBottomActionButtons(_allOffers.length > 0);
      }
      
      public function displayMainView() : void
      {
         attachWidgetView("marketPlaceOwnItemsWidget");
         window.procedure = onWidgetEvent;
         _itemList = window.findChildByName("item_list") as IItemListWindow;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         var _loc5_:* = null;
         var _loc7_:_SafeCls_2133 = null;
         var _loc6_:Point = null;
         if(disposed || !marketPlace || !param2 || !_itemList || !_offers)
         {
            return;
         }
         var _loc4_:Array = [];
         if(_itemList.groupListItemsWithID(param1,_loc4_))
         {
            for each(_loc5_ in _loc4_)
            {
               if(_loc5_)
               {
                  _loc7_ = _loc5_.findChildByName("item_image") as _SafeCls_2133;
                  if(_loc7_ != null)
                  {
                     _loc7_.bitmap = new BitmapData(_loc7_.width,_loc7_.height,true,16777215);
                     _loc6_ = new Point((_loc7_.width - param2.width) / 2,(_loc7_.height - param2.height) / 2);
                     _loc7_.bitmap.copyPixels(param2,param2.rect,_loc6_,null,null,true);
                  }
                  _loc5_.id = 0;
               }
            }
         }
         for each(var _loc3_ in _offers)
         {
            if(_loc3_.imageCallback == param1)
            {
               _loc3_.imageCallback = 0;
               _loc3_.image = param2;
            }
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function getFurniImageResult(param1:int, param2:int, param3:String = null) : _SafeCls_2163
      {
         if(!page || !page.viewer || !page.viewer.roomEngine)
         {
            return null;
         }
         if(param2 == 1)
         {
            return page.viewer.roomEngine.getFurnitureIcon(param1,this);
         }
         if(param2 == 2)
         {
            return page.viewer.roomEngine.getWallItemIcon(param1,this,param3);
         }
         return null;
      }
      
      private function onGridEvent(param1:_SafeCls_1884, param2:_SafeCls_1728 = null) : void
      {
         var _loc4_:IItemListWindow = null;
         var _loc5_:int = 0;
         var _loc3_:MarketPlaceOfferData = null;
         if(param1.type == "WME_CLICK")
         {
            if(!marketPlace || !param2 || !window)
            {
               return;
            }
            if(param2.name == "pick_button")
            {
               _loc4_ = window.findChildByName("item_list") as IItemListWindow;
               if(_loc4_ == null)
               {
                  return;
               }
               _loc5_ = _loc4_.getListItemIndex(param1.window.parent);
               if(!_offers)
               {
                  return;
               }
               _loc3_ = _offers.getWithIndex(_loc5_) as MarketPlaceOfferData;
               if(_loc3_)
               {
                  marketPlace.redeemExpiredOffer(_loc3_.offerId);
               }
            }
         }
      }
      
      private function onWidgetEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:ITextFieldWindow = null;
         var _loc4_:int = 0;
         var _loc5_:WindowKeyboardEvent = null;
         if(param2 == null)
         {
            param2 = param1.target as _SafeCls_1728;
         }
         if(param1.type == "WME_CLICK")
         {
            if(!marketPlace || !param2)
            {
               return;
            }
            if(param2.name == "search_button")
            {
               performSearch();
            }
            if(param2.name == "cancel_search_btn" || param2.parent != null && param2.parent.name == "cancel_search_btn")
            {
               clearSearch();
            }
            if(param2.name == "recall_all_button")
            {
               marketPlace.windowManager.confirm("${shop.marketplace.recall.all.button}","${shop.marketplace.recall.all.items}",0,onRecallAllConfirm);
            }
            if(param2.name == "mark_as_seen_button")
            {
               marketPlace.windowManager.confirm("${shop.marketplace.mark.as.seen.button}","${shop.marketplace.mark.as.seen.items}",0,onMarkAsSeenConfirm);
            }
         }
         else if(param1.type == "WE_CHANGE")
         {
            _loc3_ = param2 as ITextFieldWindow;
            if(_loc3_ == null || _loc3_.name != "search_input")
            {
               return;
            }
            if(_loc3_.text.length > 40)
            {
               _loc3_.text = _loc3_.text.substr(0,40);
            }
            _loc3_.scrollH = 0;
            updateSearchUiState();
         }
         else if(param1.type == "WE_SELECTED")
         {
            if(_ignoreCategorySelectionEvents || !(param2 is _SafeCls_2308) || param2.name != "offer_category_dropmenu")
            {
               return;
            }
            _loc4_ = getCategoryForSelection(_SafeCls_2308(param2).selection);
            if(_loc4_ != _SafeStr_7182)
            {
               setSelectedCategory(_loc4_);
            }
         }
         else if(param1.type == "WKE_KEY_DOWN")
         {
            if(param2 is ITextFieldWindow && param2.name == "search_input")
            {
               _loc5_ = param1 as WindowKeyboardEvent;
               if(_loc5_ != null && _loc5_.keyCode == 13)
               {
                  performSearch();
               }
            }
         }
      }
      
      private function performSearch() : void
      {
         if(!window)
         {
            return;
         }
         var _loc1_:ITextFieldWindow = window.findChildByName("search_input") as ITextFieldWindow;
         if(_loc1_ == null)
         {
            return;
         }
         _SafeStr_7012 = normalizeSearchText(_loc1_.text);
         applySearchFilter();
      }
      
      private function clearSearch() : void
      {
         if(!window)
         {
            return;
         }
         var _loc1_:ITextFieldWindow = window.findChildByName("search_input") as ITextFieldWindow;
         if(_loc1_ != null)
         {
            _loc1_.text = "";
            _loc1_.scrollH = 0;
         }
         _SafeStr_7012 = "";
         updateSearchUiState();
         applySearchFilter();
      }
      
      private function matchesSearch(param1:MarketPlaceOfferData) : Boolean
      {
         if(_SafeStr_7012 == "")
         {
            return true;
         }
         return getOfferSearchText(param1).indexOf(_SafeStr_7012) >= 0;
      }
      
      private function getOfferSearchText(param1:MarketPlaceOfferData) : String
      {
         if(param1 == null || marketPlace == null || marketPlace.localization == null)
         {
            return "";
         }
         var _loc2_:_SafeCls_85 = marketPlace.localization;
         var _loc3_:String = marketPlace.getNameLocalizationKey(param1);
         var _loc4_:String = marketPlace.getDescriptionLocalizationKey(param1);
         var _loc6_:String = _loc2_.getLocalization(_loc3_,"");
         var _loc5_:String = _loc2_.getLocalization(_loc4_,"");
         return normalizeSearchText(_loc6_ + " " + _loc5_);
      }
      
      private function normalizeSearchText(param1:String) : String
      {
         return param1 == null ? "" : param1.toLowerCase();
      }
      
      private function updateSearchUiState() : void
      {
         if(!window)
         {
            return;
         }
         var _loc1_:ITextFieldWindow = window.findChildByName("search_input") as ITextFieldWindow;
         var _loc3_:_SafeCls_1728 = window.findChildByName("search_placeholder");
         var _loc2_:_SafeCls_1728 = window.findChildByName("cancel_search_btn");
         var _loc4_:Boolean = _loc1_ != null && _loc1_.text.length > 0;
         if(_loc3_ != null)
         {
            _loc3_.visible = !_loc4_;
         }
         if(_loc2_ != null)
         {
            _loc2_.visible = _loc4_;
         }
      }
      
      private function getStatusText(param1:_SafeCls_85, param2:MarketPlaceOfferData, param3:String, param4:String) : String
      {
         var _loc5_:String = param1.getLocalization(param3,"");
         if(param2 == null || isNaN(param2.statusTime) || param2.statusTime <= 0)
         {
            return _loc5_;
         }
         return param1.getLocalizationWithParams(param4,_loc5_,"timestamp",formatStatusTime(param2.statusTime));
      }
      
      private function formatStatusTime(param1:Number) : String
      {
         return new Date(param1).toLocaleString();
      }
      
      private function populateCategoryDropMenu() : void
      {
         if(!window || marketPlace == null || marketPlace.localization == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2308 = window.findChildByName("offer_category_dropmenu") as _SafeCls_2308;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc1_:_SafeCls_85 = marketPlace.localization;
         var _loc3_:Array = [];
         _loc3_.push(_loc1_.getLocalization("shop.marketplace.own.offers.category.open","OPEN"));
         _loc3_.push(_loc1_.getLocalization("shop.marketplace.own.offers.category.sold","SOLD"));
         _loc3_.push(_loc1_.getLocalization("shop.marketplace.own.offers.category.expired","EXPIRED"));
         _ignoreCategorySelectionEvents = true;
         _loc2_.populate(_loc3_);
         _loc2_.selection = getDropMenuSelectionForCategory(_SafeStr_7182);
         _ignoreCategorySelectionEvents = false;
      }
      
      private function setSelectedCategory(param1:int) : void
      {
         var _loc3_:_SafeCls_2308 = null;
         var _loc2_:int = 0;
         _SafeStr_7182 = param1;
         if(window != null)
         {
            _loc3_ = window.findChildByName("offer_category_dropmenu") as _SafeCls_2308;
            if(_loc3_ != null)
            {
               _loc2_ = getDropMenuSelectionForCategory(param1);
               if(_loc3_.selection != _loc2_)
               {
                  _ignoreCategorySelectionEvents = true;
                  _loc3_.selection = _loc2_;
                  _ignoreCategorySelectionEvents = false;
               }
            }
         }
         clearCurrentOffersView();
         updateBottomActionButtons(false);
         if(marketPlace != null)
         {
            marketPlace.requestOwnItems(param1);
         }
      }
      
      private function clearCurrentOffersView() : void
      {
         clearVisibleItems();
         if(_offers != null)
         {
            _offers.dispose();
            _offers = null;
         }
         _allOffers = null;
         updateStatusDisplay(1);
         showRedeemInfo(false);
      }
      
      private function getDropMenuSelectionForCategory(param1:int) : int
      {
         switch(param1 - 2)
         {
            case 0:
               return 1;
            case 1:
               return 2;
            default:
               return 0;
         }
      }
      
      private function getCategoryForSelection(param1:int) : int
      {
         switch(param1 - 1)
         {
            case 0:
               return 2;
            case 1:
               return 3;
            default:
               return 1;
         }
      }
      
      private function clearVisibleItems() : void
      {
         if(_itemList == null)
         {
            return;
         }
         _itemList.autoArrangeItems = false;
         while(_itemList.numListItems > 0)
         {
            recycleItemWindow(_itemList.removeListItemAt(0) as _SafeCls_1828);
         }
         _itemList.autoArrangeItems = true;
         if(_offerWindowsById != null)
         {
            _offerWindowsById.reset();
         }
      }
      
      private function claimItemWindow(param1:int) : _SafeCls_1828
      {
         var _loc2_:Vector.<_SafeCls_1828> = getItemPool(param1);
         if(_loc2_.length > 0)
         {
            return _loc2_.pop();
         }
         var _loc3_:_SafeCls_1828 = _itemTemplates.getValue(param1) as _SafeCls_1828;
         return _loc3_ == null ? null : _loc3_.clone() as _SafeCls_1828;
      }
      
      private function recycleItemWindow(param1:_SafeCls_1828) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:int = getStatusForWindow(param1);
         var _loc2_:Vector.<_SafeCls_1828> = getItemPool(_loc3_);
         if(_loc2_ == null || _loc2_.length >= 2000)
         {
            param1.dispose();
            return;
         }
         resetPooledWindow(param1);
         _loc2_.push(param1);
      }
      
      private function getItemPool(param1:int) : Vector.<_SafeCls_1828>
      {
         if(_itemPools == null || param1 < 0)
         {
            return null;
         }
         var _loc2_:Vector.<_SafeCls_1828> = _itemPools.getValue(param1) as Vector.<_SafeCls_1828>;
         if(_loc2_ == null)
         {
            _loc2_ = new Vector.<_SafeCls_1828>(0);
            _itemPools.add(param1,_loc2_);
         }
         return _loc2_;
      }
      
      private function disposeItemPool(param1:Vector.<_SafeCls_1828>) : void
      {
         if(param1 == null)
         {
            return;
         }
         for each(var _loc2_ in param1)
         {
            if(_loc2_ != null)
            {
               _loc2_.dispose();
            }
         }
         param1.length = 0;
      }
      
      private function resetPooledWindow(param1:_SafeCls_1828) : void
      {
         param1.id = 0;
         param1.procedure = null;
         var _loc4_:_SafeCls_2133 = param1.findChildByName("item_image") as _SafeCls_2133;
         if(_loc4_ != null)
         {
            _loc4_.bitmap = null;
         }
         var _loc5_:_SafeCls_1728 = param1.findChildByName("unique_item_background_bitmap");
         if(_loc5_ != null)
         {
            _loc5_.visible = false;
         }
         var _loc2_:_SafeCls_2270 = param1.findChildByName("unique_item_overlay_widget") as _SafeCls_2270;
         if(_loc2_ != null)
         {
            _loc2_.visible = false;
         }
         var _loc3_:_SafeCls_2270 = param1.findChildByName("rarity_item_overlay_widget") as _SafeCls_2270;
         if(_loc3_ != null)
         {
            _loc3_.visible = false;
         }
      }
      
      private function getStatusForWindow(param1:_SafeCls_1828) : int
      {
         if(param1 == null)
         {
            return -1;
         }
         switch(param1.name)
         {
            case "ongoing_item":
               return 1;
            case "sold_item":
               return 2;
            case "expired_item":
               return 3;
            default:
               return -1;
         }
      }
      
      private function onRecallAllConfirm(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.dispose();
         if(param2.type != "WE_OK" || marketPlace == null)
         {
            return;
         }
         marketPlace.recallAllOffers();
      }
      
      private function onMarkAsSeenConfirm(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.dispose();
         if(param2.type != "WE_OK" || marketPlace == null)
         {
            return;
         }
         marketPlace.clearOwnHistory(_SafeStr_7182);
      }
      
      public function updateStats() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_7012 = "_-L1y"
 * @identifier _SafeStr_7182 = "_-e1x"
 */
