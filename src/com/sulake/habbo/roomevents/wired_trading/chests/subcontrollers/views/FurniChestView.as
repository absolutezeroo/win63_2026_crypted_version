package com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.views
{
   import _SafePkg_3188.ChestItemType;
   import _SafePkg_3188.ChestStorage;
   import _SafePkg_3188._SafeCls_4229;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableGridWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.FurniChestSubController;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.window.widgets.ProductImageWidget;
   import flash.utils.Dictionary;
   
   public class FurniChestView implements _SafeCls_47
   {
      
      private static const GRID_OFFSET_SEARCH:int = 28;
      
      private static const _SafeStr_10655:int = 31;
      
      private static var ITEM_POOL_MAX_SIZE:int = 1000;
      
      private static var ITEM_POOL:Vector.<FurniChestItemView> = new Vector.<FurniChestItemView>();
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4593:FurniChestSubController;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_6180:IRegionWindow;
      
      private var _SafeStr_5562:_SafeCls_481;
      
      private var _SafeStr_5729:_SafeCls_481;
      
      private var _SafeStr_4690:FurniChestItemView;
      
      private var _SafeStr_4805:Vector.<FurniChestItemView>;
      
      private var _SafeStr_8390:Boolean = false;
      
      private var _SafeStr_6170:String = "";
      
      public function FurniChestView(param1:FurniChestSubController)
      {
         super();
         _SafeStr_4593 = param1;
         _container = roomEvents.getXmlWindow("furni_chest_contents") as _SafeCls_1828;
         _SafeStr_6180 = itemGrid.removeGridItemAt(0) as IRegionWindow;
         _SafeStr_5562 = new _SafeCls_481();
         _SafeStr_5729 = new _SafeCls_481();
         _SafeStr_4805 = new Vector.<FurniChestItemView>();
         withdrawInput.restrict = "0-9";
         withdrawButton.addEventListener("WME_CLICK",onWithdrawClick);
         viewLogsButton.addEventListener("WME_CLICK",onViewLogsClick);
         searchInput.addEventListener("WE_CHANGE",onSearchChanged);
         searchInput.addEventListener("WKE_KEY_DOWN",onSearchMaybeEnter);
         searchClearButton.addEventListener("WME_CLICK",onClearSearchClicked);
      }
      
      public static function findReusableGroupedView(param1:_SafeCls_4229, param2:_SafeCls_481) : _SafeCls_4478
      {
         var _loc3_:int = 0;
         var _loc9_:_SafeCls_4229 = null;
         var _loc5_:ChestItemType = param1.type;
         var _loc6_:int = param1.specialType;
         var _loc8_:IStuffData = param1.stuffData;
         var _loc7_:Vector.<_SafeCls_4478> = param2.getValue(itemTypeKey(_loc5_));
         if(_loc7_ == null || _loc7_.length == 0)
         {
            return null;
         }
         if(_loc8_.uniqueSerialNumber > 0)
         {
            return null;
         }
         if(_loc6_ == 19)
         {
            _loc3_ = _loc8_.rarityLevel;
            for each(var _loc4_ in _loc7_)
            {
               _loc9_ = _loc4_.chestBasedItemSample;
               if(_loc9_ != null && _loc3_ == _loc9_.stuffData.rarityLevel)
               {
                  return _loc4_;
               }
            }
            return null;
         }
         return _loc7_[0];
      }
      
      public static function itemTypeKey(param1:ChestItemType) : String
      {
         return (param1.isWallItem ? "1" : "0") + "-" + param1.typeId + "-" + param1.legacyPosterId;
      }
      
      public static function getChestBasedItemName(param1:_SafeCls_4229, param2:_SafeCls_85, param3:ISessionDataManager) : String
      {
         var _loc5_:_SafeCls_2302 = null;
         var _loc4_:ChestItemType = param1.type;
         if(param1.type.isWallItem)
         {
            if(param1.specialType == 6 && _loc4_.legacyPosterId != "")
            {
               return param2.getLocalization("poster_" + _loc4_.legacyPosterId + "_name");
            }
            _loc5_ = param3.getWallItemData(_loc4_.typeId);
         }
         else
         {
            _loc5_ = param3.getFloorItemData(_loc4_.typeId);
         }
         if(_loc5_ == null)
         {
            return "(missing item name)";
         }
         return _loc5_.localizedName;
      }
      
      private static function claimView(param1:IRegionWindow, param2:FurniChestView, param3:Vector.<ChestStorage>) : FurniChestItemView
      {
         var _loc4_:FurniChestItemView = null;
         if(ITEM_POOL.length > 0)
         {
            _loc4_ = ITEM_POOL.pop();
         }
         else
         {
            _loc4_ = new FurniChestItemView(param1);
         }
         _loc4_.initialize(param2,param3);
         return _loc4_;
      }
      
      private static function recycleView(param1:FurniChestItemView) : void
      {
         if(ITEM_POOL.length < ITEM_POOL_MAX_SIZE)
         {
            param1.recycle();
            ITEM_POOL.push(param1);
         }
         else
         {
            param1.dispose();
         }
      }
      
      private function onClearSearchClicked(param1:WindowMouseEvent) : void
      {
         clearSearch();
         updateGrid();
      }
      
      private function onSearchMaybeEnter(param1:WindowKeyboardEvent) : void
      {
         if(!searchInput.visible)
         {
            return;
         }
         if(param1.keyCode == 13)
         {
            if(_SafeStr_6170 == searchInput.text)
            {
               return;
            }
            _SafeStr_6170 = searchInput.text;
            updateGrid();
         }
         else if(param1.keyCode == 27)
         {
            if(_SafeStr_6170.length == 0)
            {
               clearSearch();
               return;
            }
            clearSearch();
            updateGrid();
         }
      }
      
      private function onSearchChanged(param1:_SafeCls_1884) : void
      {
         searchPlaceholder.visible = searchInput.text.length == 0;
         searchClearButton.visible = searchInput.text.length > 0;
      }
      
      private function onViewLogsClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4690 != null && _SafeStr_4690.peek() != null)
         {
            _SafeStr_4593.viewLogsWithType(_SafeStr_4690.peek().type);
         }
      }
      
      private function onWithdrawClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:Number = parseInt(withdrawInput.text);
         if(isNaN(_loc2_))
         {
            return;
         }
         if(_SafeStr_4690 != null && _SafeStr_4690.peek() != null)
         {
            _SafeStr_4593.withdrawItemsWithType(_SafeStr_4690.peek().type,int(_loc2_));
         }
      }
      
      public function get itemTemplate() : IRegionWindow
      {
         return _SafeStr_6180;
      }
      
      private function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _SafeStr_4593.roomEvents;
      }
      
      public function get container() : _SafeCls_1828
      {
         return _container;
      }
      
      public function itemsUpdated(param1:Vector.<ChestStorage>, param2:Vector.<ChestStorage>) : void
      {
         var _loc4_:FurniChestItemView = null;
         var _loc6_:* = undefined;
         var _loc8_:Dictionary = new Dictionary();
         var _loc11_:Boolean = false;
         var _loc7_:Vector.<FurniChestItemView> = new Vector.<FurniChestItemView>();
         for each(var _loc3_ in param1)
         {
            _loc4_ = removeStorage(_loc3_);
            if(_loc4_ != null)
            {
               _loc8_[_loc4_] = true;
               _loc11_ = true;
               if(_loc4_ == _SafeStr_4690)
               {
                  selectItemView(null);
               }
            }
         }
         for each(var _loc9_ in param2)
         {
            _loc4_ = addStorage(_loc9_);
            if(_loc4_ != null)
            {
               _loc7_.push(_loc4_);
            }
         }
         if(_loc11_ || _loc7_.length > 0)
         {
            _loc6_ = new Vector.<FurniChestItemView>();
            for each(var _loc10_ in _SafeStr_4805)
            {
               if(!(_loc10_ in _loc8_))
               {
                  _loc6_.push(_loc10_);
               }
            }
            for each(var _loc5_ in _loc7_)
            {
               _loc6_.push(_loc5_);
            }
            _SafeStr_4805 = _loc6_;
            updateGrid();
            maybeSelectNewItemView();
         }
         _SafeStr_4593.wrapperView.updateUI();
      }
      
      public function itemsInitialize(param1:Vector.<ChestStorage>) : void
      {
         var _loc2_:FurniChestItemView = null;
         clearSearch();
         clear();
         var _loc4_:Vector.<FurniChestItemView> = new Vector.<FurniChestItemView>();
         for each(var _loc3_ in param1)
         {
            _loc2_ = addStorage(_loc3_);
            if(_loc2_ != null)
            {
               _loc4_.push(_loc2_);
            }
         }
         _SafeStr_4805 = _loc4_;
         updateGrid();
         maybeSelectNewItemView();
      }
      
      private function addStorage(param1:ChestStorage) : FurniChestItemView
      {
         var _loc3_:FurniChestItemView = findReusableGroupedView(param1,_SafeStr_5562) as FurniChestItemView;
         if(_loc3_ != null)
         {
            _loc3_.add(param1);
            _SafeStr_5729.add(param1,_loc3_);
            return null;
         }
         var _loc2_:Vector.<ChestStorage> = new Vector.<ChestStorage>();
         _loc2_.push(param1);
         var _loc6_:FurniChestItemView = claimView(itemTemplate,this,_loc2_);
         _SafeStr_5729.add(param1,_loc6_);
         var _loc4_:String = itemTypeKey(param1.type);
         var _loc5_:Vector.<FurniChestItemView> = _SafeStr_5562.getValue(_loc4_);
         if(_loc5_ == null)
         {
            _loc5_ = new Vector.<FurniChestItemView>();
            _SafeStr_5562.add(_loc4_,_loc5_);
         }
         _loc5_.push(_loc6_);
         return _loc6_;
      }
      
      private function removeStorage(param1:ChestStorage) : FurniChestItemView
      {
         var _loc4_:* = undefined;
         var _loc2_:FurniChestItemView = _SafeStr_5729.getValue(param1);
         if(_loc2_ == null)
         {
            return null;
         }
         _loc2_.remove(param1);
         _SafeStr_5729.remove(param1);
         var _loc3_:String = itemTypeKey(param1.type);
         if(_loc2_.numItems == 0)
         {
            _loc4_ = _SafeStr_5562.getValue(_loc3_);
            if(_loc4_ != null && _loc4_.indexOf(_loc2_) != -1)
            {
               _loc4_.removeAt(_loc4_.indexOf(_loc2_));
            }
            if(_loc4_.length == 0)
            {
               _SafeStr_5562.remove(_loc3_);
            }
            recycleView(_loc2_);
            return _loc2_;
         }
         return null;
      }
      
      public function clear() : void
      {
         itemGrid.removeGridItems();
         for each(var _loc1_ in _SafeStr_4805)
         {
            recycleView(_loc1_);
         }
         _SafeStr_4805 = new Vector.<FurniChestItemView>();
         _SafeStr_5562 = new _SafeCls_481();
         _SafeStr_5729 = new _SafeCls_481();
         selectItemView(null);
         updatePreviewUI();
      }
      
      public function updateGrid() : void
      {
         var _loc5_:int = 0;
         var _loc1_:FurniChestItemView = null;
         var _loc3_:String = null;
         var _loc4_:Boolean = false;
         updateSearchbarVisibility();
         itemGrid.removeGridItems();
         var _loc6_:Array = _SafeStr_6170.length > 0 ? _SafeStr_6170.toLowerCase().split(" ") : null;
         _loc5_ = 0;
         for(; _loc5_ < _SafeStr_4805.length; _loc5_++)
         {
            _loc1_ = _SafeStr_4805[_loc5_];
            if(_loc6_ != null)
            {
               _loc3_ = getChestStorageName(_loc1_.peek()).toLowerCase();
               _loc4_ = true;
               for each(var _loc2_ in _loc6_)
               {
                  if(_loc3_.indexOf(_loc2_) == -1)
                  {
                     _loc4_ = false;
                     break;
                  }
               }
               if(!_loc4_)
               {
                  continue;
               }
            }
            itemGrid.addGridItem(_SafeStr_4805[_loc5_].window);
         }
         noItemsText.visible = itemGrid.numGridItems == 0;
      }
      
      private function updateSearchbarVisibility() : void
      {
         if(!searchBorder.visible && _SafeStr_4805.length >= 31)
         {
            searchBorder.visible = true;
            clearSearch();
            itemGrid.y += 28;
            itemGrid.height -= 28;
         }
         else if(searchBorder.visible && _SafeStr_4805.length < 31)
         {
            searchBorder.visible = false;
            clearSearch();
            itemGrid.y -= 28;
            itemGrid.height += 28;
         }
      }
      
      private function clearSearch() : void
      {
         _SafeStr_8390 = true;
         searchInput.text = "";
         searchClearButton.visible = false;
         searchPlaceholder.visible = true;
         _SafeStr_6170 = "";
         _SafeStr_8390 = false;
      }
      
      public function selectItemView(param1:FurniChestItemView) : void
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
         }
         updatePreviewUI();
      }
      
      public function maybeSelectNewItemView() : void
      {
         if(_SafeStr_4690 == null && _SafeStr_4805.length > 0)
         {
            selectItemView(_SafeStr_4805[0]);
         }
      }
      
      public function updatePreviewUI() : void
      {
         var _loc2_:ChestStorage = null;
         var _loc1_:ProductImageWidget = previewWidget.widget as ProductImageWidget;
         if(_SafeStr_4690 == null || _SafeStr_4690.peek() == null)
         {
            previewFurniName.text = "";
            _loc1_.clearPreviewer();
            viewLogsButton.disable();
            withdrawButton.disable();
            placeholderPreviewImage.visible = true;
         }
         else
         {
            placeholderPreviewImage.visible = false;
            _loc2_ = _SafeStr_4690.peek();
            Util.disableSection(viewLogsButton,!_SafeStr_4593.canRead);
            Util.disableSection(withdrawButton,!_SafeStr_4593.canWithdraw);
            previewFurniName.text = getChestStorageName(_loc2_);
            _loc1_.productInfo = new ChestItemTypeRenderableWrapper(_loc2_.type);
         }
      }
      
      public function getChestStorageName(param1:ChestStorage) : String
      {
         return getChestBasedItemName(param1,_SafeStr_4593.localization,_SafeStr_4593.parentController.sessionDataManager);
      }
      
      public function updateUI() : void
      {
         updatePreviewUI();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _container.dispose();
         _container = null;
         _SafeStr_6180.dispose();
         _SafeStr_6180 = null;
         _SafeStr_5562 = null;
         _SafeStr_5729 = null;
         for each(var _loc1_ in _SafeStr_4805)
         {
            recycleView(_loc1_);
         }
         _SafeStr_4805 = null;
         _SafeStr_4690 = null;
         _SafeStr_4593 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get itemGrid() : IScrollableGridWindow
      {
         return _container.findChildByName("grid_items") as IScrollableGridWindow;
      }
      
      private function get searchBorder() : _SafeCls_2254
      {
         return _container.findChildByName("search_border") as _SafeCls_2254;
      }
      
      private function get searchPlaceholder() : ITextWindow
      {
         return _container.findChildByName("search_placeholder") as ITextWindow;
      }
      
      private function get searchInput() : ITextFieldWindow
      {
         return _container.findChildByName("search_input") as ITextFieldWindow;
      }
      
      private function get searchClearButton() : IRegionWindow
      {
         return _container.findChildByName("clear_search_button") as IRegionWindow;
      }
      
      private function get noItemsText() : ITextWindow
      {
         return _container.findChildByName("no_items_text") as ITextWindow;
      }
      
      private function get previewFurniName() : ITextWindow
      {
         return _container.findChildByName("furni_name") as ITextWindow;
      }
      
      private function get previewWidget() : _SafeCls_2270
      {
         return _container.findChildByName("preview_image") as _SafeCls_2270;
      }
      
      private function get placeholderPreviewImage() : IStaticBitmapWrapperWindow
      {
         return _container.findChildByName("placeholder_preview_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get withdrawInput() : ITextFieldWindow
      {
         return _container.findChildByName("withdraw_input") as ITextFieldWindow;
      }
      
      private function get withdrawButton() : _SafeCls_2013
      {
         return _container.findChildByName("withdraw_btn") as _SafeCls_2013;
      }
      
      private function get viewLogsButton() : _SafeCls_2013
      {
         return _container.findChildByName("view_logs_by_furni_btn") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_4229 = "_-Z2k"
 * @identifier _SafeCls_4478 = "_-a1c"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4690 = "_-sK"
 * @identifier _SafeStr_4805 = "_-J2A"
 * @identifier _SafeStr_5562 = "_-b4"
 * @identifier _SafeStr_5729 = "_-71d"
 * @identifier _SafeStr_6170 = "_-S1J"
 * @identifier _SafeStr_6180 = "_-h1C"
 * @identifier _SafeStr_8390 = "_-N20"
 * @identifier _SafeStr_10655 = "_-72s"
 */
