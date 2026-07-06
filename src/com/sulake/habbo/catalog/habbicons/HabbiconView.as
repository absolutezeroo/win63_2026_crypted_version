package com.sulake.habbo.catalog.habbicons
{
   import _SafePkg_1920._SafeCls_3291;
   import _SafePkg_1920._SafeCls_2626;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.purse._SafeCls_1938;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class HabbiconView implements _SafeCls_47, _SafeCls_64
   {
      
      private static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private var _SafeStr_4593:HabbiconController;
      
      private var _windowManager:_SafeCls_63;
      
      private var _window:_SafeCls_1828;
      
      private var _headerView:HabbiconAlbumHeaderView;
      
      private var _SafeStr_6487:HabbiconTabView;
      
      private var _SafeStr_5326:HabbiconSetRailView;
      
      private var _SafeStr_5076:HabbiconSetPageView;
      
      private var _SafeStr_5757:HabbiconCollectionTrayView;
      
      private var _SafeStr_4760:HabbiconPopupController;
      
      private var _SafeStr_6757:_SafeCls_1828;
      
      private var _emptyTileTemplate:_SafeCls_1828;
      
      private var _SafeStr_6629:_SafeCls_1828;
      
      private var _SafeStr_7178:_SafeCls_1828;
      
      private var _SafeStr_4666:HabbiconAlbumModel;
      
      private var _SafeStr_5409:String = "all_sets";
      
      private var _SafeStr_4682:HabbiconSetModel;
      
      private var _SafeStr_5012:HabbiconTileView;
      
      private var _SafeStr_9822:Boolean;
      
      private var _disposed:Boolean;
      
      public function HabbiconView(param1:HabbiconController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _window = _windowManager.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("habbicon_view_xml").content),1) as _SafeCls_1828;
         _window.center();
         extractTemplates();
         createChildViews();
         addEventListeners();
         _SafeStr_4593.registerUpdateReceiver(this,1);
         refreshWholeAlbum(false);
      }
      
      private function extractTemplates() : void
      {
         _SafeStr_6757 = setGrid.getGridItemByName("tile_template") as _SafeCls_1828;
         setGrid.removeGridItem(_SafeStr_6757);
         _emptyTileTemplate = setGrid.getGridItemByName("empty_tile_template") as _SafeCls_1828;
         setGrid.removeGridItem(_emptyTileTemplate);
         _SafeStr_6629 = trayGroupList.getListItemByName("tray_group_template") as _SafeCls_1828;
         _SafeStr_7178 = (_SafeStr_6629.findChildByName("tray_group_grid") as IItemGridWindow).getGridItemByName("tray_tile_template") as _SafeCls_1828;
      }
      
      private function createChildViews() : void
      {
         _headerView = new HabbiconAlbumHeaderView(_SafeStr_4593,albumHeader);
         _SafeStr_6487 = new HabbiconTabView(_window,onTabChanged);
         _SafeStr_5326 = new HabbiconSetRailView(allSetsContainer,onSetSelected);
         _SafeStr_5076 = new HabbiconSetPageView(_SafeStr_4593,setPageContainer,_SafeStr_6757,_emptyTileTemplate,onTileClicked);
         _SafeStr_5757 = new HabbiconCollectionTrayView(_SafeStr_4593,trayContainer,_SafeStr_6629,_SafeStr_7178,onTileClicked);
         _SafeStr_4760 = new HabbiconPopupController(_window,onPopupActionClicked,onPopupBuyClicked,onPopupHidden,isPointInsideAnyTile,_SafeStr_4593.configuration,_SafeStr_4593.localizationManager);
      }
      
      private function addEventListeners() : void
      {
         headerButtonClose.addEventListener("WME_CLICK",onWindowClose);
         _SafeStr_4593.addEventListener("hce_habbicon_status_changed",onControllerDataUpdated);
         _SafeStr_4593.addEventListener("hce_owned_habbicons_updated",onControllerDataUpdated);
         _SafeStr_4593.addEventListener("hce_shop_data_updated",onControllerDataUpdated);
      }
      
      private function removeEventListeners() : void
      {
         if(_window != null)
         {
            headerButtonClose.removeEventListener("WME_CLICK",onWindowClose);
         }
         if(_SafeStr_4593 != null)
         {
            _SafeStr_4593.removeEventListener("hce_habbicon_status_changed",onControllerDataUpdated);
            _SafeStr_4593.removeEventListener("hce_owned_habbicons_updated",onControllerDataUpdated);
            _SafeStr_4593.removeEventListener("hce_shop_data_updated",onControllerDataUpdated);
         }
      }
      
      private function onControllerDataUpdated(param1:HabbiconControllerEvent) : void
      {
         if(param1.habbiconId > 0)
         {
            refreshChangedHabbicon(param1.habbiconId,param1.collectionId,shouldAnimateProgress());
            return;
         }
         if(param1.type == "hce_owned_habbicons_updated" || param1.type == "hce_shop_data_updated")
         {
            if(_SafeStr_4666 == null || _SafeStr_4666.sets.length == 0)
            {
               refreshWholeAlbum(true);
            }
            else
            {
               refreshProgressFromController(shouldAnimateProgress());
            }
         }
      }
      
      private function rebuildAlbum(param1:Boolean) : void
      {
         var _loc2_:int = int(param1 && _SafeStr_4682 != null ? _SafeStr_4682.collectionId : 0);
         _SafeStr_4666 = buildAlbumFromController();
         _SafeStr_4682 = _loc2_ > 0 ? _SafeStr_4666.findSetByCollectionId(_loc2_) : null;
         if(_SafeStr_4682 == null && _SafeStr_4666.sets.length > 0)
         {
            _SafeStr_4682 = _SafeStr_4666.sets[0];
         }
      }
      
      private function refreshWholeAlbum(param1:Boolean) : void
      {
         hidePopupAndClearActiveTile();
         rebuildAlbum(param1);
         _headerView.refresh(_SafeStr_4666._SafeStr_4737,false);
         _SafeStr_5326.setSets(_SafeStr_4666.sets);
         _SafeStr_5326.setActiveSet(_SafeStr_4682);
         refreshActiveTabContent();
      }
      
      private function refreshChangedHabbicon(param1:int, param2:int, param3:Boolean) : void
      {
         var _loc11_:HabbiconSetModel = null;
         var _loc9_:HabbiconSetModel = null;
         var _loc10_:Boolean = param3 && _SafeStr_5409 == "all_sets";
         var _loc8_:Boolean = _SafeStr_4760.visible && _SafeStr_4760.activeTile != null && _SafeStr_4760.activeTile.item != null;
         var _loc5_:int = int(_loc8_ ? _SafeStr_4760.activeTile.item.habbiconId : 0);
         var _loc4_:HabbiconAlbumModel = buildAlbumFromController();
         var _loc7_:HabbiconEntryModel = _loc4_.findEntryByHabbiconId(param1);
         var _loc6_:HabbiconSetModel = param2 > 0 ? _loc4_.findSetByCollectionId(param2) : null;
         if(_loc6_ == null && _loc7_ != null)
         {
            _loc6_ = _loc4_.findSetByCollectionId(_loc7_.collectionId);
         }
         if(_SafeStr_4666 == null || _loc6_ == null)
         {
            refreshWholeAlbum(true);
            return;
         }
         _loc11_ = _SafeStr_4666.findSetByCollectionId(_loc6_.collectionId);
         if(_loc11_ == null)
         {
            refreshWholeAlbum(true);
            return;
         }
         _SafeStr_4666._SafeStr_4737 = _loc4_._SafeStr_4737;
         _SafeStr_4666._SafeStr_5959 = _loc4_._SafeStr_5959;
         _SafeStr_4666.favouriteGroups = _loc4_.favouriteGroups;
         copySetState(_loc11_,_loc6_);
         _loc9_ = _loc11_;
         _headerView.refresh(_SafeStr_4666._SafeStr_4737,param3);
         _SafeStr_5326.setActiveSet(_SafeStr_4682);
         if(_loc9_ != null)
         {
            _SafeStr_5326.refreshSet(_loc9_,_loc10_);
         }
         if(_SafeStr_5409 == "all_sets")
         {
            refreshActiveSetChange(_loc9_,_loc7_,_loc10_);
            if(_loc8_ && _loc5_ == param1 && _SafeStr_4760.activeTile != null && _SafeStr_4760.activeTile.item != null)
            {
               _SafeStr_4760.showForTile(_SafeStr_4760.activeTile);
            }
            return;
         }
         hidePopupAndClearActiveTile();
         refreshActiveTabContent();
      }
      
      private function refreshProgressFromController(param1:Boolean) : void
      {
         var _loc7_:HabbiconSetModel = null;
         var _loc3_:Boolean = false;
         var _loc4_:Boolean = false;
         var _loc2_:HabbiconAlbumModel = buildAlbumFromController();
         var _loc6_:Boolean = param1 && _SafeStr_5409 == "all_sets";
         if(_loc2_.sets.length == 0)
         {
            return;
         }
         if(albumStatsChanged(_SafeStr_4666._SafeStr_4737,_loc2_._SafeStr_4737))
         {
            _SafeStr_4666._SafeStr_4737 = _loc2_._SafeStr_4737;
            _headerView.refresh(_SafeStr_4666._SafeStr_4737,param1);
         }
         else
         {
            _SafeStr_4666._SafeStr_4737 = _loc2_._SafeStr_4737;
         }
         _SafeStr_4666._SafeStr_5959 = _loc2_._SafeStr_5959;
         _SafeStr_4666.favouriteGroups = _loc2_.favouriteGroups;
         for each(var _loc5_ in _loc2_.sets)
         {
            _loc7_ = _SafeStr_4666.findSetByCollectionId(_loc5_.collectionId);
            if(_loc7_ != null)
            {
               _loc3_ = _loc7_.completed != _loc5_.completed || _loc7_.total != _loc5_.total;
               _loc4_ = setRewardPanelChanged(_loc7_,_loc5_);
               copySetState(_loc7_,_loc5_);
               if(_loc3_)
               {
                  _SafeStr_5326.refreshSet(_loc7_,_loc6_);
                  if(_SafeStr_4682 != null && _SafeStr_4682.collectionId == _loc7_.collectionId)
                  {
                     _SafeStr_5076.refreshProgress(_SafeStr_4682,_loc6_);
                  }
               }
               if(_loc3_ || _loc4_)
               {
                  if(_SafeStr_4682 != null && _SafeStr_4682.collectionId == _loc7_.collectionId)
                  {
                     _SafeStr_5076.refreshReward(_SafeStr_4682,_loc6_);
                  }
               }
            }
         }
      }
      
      private function albumStatsChanged(param1:HabbiconAlbumStats, param2:HabbiconAlbumStats) : Boolean
      {
         return param1 == null || param2 == null || param1.ownedHabbicons != param2.ownedHabbicons || param1.completedSets != param2.completedSets || param1.collected != param2.collected || param1.total != param2.total;
      }
      
      private function setRewardPanelChanged(param1:HabbiconSetModel, param2:HabbiconSetModel) : Boolean
      {
         return param1 == null || param2 == null || param1.canBuy != param2.canBuy || param1.priceCredits != param2.priceCredits || param1.priceActivityPoints != param2.priceActivityPoints || param1.activityPointType != param2.activityPointType || rewardHabbiconChanged(param1.rewardHabbicon,param2.rewardHabbicon);
      }
      
      private function rewardHabbiconChanged(param1:HabbiconEntryModel, param2:HabbiconEntryModel) : Boolean
      {
         if(param1 == null || param2 == null)
         {
            return param1 != param2;
         }
         return param1.habbiconId != param2.habbiconId || param1.state != param2.state || param1.owned != param2.owned || param1.favorite != param2.favorite || param1.claimable != param2.claimable;
      }
      
      private function copySetState(param1:HabbiconSetModel, param2:HabbiconSetModel) : void
      {
         param1.id = param2.id;
         param1.collectionId = param2.collectionId;
         param1.name = param2.name;
         param1.title = param2.title;
         param1.description = param2.description;
         param1._SafeStr_6778 = param2._SafeStr_6778;
         param1.habbicons = param2.habbicons;
         param1.rewardHabbicon = param2.rewardHabbicon;
         param1.completed = param2.completed;
         param1.total = param2.total;
         param1.priceCredits = param2.priceCredits;
         param1.priceActivityPoints = param2.priceActivityPoints;
         param1.activityPointType = param2.activityPointType;
         param1.canBuy = param2.canBuy;
      }
      
      private function refreshActiveSetChange(param1:HabbiconSetModel, param2:HabbiconEntryModel, param3:Boolean) : void
      {
         if(_SafeStr_4682 == null || param1 == null || _SafeStr_4682.collectionId != param1.collectionId)
         {
            return;
         }
         _SafeStr_5076.refreshProgress(_SafeStr_4682,param3);
         _SafeStr_5076.refreshReward(_SafeStr_4682,param3);
         if(param2 != null && !param2.isReward)
         {
            _SafeStr_5076.refreshEntry(param2);
         }
      }
      
      private function refreshActiveTabContent() : void
      {
         if(_SafeStr_4666 == null)
         {
            return;
         }
         if(_SafeStr_5409 == "all_sets")
         {
            allSetsContainer.visible = true;
            trayContainer.visible = false;
            _SafeStr_5076.refresh(_SafeStr_4682,false);
         }
         else if(_SafeStr_5409 == "owned")
         {
            allSetsContainer.visible = false;
            trayContainer.visible = true;
            _SafeStr_5757.refresh(_SafeStr_5409,_SafeStr_4666._SafeStr_5959);
         }
         else if(_SafeStr_5409 == "favourited")
         {
            allSetsContainer.visible = false;
            trayContainer.visible = true;
            _SafeStr_5757.refresh(_SafeStr_5409,_SafeStr_4666.favouriteGroups);
         }
      }
      
      private function selectSet(param1:HabbiconSetModel) : void
      {
         _SafeStr_4682 = param1;
         hidePopupAndClearActiveTile();
         _SafeStr_5326.setActiveSet(_SafeStr_4682);
         if(_SafeStr_5409 == "all_sets")
         {
            _SafeStr_5076.refresh(_SafeStr_4682,false);
         }
      }
      
      private function onTabChanged(param1:String) : void
      {
         _SafeStr_5409 = param1;
         hidePopupAndClearActiveTile();
         allSetsContainer.visible = param1 == "all_sets";
         trayContainer.visible = param1 != "all_sets";
         if(param1 == "owned")
         {
            _SafeStr_5757.refresh(param1,_SafeStr_4666._SafeStr_5959);
         }
         else if(param1 == "favourited")
         {
            _SafeStr_5757.refresh(param1,_SafeStr_4666.favouriteGroups);
         }
         else
         {
            _SafeStr_5076.refresh(_SafeStr_4682,false);
         }
      }
      
      private function onSetSelected(param1:HabbiconSetModel) : void
      {
         selectSet(param1);
      }
      
      private function onTileClicked(param1:HabbiconTileView) : void
      {
         if(param1 == null || param1.item == null)
         {
            return;
         }
         if(_SafeStr_5012 != null && _SafeStr_5012 != param1)
         {
            _SafeStr_5012.setActive(false);
         }
         _SafeStr_5012 = param1;
         _SafeStr_5012.setActive(true);
         if(!param1.item.isReward && !param1.item.owned && !param1.item.claimable)
         {
            _SafeStr_4593.getHabbiconInfo(param1.item.habbiconId);
         }
         _SafeStr_4760.showForTile(param1);
      }
      
      private function onPopupActionClicked(param1:HabbiconTileView, param2:String) : void
      {
         if(param1 == null || param1.item == null)
         {
            return;
         }
         switch(param2)
         {
            case "claim":
               if(param1.item.claimable)
               {
                  _SafeStr_4593.claimHabbicon(param1.item.habbiconId);
               }
               break;
            case "add_favorite":
               if(param1.item.owned)
               {
                  _SafeStr_4593.favoriteHabbicon(param1.item.habbiconId);
               }
               break;
            case "remove_favorite":
               if(param1.item.favorite)
               {
                  _SafeStr_4593.unfavoriteHabbicon(param1.item.habbiconId);
               }
         }
      }
      
      private function onPopupBuyClicked(param1:HabbiconTileView) : void
      {
         if(param1 == null || param1.item == null)
         {
            return;
         }
         if(param1.item.purchasable && hasHabbiconPrice(param1.item))
         {
            _SafeStr_4593.openHabbiconPurchaseConfirmation(param1.item);
            hidePopupAndClearActiveTile();
         }
      }
      
      private function onPopupHidden() : void
      {
         clearActiveTile();
      }
      
      private function hidePopupAndClearActiveTile() : void
      {
         if(_SafeStr_4760 != null)
         {
            _SafeStr_4760.hide(false);
         }
         clearActiveTile();
      }
      
      private function clearActiveTile() : void
      {
         if(_SafeStr_5012 != null)
         {
            _SafeStr_5012.setActive(false);
            _SafeStr_5012 = null;
         }
      }
      
      private function buildAlbumFromController() : HabbiconAlbumModel
      {
         var _loc6_:* = null;
         var _loc2_:HabbiconSetModel = null;
         var _loc4_:* = null;
         var _loc1_:HabbiconEntryModel = null;
         var _loc5_:HabbiconAlbumModel = new HabbiconAlbumModel();
         var _loc3_:Vector.<_SafeCls_3291> = _SafeStr_4593.shopCollections;
         if(_loc3_ == null || _loc3_.length == 0)
         {
            return _loc5_;
         }
         for each(_loc6_ in _loc3_)
         {
            if(_loc6_ != null)
            {
               _loc2_ = new HabbiconSetModel();
               _loc2_.collectionId = _loc6_.collectionId;
               _loc2_.id = "collection_" + _loc6_.collectionId;
               _loc2_.name = _loc6_.name;
               _loc2_.title = resolveCollectionTitle(_loc6_);
               _loc2_.description = resolveCollectionDescription(_loc6_);
               _loc2_.priceCredits = _loc6_.priceCredits;
               _loc2_.priceActivityPoints = _loc6_.priceActivityPoints;
               _loc2_.activityPointType = _loc6_.activityPointType;
               _loc2_._SafeStr_6778 = HabbiconAssetManager.getCollectionIconBitmap(_loc6_.collectionId);
               if(_loc6_.habbicons != null)
               {
                  for each(_loc4_ in _loc6_.habbicons)
                  {
                     _loc1_ = createEntryFromData(_loc4_,_loc2_);
                     if(_loc1_ != null)
                     {
                        _loc2_.habbicons.push(_loc1_);
                     }
                  }
               }
               _loc2_.rewardHabbicon = createRewardEntry(_loc6_,_loc2_);
               _loc2_.canBuy = (_loc6_.priceCredits > 0 || _loc6_.priceActivityPoints > 0) && !_loc6_.completed;
               updateSetProgress(_loc2_);
               _loc5_.sets.push(_loc2_);
            }
         }
         updateAlbumStats(_loc5_);
         _loc5_._SafeStr_5959 = createTrayGroups(_loc5_,false);
         _loc5_.favouriteGroups = createFavouriteTrayGroups(_loc5_);
         return _loc5_;
      }
      
      private function createEntryFromData(param1:_SafeCls_2626, param2:HabbiconSetModel) : HabbiconEntryModel
      {
         var _loc3_:HabbiconEntryModel = null;
         if(param1 == null)
         {
            return null;
         }
         _loc3_ = new HabbiconEntryModel();
         _loc3_.id = String(param1.habbiconId);
         _loc3_.habbiconId = param1.habbiconId;
         _loc3_.collectionId = param1.collectionId;
         _loc3_.collectionName = param2.name;
         _loc3_.collectionTitle = param2.title;
         _loc3_.name = resolveHabbiconDisplayName(param1.habbiconId,param1.name);
         _loc3_.description = "Server-driven habbicon state and price.";
         _loc3_._SafeStr_10184 = param2.habbicons.length;
         _loc3_.state = param1.state;
         _loc3_.favorite = _loc3_.state == 3;
         _loc3_.owned = _loc3_.favorite || _loc3_.state == 2;
         _loc3_.claimable = _loc3_.state == 1;
         _loc3_.isReward = false;
         _loc3_.priceCredits = param1.priceCredits;
         _loc3_.priceActivityPoints = param1.priceActivityPoints;
         _loc3_.activityPointType = param1.activityPointType;
         _loc3_.purchasable = _loc3_.state == 0 && hasHabbiconPrice(_loc3_);
         _loc3_.color = seededColor(_loc3_.habbiconId * 37 + _loc3_.collectionId * 11);
         return _loc3_;
      }
      
      private function createRewardEntry(param1:_SafeCls_3291, param2:HabbiconSetModel) : HabbiconEntryModel
      {
         var _loc3_:HabbiconEntryModel = null;
         var _loc4_:int = 0;
         if(param1._SafeStr_5049 <= 0)
         {
            return null;
         }
         _loc4_ = param1._SafeStr_7245;
         _loc3_ = new HabbiconEntryModel();
         _loc3_.id = "reward_" + param1._SafeStr_5049;
         _loc3_.habbiconId = param1._SafeStr_5049;
         _loc3_.collectionId = param1.collectionId;
         _loc3_.collectionName = param2.name;
         _loc3_.collectionTitle = param2.title;
         _loc3_.name = resolveHabbiconDisplayName(param1._SafeStr_5049);
         _loc3_.description = "Collection reward habbicon.";
         _loc3_._SafeStr_10184 = param2.habbicons.length;
         _loc3_.state = _loc4_;
         _loc3_.favorite = _loc4_ == 3;
         _loc3_.owned = _loc3_.favorite || _loc4_ == 2;
         _loc3_.claimable = _loc4_ == 1;
         _loc3_.purchasable = false;
         _loc3_.isReward = true;
         _loc3_.priceCredits = 0;
         _loc3_.priceActivityPoints = 0;
         _loc3_.activityPointType = param1.activityPointType;
         _loc3_.color = seededColor(_loc3_.habbiconId * 37 + _loc3_.collectionId * 11);
         return _loc3_;
      }
      
      private function createTrayGroups(param1:HabbiconAlbumModel, param2:Boolean) : Vector.<HabbiconSetModel>
      {
         var _loc3_:* = undefined;
         var _loc4_:* = null;
         var _loc6_:Vector.<HabbiconSetModel> = new Vector.<HabbiconSetModel>(0);
         for each(var _loc5_ in param1.sets)
         {
            _loc3_ = new Vector.<HabbiconEntryModel>(0);
            for each(_loc4_ in _loc5_.habbicons)
            {
               if(param2 ? _loc4_.favorite : _loc4_.owned)
               {
                  _loc3_.push(_loc4_);
               }
            }
            if(_loc5_.rewardHabbicon != null && (param2 ? _loc5_.rewardHabbicon.favorite : _loc5_.rewardHabbicon.owned))
            {
               _loc3_.push(_loc5_.rewardHabbicon);
            }
            if(_loc3_.length > 0)
            {
               _loc6_.push(createTrayGroup(_loc5_,_loc3_));
            }
         }
         return _loc6_;
      }
      
      private function createFavouriteTrayGroups(param1:HabbiconAlbumModel) : Vector.<HabbiconSetModel>
      {
         var _loc3_:* = null;
         var _loc6_:HabbiconSetModel = null;
         var _loc5_:Vector.<HabbiconSetModel> = new Vector.<HabbiconSetModel>(0);
         var _loc2_:Vector.<HabbiconEntryModel> = new Vector.<HabbiconEntryModel>(0);
         for each(var _loc4_ in param1.sets)
         {
            for each(_loc3_ in _loc4_.habbicons)
            {
               if(_loc3_.favorite)
               {
                  _loc2_.push(_loc3_);
               }
            }
            if(_loc4_.rewardHabbicon != null && _loc4_.rewardHabbicon.favorite)
            {
               _loc2_.push(_loc4_.rewardHabbicon);
            }
         }
         if(_loc2_.length > 0)
         {
            _loc6_ = new HabbiconSetModel();
            _loc6_.id = "favourited";
            _loc6_.name = "favourited";
            _loc6_.title = "${habbicons.favourites.title}";
            _loc6_.habbicons = _loc2_;
            _loc5_.push(_loc6_);
         }
         return _loc5_;
      }
      
      private function createTrayGroup(param1:HabbiconSetModel, param2:Vector.<HabbiconEntryModel>) : HabbiconSetModel
      {
         var _loc3_:HabbiconSetModel = new HabbiconSetModel();
         _loc3_.id = param1.id;
         _loc3_.collectionId = param1.collectionId;
         _loc3_.name = param1.name;
         _loc3_.title = param1.title;
         _loc3_.description = param1.description;
         _loc3_._SafeStr_6778 = param1._SafeStr_6778;
         _loc3_.habbicons = param2;
         _loc3_.rewardHabbicon = null;
         _loc3_.completed = param1.completed;
         _loc3_.total = param1.total;
         _loc3_.priceCredits = param1.priceCredits;
         _loc3_.priceActivityPoints = param1.priceActivityPoints;
         _loc3_.activityPointType = param1.activityPointType;
         _loc3_.canBuy = param1.canBuy;
         return _loc3_;
      }
      
      private function updateSetProgress(param1:HabbiconSetModel) : void
      {
         param1.completed = 0;
         param1.total = 0;
         for each(var _loc2_ in param1.habbicons)
         {
            if(!_loc2_.isReward)
            {
               param1.total++;
               if(_loc2_.owned || _loc2_.claimable)
               {
                  param1.completed++;
               }
            }
         }
      }
      
      private function updateAlbumStats(param1:HabbiconAlbumModel) : void
      {
         param1._SafeStr_4737 = new HabbiconAlbumStats();
         for each(var _loc3_ in param1.sets)
         {
            param1._SafeStr_4737.total += _loc3_.total;
            param1._SafeStr_4737.collected += _loc3_.completed;
            if(_loc3_.complete)
            {
               param1._SafeStr_4737.completedSets++;
            }
            for each(var _loc2_ in _loc3_.habbicons)
            {
               if(_loc2_.owned)
               {
                  param1._SafeStr_4737.ownedHabbicons++;
               }
            }
            if(_loc3_.rewardHabbicon != null)
            {
               param1._SafeStr_4737.total++;
               if(_loc3_.rewardHabbicon.owned)
               {
                  param1._SafeStr_4737.collected++;
                  param1._SafeStr_4737.ownedHabbicons++;
               }
            }
         }
      }
      
      private function resolveCollectionTitle(param1:_SafeCls_3291) : String
      {
         if(param1 == null || param1.name == null || param1.name.length == 0)
         {
            return "Habbicon Collection";
         }
         return localize("habbicon_collection_" + param1.name.toLowerCase() + "_name",param1.name);
      }
      
      private function resolveCollectionDescription(param1:_SafeCls_3291) : String
      {
         if(param1 == null || param1.name == null || param1.name.length == 0)
         {
            return "";
         }
         return localize("habbicon_collection_" + param1.name.toLowerCase() + "_description",param1.name + " set description");
      }
      
      private function resolveHabbiconDisplayName(param1:int, param2:String = null) : String
      {
         var _loc3_:String = resolveHabbiconKey(param1,param2);
         if(_loc3_ == null || _loc3_.length == 0)
         {
            return "Habbicon";
         }
         return localize("habbicon_" + _loc3_.toLowerCase() + "_name",param2 != null && param2.length > 0 ? param2 : "Habbicon");
      }
      
      private function resolveHabbiconKey(param1:int, param2:String = null) : String
      {
         var _loc3_:String = HabbiconAssetManager.getHabbiconNameKey(param1);
         return _loc3_ != null && _loc3_.length > 0 ? _loc3_ : param2 ?? "";
      }
      
      private function localize(param1:String, param2:String) : String
      {
         var _loc3_:_SafeCls_85 = _SafeStr_4593 != null ? _SafeStr_4593.localizationManager : null;
         var _loc4_:String = _loc3_ != null ? _loc3_.getLocalization(param1,param2) : param2;
         return _loc4_ != null && _loc4_.length > 0 ? _loc4_ : param2;
      }
      
      private function formatPrice(param1:int, param2:int) : String
      {
         if(param1 > 0 && param2 > 0)
         {
            return param1 + "c + " + param2;
         }
         if(param1 > 0)
         {
            return param1.toString();
         }
         return Math.max(0,param2).toString();
      }
      
      private function hasHabbiconPrice(param1:HabbiconEntryModel) : Boolean
      {
         return param1 != null && (param1.priceCredits > 0 || param1.priceActivityPoints > 0);
      }
      
      private function getPriceIconStyle(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:int = param2 > 0 ? param3 : 7;
         return _SafeCls_1938.getIconStyleFor(_loc4_,_SafeStr_4593.configuration,false);
      }
      
      private function seededColor(param1:int) : uint
      {
         var _loc2_:int = param1 % 6;
         switch(_loc2_)
         {
            case 0:
               return 16371247;
            case 1:
               return 15964719;
            case 2:
               return 15695663;
            case 3:
               return 9358143;
            case 4:
               return 5095656;
            default:
               return 12813557;
         }
      }
      
      private function onWindowClose(param1:WindowMouseEvent) : void
      {
         hideWindow();
      }
      
      private function hideWindow() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_SafeStr_4760 != null)
         {
            _SafeStr_4760.hide();
            _SafeStr_4760.detachFromStage();
         }
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function showWindow() : void
      {
         var _loc1_:_SafeCls_1829 = _windowManager != null ? _windowManager.getDesktop(1) : null;
         if(_windowManager != null && _window != null && _window.parent == null && _loc1_ != null)
         {
            _loc1_.addChild(_window);
         }
         if(_SafeStr_4760 != null && _loc1_ != null)
         {
            _SafeStr_4760.attachToDesktop(_loc1_);
         }
         if(!_SafeStr_9822)
         {
            _SafeStr_6487.select("all_sets");
            onTabChanged("all_sets");
            _SafeStr_9822 = true;
         }
         if(_window != null)
         {
            _window.activate();
         }
      }
      
      public function update(param1:uint) : void
      {
         if(!shouldAnimateProgress())
         {
            return;
         }
         _headerView.update(param1);
         if(_SafeStr_5409 == "all_sets")
         {
            _SafeStr_5326.update(param1);
            _SafeStr_5076.update(param1);
         }
      }
      
      private function shouldAnimateProgress() : Boolean
      {
         return _window != null && _window.parent != null;
      }
      
      private function isPointInsideAnyTile(param1:Point) : Boolean
      {
         return _SafeStr_5012 != null && _SafeStr_5012.window != null && Boolean(_SafeStr_5012.window.visible) && isPointInsideWindow(_SafeStr_5012.window,param1);
      }
      
      private function isPointInsideWindow(param1:_SafeCls_1728, param2:Point) : Boolean
      {
         if(!param1 || !param2)
         {
            return false;
         }
         var _loc3_:Rectangle = new Rectangle();
         param1.getGlobalRectangle(_loc3_);
         return _loc3_.containsPoint(param2);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         hideWindow();
         removeEventListeners();
         _SafeStr_4593.removeUpdateReceiver(this);
         if(_headerView != null)
         {
            _headerView.dispose();
            _headerView = null;
         }
         if(_SafeStr_6487 != null)
         {
            _SafeStr_6487.dispose();
            _SafeStr_6487 = null;
         }
         if(_SafeStr_5326 != null)
         {
            _SafeStr_5326.dispose();
            _SafeStr_5326 = null;
         }
         if(_SafeStr_5076 != null)
         {
            _SafeStr_5076.dispose();
            _SafeStr_5076 = null;
         }
         if(_SafeStr_5757 != null)
         {
            _SafeStr_5757.dispose();
            _SafeStr_5757 = null;
         }
         if(_SafeStr_4760 != null)
         {
            _SafeStr_4760.dispose();
            _SafeStr_4760 = null;
         }
         disposeTemplate(_SafeStr_6757);
         disposeTemplate(_emptyTileTemplate);
         disposeTemplate(_SafeStr_7178);
         disposeTemplate(_SafeStr_6629);
         _SafeStr_6757 = null;
         _emptyTileTemplate = null;
         _SafeStr_7178 = null;
         _SafeStr_6629 = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_4666 = null;
         _SafeStr_4682 = null;
         _SafeStr_5012 = null;
         _SafeStr_4593 = null;
         _windowManager = null;
         _disposed = true;
      }
      
      private function disposeTemplate(param1:_SafeCls_1828) : void
      {
         if(param1 != null && !param1.disposed)
         {
            param1.dispose();
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get headerButtonClose() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get albumHeader() : _SafeCls_1828
      {
         return _window.findChildByName("album_header") as _SafeCls_1828;
      }
      
      private function get allSetsContainer() : _SafeCls_1828
      {
         return _window.findChildByName("all_sets_container") as _SafeCls_1828;
      }
      
      private function get setPageContainer() : _SafeCls_1828
      {
         return _window.findChildByName("set_page_container") as _SafeCls_1828;
      }
      
      private function get setGrid() : IItemGridWindow
      {
         return _window.findChildByName("set_grid") as IItemGridWindow;
      }
      
      private function get trayContainer() : _SafeCls_1828
      {
         return _window.findChildByName("tray_container") as _SafeCls_1828;
      }
      
      private function get trayGroupList() : IItemListWindow
      {
         return _window.findChildByName("tray_group_list") as IItemListWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1938 = "_-O17"
 * @identifier _SafeCls_2626 = "_-X1z"
 * @identifier _SafeCls_3291 = "_-G2X"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4666 = "_-b1h"
 * @identifier _SafeStr_4682 = "_-B2m"
 * @identifier _SafeStr_4737 = "_-H1O"
 * @identifier _SafeStr_4760 = "_-U1J"
 * @identifier _SafeStr_5012 = "_-81W"
 * @identifier _SafeStr_5049 = "_-Ev"
 * @identifier _SafeStr_5076 = "_-Pc"
 * @identifier _SafeStr_5326 = "_-NV"
 * @identifier _SafeStr_5409 = "_-F1g"
 * @identifier _SafeStr_5757 = "_-8U"
 * @identifier _SafeStr_5959 = "_-Ju"
 * @identifier _SafeStr_6487 = "_-01g"
 * @identifier _SafeStr_6629 = "_-U2"
 * @identifier _SafeStr_6757 = "_-12V"
 * @identifier _SafeStr_6778 = "_-p16"
 * @identifier _SafeStr_7178 = "_-Q2N"
 * @identifier _SafeStr_7245 = "_-SP"
 * @identifier _SafeStr_9822 = "_-Kt"
 * @identifier _SafeStr_10184 = "_-Z19"
 */
