package com.sulake.habbo.inventory.furni
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IInteractiveWindow;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.items._SafeCls_2039;
   import com.sulake.habbo.inventory.marketplace.MarketplaceModel;
   import com.sulake.habbo.inventory.wired_trading.requirements.WiredTradeRequirementsModel;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.object.data.MapStuffData;
   import com.sulake.habbo.room.preview.RoomPreviewer;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets.ILimitedItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets.IRarityItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets.IRoomPreviewerWidget;
   import com.sulake.room.utils.Vector3d;
   import flash.filters.GlowFilter;
   
   public class FurniView implements IInventoryView, _SafeCls_64
   {
      
      private static const STATE_NULL:int = 0;
      
      private static const STATE_INITIALIZING:int = 1;
      
      private static const STATE_EMPTY:int = 2;
      
      private static const STATE_CONTENT:int = 3;
      
      private static const UNSEEN_SYMBOL_MARGIN:int = 4;
      
      private static const MAIN_FILTER_IDS:Array = ["all","floor_items","wall_items","room_layout"];
      
      private var _SafeStr_9775:String = "";
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_5211:FurniGridView;
      
      private var _SafeStr_4570:FurniModel;
      
      private var _marketplace:MarketplaceModel;
      
      private var _roomEngine:IRoomEngine;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_6499:int = 0;
      
      private var _SafeStr_6020:ILimitedItemPreviewOverlayWidget;
      
      private var _SafeStr_6348:IRarityItemPreviewOverlayWidget;
      
      private var _SafeStr_4670:IItemListWindow;
      
      private var _SafeStr_6697:_SafeCls_2013;
      
      private var _SafeStr_8452:_SafeCls_2013;
      
      private var _SafeStr_8535:_SafeCls_2013;
      
      private var _offerInTradingButton:_SafeCls_2013;
      
      private var _offerInTradingCountButton:ITextFieldWindow;
      
      private var _SafeStr_8604:_SafeCls_2013;
      
      private var _SafeStr_8495:_SafeCls_2013;
      
      private var _SafeStr_8442:_SafeCls_2013;
      
      private var _SafeStr_4755:Boolean = false;
      
      private var _SafeStr_4816:RoomPreviewer;
      
      private var _SafeStr_8629:String = "all";
      
      private var _SafeStr_5811:String = "any";
      
      public function FurniView(param1:FurniModel, param2:MarketplaceModel, param3:_SafeCls_63, param4:_SafeCls_76, param5:IRoomEngine)
      {
         super();
         _SafeStr_4570 = param1;
         _marketplace = param2;
         _SafeStr_5517 = param4;
         _windowManager = param3;
         _roomEngine = param5;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_4550 && _SafeStr_4550.parent != null && _SafeStr_4550.visible;
      }
      
      public function get isInitialized() : Boolean
      {
         return _SafeStr_4755;
      }
      
      public function get currentPageItems() : Vector.<GroupItem>
      {
         return _SafeStr_5211 ? _SafeStr_5211.currentPageItems : null;
      }
      
      public function get grid() : FurniGridView
      {
         return _SafeStr_5211;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_4570 && _SafeStr_4570.controller)
            {
               _SafeStr_4570.controller.removeUpdateReceiver(this);
            }
            _SafeStr_4570 = null;
            _marketplace = null;
            _SafeStr_5517 = null;
            _windowManager = null;
            _roomEngine = null;
            if(_SafeStr_6020)
            {
               _SafeStr_6020.dispose();
               _SafeStr_6020 = null;
            }
            if(_SafeStr_6348)
            {
               _SafeStr_6348.dispose();
               _SafeStr_6348 = null;
            }
            if(_SafeStr_4550)
            {
               _SafeStr_4550.dispose();
               _SafeStr_4550 = null;
            }
            _disposed = true;
         }
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         if(!_SafeStr_4755)
         {
            init();
         }
         if(_SafeStr_4550 == null)
         {
            return null;
         }
         if(_SafeStr_4550.disposed)
         {
            return null;
         }
         updateActionButtons(false);
         return _SafeStr_4550;
      }
      
      public function setViewToState() : void
      {
         var _loc1_:int = 0;
         if(!_SafeStr_4570.isListInited())
         {
            _loc1_ = 1;
         }
         else if(!_SafeStr_4570.furniData || _SafeStr_4570.furniData.length == 0)
         {
            _loc1_ = 2;
         }
         else
         {
            _loc1_ = 3;
         }
         if(_SafeStr_6499 == _loc1_)
         {
            return;
         }
         _SafeStr_6499 = _loc1_;
         updateContainerVisibility();
      }
      
      public function clearViews() : void
      {
         updateActionView();
      }
      
      public function getFirstThumb() : _SafeCls_1828
      {
         return _SafeStr_5211 != null ? _SafeStr_5211.getFirstThumb() : null;
      }
      
      public function updateActionView() : void
      {
         var _loc4_:FurnitureItem = null;
         var _loc14_:IStaticBitmapWrapperWindow = null;
         var _loc18_:ITextWindow = null;
         var _loc16_:IRegionWindow = null;
         var _loc5_:String = null;
         var _loc10_:String = null;
         var _loc19_:String = null;
         var _loc8_:String = null;
         var _loc17_:String = null;
         var _loc3_:String = null;
         var _loc20_:String = null;
         var _loc12_:_SafeCls_2302 = null;
         var _loc9_:int = 0;
         var _loc1_:_SafeCls_2270 = null;
         var _loc11_:_SafeCls_2270 = null;
         var _loc13_:String = null;
         if(_SafeStr_4550 == null)
         {
            return;
         }
         if(_SafeStr_4550.disposed)
         {
            return;
         }
         updateContainerVisibility();
         var _loc6_:Boolean = false;
         var _loc7_:GroupItem = _SafeStr_4570.getSelectedItem();
         if(_loc7_ != null && _loc7_.peek() != null)
         {
            if(_loc7_.selectedItemIndex >= 0)
            {
               _loc4_ = _loc7_.getAt(_loc7_.selectedItemIndex);
               if(!_loc4_)
               {
                  _loc4_ = _loc7_.peek();
               }
            }
            else
            {
               _loc4_ = _loc7_.peek();
            }
            _loc6_ = true;
            _loc5_ = _roomEngine.getWallItemType(_loc4_.type);
            _SafeStr_4550.findChildByName("nextItemButton").visible = _SafeStr_4550.findChildByName("viewItemButton").visible = _loc5_ && _loc5_.indexOf("external_image_wallitem") != -1;
            _SafeStr_4550.findChildByName("furni_preview_widget").visible = true;
            _loc10_ = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_wall_type");
            _loc19_ = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_floor_type");
            _loc8_ = _roomEngine.getRoomStringValue(_roomEngine.activeRoomId,"room_landscape_type");
            _loc10_ = _loc10_ && _loc10_.length > 0 ? _loc10_ : "101";
            _loc19_ = _loc19_ && _loc19_.length > 0 ? _loc19_ : "101";
            _loc8_ = _loc8_ && _loc8_.length > 0 ? _loc8_ : "1.1";
            _SafeStr_4816.reset(false);
            _SafeStr_4816.updateObjectRoom(_loc19_,_loc10_,_loc8_);
            if(_loc4_.category == 2 || _loc4_.category == 3 || _loc4_.category == 4)
            {
               _SafeStr_4816.updateRoomWallsAndFloorVisibility(true,true);
               _loc17_ = _loc4_.category == 3 ? _loc7_.stuffData.getLegacyString() : _loc19_;
               _loc3_ = _loc4_.category == 2 ? _loc7_.stuffData.getLegacyString() : _loc10_;
               _loc20_ = _loc4_.category == 4 ? _loc7_.stuffData.getLegacyString() : _loc8_;
               _SafeStr_4816.updateObjectRoom(_loc17_,_loc3_,_loc20_);
               if(_loc4_.category == 4)
               {
                  _loc12_ = _SafeStr_4570.controller.getFurnitureDataByName("ads_twi_windw","i");
                  _SafeStr_4816.addWallItemIntoRoom(_loc12_.id,new Vector3d(90,0,0),_loc12_.customParams);
               }
            }
            else if(_loc7_.isWallItem)
            {
               _SafeStr_4816.updateRoomWallsAndFloorVisibility(true,true);
               _SafeStr_4816.addWallItemIntoRoom(_loc7_.type,new Vector3d(90,0,0),_loc4_.stuffData.getLegacyString());
            }
            else
            {
               _SafeStr_4816.updateRoomWallsAndFloorVisibility(false,true);
               _SafeStr_4816.addFurnitureIntoRoom(_loc7_.type,new Vector3d(90,0,0),_loc7_.stuffData,_loc7_.extra.toString());
            }
            _loc14_ = _SafeStr_4550.findChildByName("tradeable_icon") as IStaticBitmapWrapperWindow;
            _loc18_ = _SafeStr_4550.findChildByName("tradeable_number") as ITextWindow;
            _loc16_ = _SafeStr_4550.findChildByName("tradeable_info_region") as IRegionWindow;
            if(_loc14_ != null && _loc18_ != null && _loc16_ != null)
            {
               _loc9_ = _loc7_.getTradeableCount();
               if(_loc9_ == 0)
               {
                  _loc14_.assetUri = "inventory_furni_no_trade_icon";
                  _loc18_.visible = false;
                  _loc16_.toolTipCaption = "${inventory.furni.preview.not_tradeable}";
                  _loc18_.filters = [];
               }
               else
               {
                  _loc14_.assetUri = "inventory_furni_trade_icon";
                  _loc18_.visible = true;
                  _loc18_.text = String(_loc9_);
                  _loc16_.toolTipCaption = "${inventory.furni.preview.tradeable_amount}";
                  _loc18_.filters = [new GlowFilter(16777215,1,3,3,300)];
               }
            }
            _loc14_ = _SafeStr_4550.findChildByName("recyclable_icon") as IStaticBitmapWrapperWindow;
            _loc18_ = _SafeStr_4550.findChildByName("recyclable_number") as ITextWindow;
            _loc16_ = _SafeStr_4550.findChildByName("recyclable_info_region") as IRegionWindow;
            if(_loc14_ != null && _loc18_ != null && _loc16_ != null)
            {
               _loc9_ = _loc7_.getRecyclableCount();
               if(_loc9_ == 0)
               {
                  _loc14_.assetUri = "inventory_furni_no_recycle_icon";
                  _loc18_.visible = false;
                  _loc16_.toolTipCaption = "${inventory.furni.preview.not_recyclable}";
                  _loc18_.filters = [];
               }
               else
               {
                  _loc14_.assetUri = "inventory_furni_recycle_icon";
                  _loc18_.visible = true;
                  _loc18_.text = String(_loc9_);
                  _loc16_.toolTipCaption = "${inventory.furni.preview.recyclable_amount}";
                  _loc18_.filters = [new GlowFilter(16777215,1,3,3,300)];
               }
            }
            _loc1_ = _SafeCls_2270(_SafeStr_4550.findChildByName("unique_limited_item_overlay_widget"));
            if(_loc4_.stuffData && _loc4_.stuffData.uniqueSerialNumber > 0)
            {
               if(_SafeStr_6020 == null)
               {
                  _SafeStr_6020 = ILimitedItemPreviewOverlayWidget(_loc1_.widget);
               }
               _SafeStr_6020.serialNumber = _loc4_.stuffData.uniqueSerialNumber;
               _SafeStr_6020.seriesSize = _loc4_.stuffData.uniqueSeriesSize;
               _loc1_.visible = true;
            }
            else
            {
               _loc1_.visible = false;
            }
            _loc11_ = _SafeCls_2270(_SafeStr_4550.findChildByName("rarity_item_overlay_widget"));
            if(_loc4_.stuffData && _loc4_.stuffData.rarityLevel >= 0)
            {
               if(_SafeStr_6348 == null)
               {
                  _SafeStr_6348 = IRarityItemPreviewOverlayWidget(_loc11_.widget);
               }
               _SafeStr_6348.rarityLevel = _loc4_.stuffData.rarityLevel;
               _loc11_.visible = true;
            }
            else
            {
               _loc11_.visible = false;
            }
         }
         else
         {
            _SafeStr_4550.findChildByName("furni_preview_widget").visible = _SafeStr_4550.findChildByName("nextItemButton").visible = _SafeStr_4550.findChildByName("viewItemButton").visible = false;
            _loc14_ = _SafeStr_4550.findChildByName("tradeable_icon") as IStaticBitmapWrapperWindow;
            _loc18_ = _SafeStr_4550.findChildByName("tradeable_number") as ITextWindow;
            _loc16_ = _SafeStr_4550.findChildByName("tradeable_info_region") as IRegionWindow;
            if(_loc14_ && _loc18_ && _loc16_)
            {
               _loc14_.assetUri = "";
               _loc18_.visible = false;
            }
            _loc14_ = _SafeStr_4550.findChildByName("recyclable_icon") as IStaticBitmapWrapperWindow;
            _loc18_ = _SafeStr_4550.findChildByName("recyclable_number") as ITextWindow;
            _loc16_ = _SafeStr_4550.findChildByName("recyclable_info_region") as IRegionWindow;
            if(_loc14_ && _loc18_ && _loc16_)
            {
               _loc14_.assetUri = "";
               _loc18_.visible = false;
            }
         }
         var _loc2_:Boolean = _SafeStr_4570.isTradingOpen;
         updateActionButtons(_loc6_);
         if(_loc7_ && _loc4_)
         {
            _SafeStr_4550.findChildByName("furni_name").caption = _loc7_.name;
            if(_loc4_ && _roomEngine.getWallItemType(_loc4_.type) == "external_image_wallitem")
            {
               _SafeStr_4550.findChildByName("furni_description").caption = _loc4_.stuffData.getJSONValue("m");
            }
            else
            {
               _SafeStr_4550.findChildByName("furni_description").caption = _loc7_.description;
            }
         }
         else
         {
            _SafeStr_4550.findChildByName("furni_name").caption = "";
            _SafeStr_4550.findChildByName("furni_description").caption = "";
         }
         var _loc15_:ITextWindow = _SafeStr_4550.findChildByName("furni_extra") as ITextWindow;
         if(_loc15_ != null)
         {
            if(_loc4_ != null && _loc4_.stuffData != null)
            {
               if(_loc4_.stuffData.rarityLevel >= 0)
               {
                  _loc13_ = (_loc4_.stuffData as MapStuffData).getValue("rarity");
                  if(_loc13_ != null)
                  {
                     _windowManager.registerLocalizationParameter("inventory.rarity","rarity",String(_loc4_.stuffData.rarityLevel));
                     _loc15_.text = _SafeStr_4570.localization.getLocalization("inventory.rarity");
                     _loc15_.visible = true;
                  }
               }
               else if(_loc4_.stuffData.chestName != "")
               {
                  _loc15_.text = _SafeStr_4570.localization.getLocalizationWithParams("inventory.chest_name","","chest_name",_loc4_.stuffData.chestName);
                  _loc15_.visible = true;
               }
               else
               {
                  _loc15_.text = "";
                  _loc15_.visible = false;
               }
            }
            else
            {
               _loc15_.text = "";
               _loc15_.visible = false;
            }
         }
         updateRentedItem();
      }
      
      public function displayItemInfo(param1:GroupItem) : void
      {
         if(_SafeStr_4550 == null)
         {
            return;
         }
         if(_SafeStr_4550.disposed)
         {
            return;
         }
         var _loc2_:FurnitureItem = param1.peek();
         if(_loc2_.isWallItem)
         {
            _SafeStr_4816.addWallItemIntoRoom(_loc2_.type,new Vector3d(90,0,0),_loc2_.stuffData.getLegacyString());
         }
         else
         {
            _SafeStr_4816.addFurnitureIntoRoom(_loc2_.type,new Vector3d(90,0,0),_loc2_.stuffData);
         }
         _SafeStr_6697.disable();
         _offerInTradingButton.disable();
         _offerInTradingCountButton.disable();
      }
      
      public function addItems(param1:Vector.<GroupItem>) : void
      {
         if(_SafeStr_5211)
         {
            _SafeStr_5211.setItems(param1);
         }
      }
      
      public function updateGridFilters() : void
      {
         if(_SafeStr_4550 == null || Boolean(_SafeStr_4550.disposed))
         {
            return;
         }
         if(_SafeStr_4570.controller.getSubCategoryViewId() == "wired_trading" && _SafeStr_4570.controller.wiredTradingModel != null && _SafeStr_4570.controller.wiredTradingModel.running)
         {
            updateGridFiltersWired();
         }
         else
         {
            updateGridFiltersNormal();
         }
      }
      
      private function updateGridFiltersNormal() : void
      {
         var _loc5_:_SafeCls_2308 = _SafeStr_4550.findChildByName("filter.options") as _SafeCls_2308;
         var _loc3_:_SafeCls_2308 = _SafeStr_4550.findChildByName("placement.options") as _SafeCls_2308;
         var _loc4_:String = _SafeStr_4550.findChildByName("filter").caption;
         var _loc2_:String = getSelectedFilterId(_loc5_,MAIN_FILTER_IDS);
         var _loc1_:String = getSelectedFilterId(_loc3_,getTypeFilterIds(_loc2_));
         _SafeStr_8629 = _loc2_;
         _SafeStr_5811 = _loc1_;
         _SafeStr_5211.setFilter(_loc2_,_loc1_,_SafeStr_4570.showingRentedFurni,_SafeStr_4570.controller.mergeRentFurni,_loc4_,_SafeStr_4570.showingNfts);
      }
      
      private function updateGridFiltersWired() : void
      {
         var _loc4_:WiredTradeRequirementsModel = _SafeStr_4570.controller.wiredTradingModel.tradeRequirementsModel;
         var _loc6_:_SafeCls_2308 = _SafeStr_4550.findChildByName("filter.options") as _SafeCls_2308;
         var _loc3_:_SafeCls_2308 = _SafeStr_4550.findChildByName("placement.options") as _SafeCls_2308;
         var _loc5_:String = _SafeStr_4550.findChildByName("filter").caption;
         var _loc2_:String = getSelectedFilterId(_loc6_,MAIN_FILTER_IDS);
         var _loc1_:String = getSelectedFilterId(_loc3_,getTypeFilterIds(_loc2_));
         _SafeStr_8629 = _loc2_;
         _SafeStr_5811 = _loc1_;
         _SafeStr_5211.setFilterByWired(_loc2_,_loc1_,_loc5_,_loc4_);
      }
      
      public function resetFilters(param1:String) : void
      {
         var _loc2_:_SafeCls_2308 = null;
         if(_SafeStr_9775 != param1)
         {
            _loc2_ = _SafeStr_4550.findChildByName("filter.options") as _SafeCls_2308;
            _loc2_.selection = 0;
            populateTypeFilterOptions("all","any");
            _SafeStr_4550.findChildByName("filter").caption = "";
            _SafeStr_4550.findChildByName("clear_filter_button").visible = false;
         }
         _SafeStr_9775 = param1;
         updateGridFilters();
      }
      
      private function init() : void
      {
         _SafeStr_4550 = _SafeStr_4570.controller.view.getView("furni");
         _SafeStr_4550.enableLookupCache();
         _SafeStr_4550.visible = false;
         _SafeStr_4550.procedure = windowEventProc;
         var _loc1_:IItemGridWindow = _SafeStr_4550.findChildByName("item_grid") as IItemGridWindow;
         var _loc3_:IItemListWindow = _SafeStr_4550.findChildByName("item_grid_pages") as IItemListWindow;
         _SafeStr_5211 = new FurniGridView(_loc1_,_loc3_);
         populateFilterOptions();
         _SafeStr_4670 = _SafeStr_4550.findChildByName("preview_element_list") as IItemListWindow;
         _SafeStr_6697 = _SafeStr_4670.removeListItem(_SafeStr_4670.getListItemByName("placeinroom_btn")) as _SafeCls_2013;
         _SafeStr_8495 = _SafeStr_4670.removeListItem(_SafeStr_4670.getListItemByName("extendrent_btn")) as _SafeCls_2013;
         _SafeStr_8442 = _SafeStr_4670.removeListItem(_SafeStr_4670.getListItemByName("buyrenteditem_btn")) as _SafeCls_2013;
         _SafeStr_8452 = _SafeStr_4670.removeListItem(_SafeStr_4670.getListItemByName("goto_room_btn")) as _SafeCls_2013;
         _SafeStr_8604 = _SafeStr_4670.removeListItem(_SafeStr_4670.getListItemByName("use_btn")) as _SafeCls_2013;
         _offerInTradingCountButton = _SafeStr_4670.removeListItem(_SafeStr_4670.getListItemByName("offertotrade_cnt")) as ITextFieldWindow;
         _offerInTradingButton = _SafeStr_4670.removeListItem(_SafeStr_4670.getListItemByName("offertotrade_btn")) as _SafeCls_2013;
         _SafeStr_8535 = _SafeStr_4670.removeListItem(_SafeStr_4670.getListItemByName("sell_btn")) as _SafeCls_2013;
         var _loc2_:IRoomPreviewerWidget = (_SafeStr_4550.findChildByName("furni_preview_widget") as _SafeCls_2270).widget as IRoomPreviewerWidget;
         _SafeStr_4816 = _loc2_.roomPreviewer;
         _SafeStr_4570.controller.registerUpdateReceiver(this,1);
         setViewToState();
         _SafeStr_4755 = true;
      }
      
      private function fixPreviewHeightInTrading() : void
      {
         var _loc1_:_SafeCls_2270 = _SafeStr_4550.findChildByName("furni_preview_widget") as _SafeCls_2270;
         var _loc2_:IRoomPreviewerWidget = (_SafeStr_4550.findChildByName("furni_preview_widget") as _SafeCls_2270).widget as IRoomPreviewerWidget;
         _loc2_.roomPreviewer.modifyRoomCanvas(_loc1_.width,_loc1_.height);
      }
      
      private function updateActionButtons(param1:Boolean) : void
      {
         if(_SafeStr_4570.isTradingOpen)
         {
            fixPreviewHeightInTrading();
         }
         removeButtons();
         var _loc2_:Boolean = _SafeStr_4570.isTradingOpen;
         var _loc6_:GroupItem = _SafeStr_4570.getSelectedItem();
         var _loc3_:FurnitureItem = null;
         if(_loc6_)
         {
            _loc3_ = _loc6_.peek();
         }
         if(_loc3_ == null)
         {
            return;
         }
         var _loc10_:_SafeCls_2302 = _SafeStr_4570.controller.getFurnitureData(_loc3_.type,_loc3_.isWallItem ? "i" : "s");
         var _loc9_:Boolean = param1 && _marketplace && _marketplace.isEnabled && _loc3_.sellable && !_SafeStr_4570.controller.sessionData.isAccountSafetyLocked() && !_loc2_;
         var _loc5_:Boolean = _SafeStr_4570.isPrivateRoom && param1 && (_loc3_.category == 16 || _loc3_.category == 14 || _loc3_.category == 15 || _loc3_.category == 13 || _loc3_.category == 20);
         var _loc4_:Boolean = true;
         if(_loc3_.isRented)
         {
            if(_loc3_.flatId > -1)
            {
               _loc4_ = false;
            }
         }
         var _loc11_:Boolean = _loc3_.flatId > -1;
         var _loc7_:Boolean = _loc3_.isRented && _loc4_ && _loc10_ && _loc10_.rentCouldBeUsedForBuyout;
         var _loc8_:Boolean = _loc3_.isRented && _loc4_ && _loc10_ && _loc10_.purchaseCouldBeUsedForBuyout;
         if(_loc10_ && _loc10_.isExternalImageType)
         {
            _loc9_ = false;
         }
         updateButtonAvailability(_SafeStr_6697,!_loc2_ && _loc4_);
         updateButtonAvailability(_SafeStr_8495,!_loc2_ && _loc7_);
         updateButtonAvailability(_SafeStr_8442,!_loc2_ && _loc8_);
         updateButtonAvailability(_SafeStr_8452,!_loc2_ && _loc11_);
         updateButtonAvailability(_offerInTradingCountButton,_loc2_ && _SafeStr_4570.controller.getBoolean("multi.item.trading.enabled"));
         updateButtonAvailability(_offerInTradingButton,_loc2_);
         updateButtonAvailability(_SafeStr_8535,_loc9_);
         updateButtonAvailability(_SafeStr_8604,_loc5_);
         if(param1 && _SafeStr_4570.isPrivateRoom)
         {
            _SafeStr_6697.enable();
         }
         else
         {
            _SafeStr_6697.disable();
         }
         if(param1 && _loc6_ != null && _loc3_ != null && _SafeStr_4570.canUserOfferToTrade())
         {
            if(_loc6_.getUnlockedCount() && _loc3_.tradeable)
            {
               _offerInTradingButton.enable();
               _offerInTradingCountButton.enable();
            }
            else
            {
               _offerInTradingButton.disable();
               _offerInTradingCountButton.disable();
            }
         }
         else
         {
            _offerInTradingButton.disable();
            _offerInTradingCountButton.disable();
         }
      }
      
      private function updateButtonAvailability(param1:IInteractiveWindow, param2:Boolean) : void
      {
         if(_SafeStr_4670.getListItemByName(param1.name) == null)
         {
            if(param2)
            {
               _SafeStr_4670.addListItem(param1);
            }
         }
         else if(!param2)
         {
            _SafeStr_4670.removeListItem(param1);
         }
      }
      
      private function removeButtons() : void
      {
         _SafeStr_4670.removeListItem(_SafeStr_6697);
         _SafeStr_4670.removeListItem(_SafeStr_8495);
         _SafeStr_4670.removeListItem(_SafeStr_8442);
         _SafeStr_4670.removeListItem(_SafeStr_8452);
         _SafeStr_4670.removeListItem(_SafeStr_8604);
         _SafeStr_4670.removeListItem(_offerInTradingCountButton);
         _SafeStr_4670.removeListItem(_offerInTradingButton);
         _SafeStr_4670.removeListItem(_SafeStr_8535);
      }
      
      private function updateContainerVisibility() : void
      {
         if(!_SafeStr_4755)
         {
            return;
         }
         if(_SafeStr_4570.controller.currentCategoryId != "furni" && _SafeStr_4570.controller.currentCategoryId != "rentables")
         {
            return;
         }
         var _loc1_:_SafeCls_1828 = _SafeStr_4570.controller.view.loadingContainer;
         var _loc4_:_SafeCls_1828 = _SafeStr_4570.controller.view.emptyContainer;
         var _loc5_:_SafeCls_1828 = _SafeStr_4550.findChildByName("grid_container") as _SafeCls_1828;
         var _loc2_:_SafeCls_1828 = _SafeStr_4550.findChildByName("preview_container") as _SafeCls_1828;
         var _loc3_:_SafeCls_1828 = _SafeStr_4550.findChildByName("options_container") as _SafeCls_1828;
         switch(_SafeStr_6499 - 1)
         {
            case 0:
               if(_loc1_)
               {
                  _loc1_.visible = true;
               }
               if(_loc4_)
               {
                  _loc4_.visible = false;
               }
               _loc5_.visible = false;
               _loc2_.visible = false;
               _loc3_.visible = false;
               break;
            case 1:
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc4_)
               {
                  _loc4_.visible = true;
               }
               _loc5_.visible = false;
               _loc2_.visible = false;
               _loc3_.visible = false;
               break;
            case 2:
               if(_loc1_)
               {
                  _loc1_.visible = false;
               }
               if(_loc4_)
               {
                  _loc4_.visible = false;
               }
               _loc5_.visible = true;
               _loc2_.visible = true;
               _loc3_.visible = true;
         }
      }
      
      private function showNextPreviewItem() : void
      {
         _SafeStr_4570.getSelectedItem().selectedItemIndex++;
         updateActionView();
      }
      
      private function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:GroupItem = null;
         var _loc5_:FurnitureItem = null;
         var _loc7_:int = 0;
         var _loc8_:GroupItem = null;
         var _loc3_:_SafeCls_2039 = null;
         var _loc6_:WindowKeyboardEvent = null;
         var _loc9_:String = null;
         if(param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "placeinroom_btn":
               case "furni_preview_region":
                  if(!_SafeStr_4570.isTradingOpen)
                  {
                     _SafeStr_4570.requestSelectedFurniPlacement(false);
                  }
                  break;
               case "nextItemButton":
                  showNextPreviewItem();
                  break;
               case "viewItemButton":
                  _loc4_ = _SafeStr_4570.getSelectedItem();
                  _loc5_ = _loc4_.getAt(_loc4_.selectedItemIndex);
                  if(!_loc5_)
                  {
                     _loc5_ = _loc4_.peek();
                  }
                  _roomEngine.showUseProductSelection(_loc5_.ref,_loc5_.type,_loc5_.id);
                  break;
               case "goto_room_btn":
                  _SafeStr_4570.gotoRoom();
                  break;
               case "offertotrade_btn":
                  _loc7_ = Math.max(1,int(_offerInTradingCountButton.caption));
                  if(_loc7_ != int(_offerInTradingCountButton.caption))
                  {
                     _offerInTradingCountButton.caption = String(_loc7_);
                  }
                  _SafeStr_4570.requestSelectedFurniToTrading(_loc7_,_offerInTradingCountButton);
                  break;
               case "sell_btn":
                  _SafeStr_4570.requestSelectedFurniSelling();
                  break;
               case "use_btn":
                  _SafeStr_4570.showUseProductSelection();
                  break;
               case "extendrent_btn":
                  _SafeStr_4570.extendRentPeriod();
                  break;
               case "buyrenteditem_btn":
                  _SafeStr_4570.buyRentedItem();
                  break;
               case "clear_filter_button":
                  _SafeStr_4550.findChildByName("filter").caption = "";
                  param2.visible = false;
                  updateGridFilters();
                  break;
               default:
                  _SafeStr_4570.cancelFurniInMover();
            }
         }
         else if(param1.type == "WME_DOWN")
         {
            var _loc10_:String = param2.name;
            if("furni_preview_region" === _loc10_)
            {
               _loc8_ = _SafeStr_4570.getSelectedItem();
               if(_loc8_ == null)
               {
                  return;
               }
               _loc3_ = _loc8_.peek();
               if(_loc3_.category == 2 || _loc3_.category == 3 || _loc3_.category == 4)
               {
                  return;
               }
               if(!_SafeStr_4570.isTradingOpen)
               {
                  _SafeStr_4570.requestSelectedFurniPlacement(false);
               }
            }
         }
         else if(param1.type == "WKE_KEY_UP")
         {
            _loc6_ = param1 as WindowKeyboardEvent;
            _loc10_ = param2.name;
            if("filter" === _loc10_)
            {
               _SafeStr_4550.findChildByName("clear_filter_button").visible = param2.caption.length > 0;
               if(_loc6_.keyCode == 27)
               {
                  param2.caption = "";
                  _SafeStr_4550.findChildByName("clear_filter_button").visible = false;
                  updateGridFilters();
               }
               else if(_loc6_.keyCode == 13)
               {
                  updateGridFilters();
               }
            }
         }
         if(param1.type == "WE_SELECTED")
         {
            switch(param2.name)
            {
               case "filter.options":
                  _loc9_ = getSelectedFilterId(param2 as _SafeCls_2308,MAIN_FILTER_IDS);
                  populateTypeFilterOptions(_loc9_,getPreservedTypeFilter(_loc9_));
                  updateGridFilters();
                  break;
               case "placement.options":
                  updateGridFilters();
            }
         }
      }
      
      public function resetFilterOption() : void
      {
         var _loc1_:_SafeCls_2308 = null;
         if(_SafeStr_4550)
         {
            _loc1_ = _SafeStr_4550.findChildByName("filter.options") as _SafeCls_2308;
            _loc1_.selection = 0;
            populateTypeFilterOptions("all","any");
            updateGridFilters();
         }
      }
      
      private function populateFilterOptions() : void
      {
         var _loc3_:_SafeCls_2308 = _SafeStr_4550.findChildByName("filter.options") as _SafeCls_2308;
         var _loc1_:Array = [];
         for each(var _loc2_ in MAIN_FILTER_IDS)
         {
            _loc1_.push(getMainFilterLabel(_loc2_));
         }
         _loc3_.populate(_loc1_);
         _loc3_.selection = 0;
         populateTypeFilterOptions("all","any");
         _SafeStr_4550.findChildByName("filter").caption = "";
         _SafeStr_4550.findChildByName("items.shown").visible = false;
         _SafeStr_4550.invalidate();
      }
      
      private function populateTypeFilterOptions(param1:String, param2:String) : void
      {
         var _loc6_:_SafeCls_2308 = _SafeStr_4550.findChildByName("placement.options") as _SafeCls_2308;
         var _loc3_:Array = getTypeFilterIds(param1);
         var _loc5_:Array = [];
         for each(var _loc4_ in _loc3_)
         {
            _loc5_.push(getTypeFilterLabel(_loc4_));
         }
         _loc6_.populate(_loc5_);
         _loc6_.selection = findFilterIndex(_loc3_,param2);
      }
      
      private function getPreservedTypeFilter(param1:String) : String
      {
         return findFilterIndex(getTypeFilterIds(param1),_SafeStr_5811) >= 0 ? _SafeStr_5811 : "any";
      }
      
      private function getTypeFilterIds(param1:String) : Array
      {
         switch(param1)
         {
            case "all":
            case "floor_items":
               return ["any","sittable","layable","tiles_or_rugs","ltd","wired","credit_furni","clothes","pet_food","collectibles","tradable","non_tradable","recyclable"];
            case "wall_items":
               return ["any","windows","dimmers","stickies","paintings","collectibles","tradable","non_tradable","recyclable"];
            case "room_layout":
               return ["any","floors","wallpapers","landscape"];
            default:
               return ["any"];
         }
      }
      
      private function getSelectedFilterId(param1:_SafeCls_2308, param2:Array) : String
      {
         if(param2 == null || param2.length == 0)
         {
            return "";
         }
         var _loc3_:int = int(param1 != null ? param1.selection : 0);
         if(_loc3_ < 0 || _loc3_ >= param2.length)
         {
            _loc3_ = 0;
         }
         return String(param2[_loc3_]);
      }
      
      private function findFilterIndex(param1:Array, param2:String) : int
      {
         var _loc3_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] == param2)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return 0;
      }
      
      private function getMainFilterLabel(param1:String) : String
      {
         return _SafeStr_4570.controller.localization.getLocalization("inventory.furni.filter.main." + param1);
      }
      
      private function getTypeFilterLabel(param1:String) : String
      {
         return _SafeStr_4570.controller.localization.getLocalization("inventory.furni.filter.type." + param1);
      }
      
      public function updateRentedItem() : void
      {
         if(_SafeStr_4570 == null)
         {
            return;
         }
         var _loc2_:GroupItem = _SafeStr_4570.getSelectedItem();
         var _loc1_:FurnitureItem = null;
         if(_loc2_)
         {
            _loc1_ = _loc2_.peek();
         }
         if(_loc1_ == null)
         {
            return;
         }
         if(!_loc1_.isRented)
         {
            return;
         }
         var _loc3_:_SafeCls_1728 = _SafeStr_4550.findChildByName("furni_extra") as ITextWindow;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.visible = true;
         if(_loc1_.hasRentPeriodStarted)
         {
            _SafeStr_4570.controller.localization.registerParameter("inventory.rent.expiration","time",FriendlyTime.getFriendlyTime(_SafeStr_4570.controller.localization,_loc1_.secondsToExpiration));
            _loc3_.caption = _SafeStr_4570.controller.localization.getLocalization("inventory.rent.expiration");
         }
         else
         {
            _SafeStr_4570.controller.localization.registerParameter("inventory.rent.inactive","time",FriendlyTime.getFriendlyTime(_SafeStr_4570.controller.localization,_loc1_.secondsToExpiration));
            _loc3_.caption = _SafeStr_4570.controller.localization.getLocalization("inventory.rent.inactive");
         }
      }
      
      public function update(param1:uint) : void
      {
         if(_SafeStr_4816 != null)
         {
            _SafeStr_4816.updatePreviewRoomView();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4670 = "_-KZ"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_4816 = "_-Xo"
 * @identifier _SafeStr_5211 = "_-L1C"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_5811 = "_-d1h"
 * @identifier _SafeStr_6020 = "_-y1P"
 * @identifier _SafeStr_6348 = "_-a17"
 * @identifier _SafeStr_6499 = "_-P2q"
 * @identifier _SafeStr_6697 = "_-a1e"
 * @identifier _SafeStr_8442 = "_-O2Z"
 * @identifier _SafeStr_8452 = "_-42h"
 * @identifier _SafeStr_8495 = "_-SM"
 * @identifier _SafeStr_8535 = "_-E18"
 * @identifier _SafeStr_8604 = "_-U1L"
 * @identifier _SafeStr_8629 = "_-92s"
 * @identifier _SafeStr_9775 = "_-11S"
 */
