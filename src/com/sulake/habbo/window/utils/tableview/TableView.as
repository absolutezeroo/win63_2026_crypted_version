package com.sulake.habbo.window.utils.tableview
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IScrollableListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.components._SafeCls_2326;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.utils.DeBouncer;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class TableView implements _SafeCls_47
   {
      
      private static var SKIP_SCROLL_RESIZE:int = 500;
      
      private static var LAZY_CHUNKING:int = 30;
      
      private static var LAZY_CHUNKING_MINIMAL:int = 8;
      
      private static var SCROLL_BUFFER:int = 24;
      
      private static var SCROLL_BUFFER_MINIMAL:int = 2;
      
      private static var TABLE_MARGIN:int = 5;
      
      private static var SCROLLBAR_OFFSET:int = 21;
      
      private var _SafeStr_8288:Vector.<TableRowView>;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5267:Boolean;
      
      private var _parent:_SafeCls_1828;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_5265:IItemListWindow;
      
      private var _SafeStr_6083:_SafeCls_2326;
      
      private var _SafeStr_7226:ITextWindow;
      
      private var _SafeStr_5742:IItemListWindow;
      
      private var _SafeStr_9898:CellTemplate;
      
      private var _SafeStr_5033:Vector.<TableColumn>;
      
      private var _rowModels:Vector.<TableRowModel>;
      
      private var _SafeStr_6257:Dictionary;
      
      private var _canSelect:Boolean;
      
      private var _onRowClickedCallback:Function = null;
      
      private var _onRowSelectedCallback:Function = null;
      
      private var _onRowHoverCallback:Function = null;
      
      private var _onCellEditCallback:Function = null;
      
      private var _SafeStr_8710:Boolean = true;
      
      private var _SafeStr_7926:Boolean = false;
      
      private var _SafeStr_4907:TableRowModel = null;
      
      private var _SafeStr_5028:TableRowModel = null;
      
      private var _ignoreListeners:Boolean = false;
      
      private var _SafeStr_7227:DeBouncer;
      
      private var _forceUpdate:Boolean = false;
      
      private var _minimalResourcesMode:Boolean = false;
      
      private var _SafeStr_5875:Boolean = false;
      
      public function TableView(param1:_SafeCls_63, param2:_SafeCls_1828, param3:Boolean = false, param4:Boolean = false)
      {
         super();
         _parent = param2;
         _SafeStr_7227 = new DeBouncer(150,300,manageRowViews);
         _minimalResourcesMode = param4;
         _container = param1.buildFromXML(param1.assets.getAssetByName("table_view_xml").content as XML) as _SafeCls_1828;
         param2.addChild(_container);
         _SafeStr_5265 = _container.findChildByName("table_titlerow") as IItemListWindow;
         _SafeStr_6083 = _container.findChildByName("splitter") as _SafeCls_2326;
         tableContents.removeListItem(_SafeStr_5265);
         tableContents.removeListItem(_SafeStr_6083);
         _SafeStr_7226 = _SafeStr_5265.removeListItemAt(0) as ITextWindow;
         _SafeStr_5742 = tableItems.removeListItemAt(1) as IItemListWindow;
         _SafeStr_9898 = new CellTemplate(_SafeStr_5742.removeListItemAt(0) as IRegionWindow);
         _container.width = param2.width;
         _container.height = param2.height;
         updateTableItemsHeight();
         resizeHorizontally();
         updateEmptyText();
         if(param3)
         {
            _container.setParamFlag(2048,true);
         }
         tableContents.addEventListener("WE_RESIZED",onTableContentsResized);
         tableItems.findChildByTag("_ITEMLIST").addEventListener("WE_SCROLL",onScrolled);
      }
      
      public function initialize(param1:Vector.<TableColumn>, param2:Boolean = true, param3:Boolean = true) : void
      {
         if(_SafeStr_5267)
         {
            return;
         }
         _canSelect = param3;
         _SafeStr_8288 = new Vector.<TableRowView>();
         _rowModels = new Vector.<TableRowModel>();
         _SafeStr_6257 = new Dictionary();
         _SafeStr_8710 = param2;
         if(param2)
         {
            tableContents.addListItemAt(_SafeStr_5265,0);
            tableContents.addListItemAt(_SafeStr_6083,1);
         }
         else
         {
            updateTableItemsHeight();
            updateEmptyText();
         }
         initializeColumns(param1);
         _SafeStr_5267 = true;
      }
      
      private function updateTableItemsHeight() : void
      {
         tableItems.height = tableContents.height - (_SafeStr_8710 ? _SafeStr_5265.height + _SafeStr_6083.height : 0);
         onScrollBarVisibilityMayHaveChanged();
      }
      
      private function updateEmptyText() : void
      {
         if(_SafeStr_8710)
         {
            emptyTextContainer.y = _SafeStr_5265.height + _SafeStr_6083.height;
            emptyTextContainer.height = tableContents.height - emptyTextContainer.y;
         }
         else
         {
            emptyTextContainer.y = 0;
            emptyTextContainer.height = tableContents.height;
         }
         emptyTextContainer.visible = _rowModels == null || _rowModels.length == 0;
      }
      
      private function onTableContentsResized(param1:_SafeCls_1884) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         updateTableItemsHeight();
         manageRowViewsWithDebounce();
      }
      
      private function onScrolled(param1:_SafeCls_1884) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         manageRowViewsWithDebounce();
      }
      
      private function initializeColumns(param1:Vector.<TableColumn>) : void
      {
         var _loc3_:ITextWindow = null;
         var _loc2_:int = 0;
         _SafeStr_5033 = param1;
         for each(var _loc4_ in param1)
         {
            _loc3_ = _SafeStr_7226.clone() as ITextWindow;
            _loc3_.text = _loc4_.columnName;
            _loc2_ = getCellWidth(_loc4_.id);
            _loc3_.width = _loc2_;
            _loc3_.autoSize = _loc4_.alignment;
            _SafeStr_5265.addListItem(_loc3_);
         }
      }
      
      public function setObjects(param1:Vector.<ITableObject>, param2:Boolean = false) : void
      {
         var _loc13_:ITableObject = null;
         var _loc6_:int = 0;
         var _loc9_:TableRowModel = null;
         var _loc12_:TableRowModel = null;
         if(!_SafeStr_5267)
         {
            return;
         }
         if(param1.length == 0)
         {
            clear();
            return;
         }
         _ignoreListeners = true;
         var _loc7_:int = int(_rowModels.length);
         var _loc8_:Boolean = false;
         var _loc11_:Dictionary = new Dictionary();
         var _loc3_:Vector.<TableRowModel> = new Vector.<TableRowModel>();
         for each(_loc13_ in param1)
         {
            _loc9_ = getRowForObject(_loc13_);
            if(_loc9_ != null)
            {
               _loc9_.update(_loc13_);
               _loc11_[_loc9_] = true;
               _loc3_.push(_loc9_);
            }
            else
            {
               _loc3_.push(null);
            }
         }
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         for each(var _loc10_ in _rowModels)
         {
            if(!(_loc10_ in _loc11_))
            {
               if(_SafeStr_4907 == _loc10_)
               {
                  _SafeStr_4907 = null;
                  _loc4_ = true;
               }
               if(_SafeStr_5028 == _loc10_)
               {
                  _SafeStr_5028 = null;
                  _loc5_ = true;
               }
               if(_loc10_.view != null)
               {
                  recycleRowView(_loc10_.view);
                  _loc10_.view = null;
                  _forceUpdate = true;
               }
               _loc8_ = true;
               _loc10_.dispose();
            }
         }
         _SafeStr_6257 = new Dictionary();
         _loc6_ = 0;
         while(_loc6_ < param1.length)
         {
            _loc13_ = param1[_loc6_];
            _loc12_ = _loc3_[_loc6_];
            if(_loc12_ == null)
            {
               _loc12_ = new TableRowModel(_loc13_,_loc6_);
               _loc3_[_loc6_] = _loc12_;
               _loc8_ = true;
            }
            _SafeStr_6257[_loc13_.identifier] = _loc12_;
            if(_loc12_.i != _loc6_)
            {
               _loc8_ = true;
            }
            _loc6_ += 1;
         }
         _rowModels = _loc3_;
         _ignoreListeners = false;
         _SafeStr_5875 ||= param2;
         if(_loc8_)
         {
            _loc6_ = 0;
            while(_loc6_ < _rowModels.length)
            {
               _rowModels[_loc6_].index = _loc6_;
               _loc6_ += 1;
            }
         }
         if(_loc8_ || _SafeStr_5875)
         {
            manageRowViewsWithDebounce();
         }
         if(_loc7_ != _rowModels.length)
         {
            itemListAmountChanged();
         }
         if(_loc4_ && _onRowSelectedCallback != null)
         {
            _onRowSelectedCallback(null);
         }
         if(_loc5_ && _onRowHoverCallback != null)
         {
            _onRowHoverCallback(null);
         }
      }
      
      public function manageRowViewsWithDebounce() : void
      {
         if(manageRowViews(true))
         {
            _SafeStr_7227.trigger();
         }
      }
      
      private function manageRowViews(param1:Boolean = false) : Boolean
      {
         var _loc10_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:int = 0;
         if(!param1 && _SafeStr_5875)
         {
            tableItems.scrollV = 0;
            _SafeStr_5875 = false;
            _forceUpdate = true;
         }
         var _loc9_:_SafeCls_1728 = tableItems.getListItemAt(0);
         var _loc5_:_SafeCls_1728 = tableItems.getListItemAt(tableItems.numListItems - 1);
         var _loc7_:int = visibleRangeFirstIndex;
         var _loc13_:int = visibleRangeLastIndex;
         var _loc15_:int = int(_SafeStr_5742.height);
         var _loc8_:Vector.<_SafeCls_1728> = new Vector.<_SafeCls_1728>();
         _loc8_.push(_loc9_);
         var _loc2_:int = _loc7_ * _loc15_;
         var _loc6_:int = Math.max(0,_rowModels.length - 1 - _loc13_) * _loc15_;
         var _loc3_:Boolean = _forceUpdate || _rowModels.length < SKIP_SCROLL_RESIZE && (_loc2_ != _loc9_.height || _loc6_ != _loc5_.height);
         if(_loc3_ && param1)
         {
            return true;
         }
         for each(var _loc14_ in _rowModels)
         {
            if(shouldBeVisible(_loc14_,_loc7_,_loc13_))
            {
               if(_loc14_.view == null)
               {
                  if(!param1)
                  {
                     _loc14_.view = createOrReuseTableRowView(_loc14_);
                  }
                  _loc3_ = true;
               }
               if(!param1)
               {
                  _loc8_.push(_loc14_.view.container);
               }
            }
            else if(_loc14_.view != null)
            {
               if(!param1)
               {
                  recycleRowView(_loc14_.view);
                  _loc14_.view = null;
               }
               _loc3_ = true;
            }
         }
         if(param1)
         {
            return _loc3_ || _SafeStr_5875;
         }
         _loc8_.push(_loc5_);
         _forceUpdate = false;
         _ignoreListeners = true;
         if(_loc3_)
         {
            tableItems.autoArrangeItems = false;
            _loc10_ = Number(tableItems.scrollableRegion.height);
            _loc4_ = Number(tableItems.visibleRegion.y);
            _loc11_ = Number(tableItems.scrollV);
            tableItems.removeListItems();
            _loc9_.height = _loc2_;
            _loc5_.height = _loc6_;
            _loc12_ = 0;
            for each(var _loc16_ in _loc8_)
            {
               _loc16_.y = _loc12_;
               tableItems.addListItem(_loc16_);
               _loc12_ += _loc16_.height;
            }
            if(_loc12_ != _loc10_)
            {
               if(_loc12_ > tableItems.height)
               {
                  tableItems.scrollV = _loc4_ / (_loc12_ - tableItems.height);
               }
               else
               {
                  _loc5_.width = rowWidth;
                  tableItems.scrollV = 0;
               }
            }
            else
            {
               tableItems.scrollV = _loc11_;
            }
            tableItems.autoArrangeItems = true;
            onScrollBarVisibilityMayHaveChanged();
         }
         _ignoreListeners = false;
         return _loc3_;
      }
      
      public function scrollToTop() : void
      {
         tableItems.scrollV = 0;
      }
      
      private function shouldBeVisible(param1:TableRowModel, param2:int, param3:int) : Boolean
      {
         return param1.i >= param2 && param1.i <= param3;
      }
      
      private function get visibleRangeFirstIndex() : int
      {
         if(_container == null)
         {
            return 0;
         }
         var _loc5_:int = int(_SafeStr_5742.height);
         var _loc3_:Rectangle = tableItems.visibleRegion;
         var _loc2_:int = _loc3_.y;
         var _loc4_:int = _loc2_ / _loc5_;
         var _loc1_:int = Math.min(_loc4_ - 1,_rowModels.length - tableItems.height / _loc5_);
         _loc1_ -= scrollBuffer + _loc1_ % lazyChunking;
         return Math.max(0,_loc1_);
      }
      
      private function get visibleRangeLastIndex() : int
      {
         if(_container == null)
         {
            return 0;
         }
         var _loc5_:int = int(_SafeStr_5742.height);
         var _loc4_:Rectangle = tableItems.visibleRegion;
         var _loc3_:int = _loc4_.y + _loc4_.height;
         var _loc2_:int = _loc3_ / _loc5_;
         var _loc1_:int = Math.min(_loc2_ + 1,_rowModels.length - 1);
         return int(_loc1_ + (scrollBuffer + lazyChunking - _loc1_ % lazyChunking));
      }
      
      private function get lazyChunking() : int
      {
         return _minimalResourcesMode ? LAZY_CHUNKING_MINIMAL : LAZY_CHUNKING;
      }
      
      private function get scrollBuffer() : int
      {
         return _minimalResourcesMode ? SCROLL_BUFFER : SCROLL_BUFFER_MINIMAL;
      }
      
      public function clear() : void
      {
         if(!_SafeStr_5267)
         {
            return;
         }
         _ignoreListeners = true;
         var _loc2_:_SafeCls_1728 = tableItems.getListItemAt(0);
         var _loc3_:_SafeCls_1728 = tableItems.getListItemAt(tableItems.numListItems - 1);
         tableItems.removeListItems();
         _loc2_.height = 0;
         _loc3_.height = 0;
         tableItems.addListItem(_loc2_);
         tableItems.addListItem(_loc3_);
         _ignoreListeners = false;
         for each(var _loc1_ in _rowModels)
         {
            if(_loc1_.view != null)
            {
               recycleRowView(_loc1_.view);
               _loc1_.view = null;
            }
            _loc1_.dispose();
         }
         _rowModels = new Vector.<TableRowModel>();
         _SafeStr_6257 = new Dictionary();
         if(_SafeStr_4907 != null)
         {
            _SafeStr_4907 = null;
            if(_onRowSelectedCallback != null)
            {
               _onRowSelectedCallback(null);
            }
         }
         if(_SafeStr_5028 != null)
         {
            _SafeStr_5028 = null;
            if(_onRowHoverCallback != null)
            {
               _onRowHoverCallback(null);
            }
         }
         itemListAmountChanged();
      }
      
      public function resetScrollingNextUpdate() : void
      {
         _SafeStr_5875 = true;
      }
      
      private function recycleRowView(param1:TableRowView) : void
      {
         param1.recycle();
         _SafeStr_8288.push(param1);
      }
      
      private function createOrReuseTableRowView(param1:TableRowModel) : TableRowView
      {
         var _loc2_:TableRowView = null;
         if(_SafeStr_8288.length > 0)
         {
            _loc2_ = _SafeStr_8288.pop();
            _loc2_.reuse(param1);
            _loc2_.updateWidth();
         }
         else
         {
            _loc2_ = new TableRowView(this,param1);
         }
         return _loc2_;
      }
      
      private function itemListAmountChanged() : void
      {
         onScrollBarVisibilityMayHaveChanged();
         updateEmptyText();
      }
      
      private function onScrollBarVisibilityMayHaveChanged() : void
      {
         var _loc1_:Boolean = _SafeStr_7926;
         _SafeStr_7926 = tableItems.isScrollBarVisible;
         if(_loc1_ != _SafeStr_7926)
         {
            resizeHorizontally();
         }
      }
      
      public function resizeHorizontally() : void
      {
         var _loc3_:int = 0;
         var _loc4_:ITextWindow = null;
         _container.width = _parent.width;
         _SafeStr_5265.width = rowWidth;
         _SafeStr_6083.width = rowWidth;
         var _loc2_:int = _SafeStr_5265.numListItems;
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _SafeStr_5265.getListItemAt(_loc3_) as ITextWindow;
            _loc4_.width = getCellWidth(_SafeStr_5033[_loc3_].id);
            _loc3_++;
         }
         for each(var _loc1_ in _rowModels)
         {
            if(_loc1_.view != null)
            {
               _loc1_.view.updateWidth();
            }
         }
      }
      
      public function getColumnById(param1:String) : TableColumn
      {
         for each(var _loc2_ in _SafeStr_5033)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      private function getRowForObject(param1:ITableObject) : TableRowModel
      {
         return _SafeStr_6257[param1.identifier];
      }
      
      public function getIndexOfObject(param1:ITableObject) : int
      {
         if(param1 == null)
         {
            return -1;
         }
         var _loc2_:TableRowModel = getRowForObject(param1);
         if(_loc2_ == null)
         {
            return -1;
         }
         return _loc2_.i;
      }
      
      public function getObjectByIndex(param1:int) : ITableObject
      {
         if(param1 < 0 || param1 >= _rowModels.length)
         {
            return null;
         }
         return _rowModels[param1].object;
      }
      
      public function trySelect(param1:ITableObject, param2:Boolean = false) : void
      {
         var _loc4_:TableRowModel = null;
         if(_onRowClickedCallback && param2)
         {
            _onRowClickedCallback(param1);
         }
         if(!_canSelect)
         {
            return;
         }
         if(_SafeStr_4907 != null && param1 != null && _SafeStr_4907.object == param1)
         {
            return;
         }
         var _loc3_:Boolean = false;
         if(_SafeStr_4907 != null)
         {
            _SafeStr_4907.selected = false;
            _SafeStr_4907 = null;
            _loc3_ = true;
         }
         if(param1 != null)
         {
            _loc4_ = getRowForObject(param1);
            if(_loc4_ != null)
            {
               _loc4_.selected = true;
               _SafeStr_4907 = _loc4_;
               _loc3_ = true;
            }
         }
         if(_loc3_ && _onRowSelectedCallback != null)
         {
            _onRowSelectedCallback(_SafeStr_4907?.object);
         }
      }
      
      internal function onHover(param1:ITableObject) : void
      {
         var _loc3_:TableRowModel = null;
         if(_SafeStr_5028 != null && param1 != null && _SafeStr_5028.object == param1)
         {
            return;
         }
         var _loc2_:Boolean = false;
         if(_SafeStr_5028 != null)
         {
            _SafeStr_5028.hovered = false;
            _SafeStr_5028 = null;
            _loc2_ = true;
         }
         if(param1 != null)
         {
            _loc3_ = getRowForObject(param1);
            if(_loc3_ != null)
            {
               _loc3_.hovered = true;
               _SafeStr_5028 = _loc3_;
               _loc2_ = true;
            }
         }
         if(_loc2_ && _onRowHoverCallback != null)
         {
            _onRowHoverCallback(_SafeStr_5028?.object);
         }
      }
      
      public function getGlobalRowRectangle(param1:ITableObject) : Rectangle
      {
         var _loc3_:TableRowModel = getRowForObject(param1);
         if(_loc3_ == null || _loc3_.view == null)
         {
            return null;
         }
         var _loc2_:Rectangle = new Rectangle();
         _loc3_.view.container.getGlobalRectangle(_loc2_);
         return _loc2_;
      }
      
      public function get selected() : ITableObject
      {
         if(_SafeStr_4907 == null)
         {
            return null;
         }
         return _SafeStr_4907.object;
      }
      
      public function get size() : int
      {
         return _rowModels.length;
      }
      
      internal function onEnterNewCellValue(param1:String, param2:ITableObject, param3:String) : void
      {
         if(_onCellEditCallback != null)
         {
            _onCellEditCallback(param2,param3,param1);
         }
      }
      
      public function get rowWidth() : int
      {
         return tableContents.width - (_SafeStr_7926 ? SCROLLBAR_OFFSET : 0);
      }
      
      public function getCellWidth(param1:String) : int
      {
         return rowWidth * getColumnById(param1).widthFactor;
      }
      
      public function get columns() : Vector.<TableColumn>
      {
         return _SafeStr_5033;
      }
      
      public function get rowTemplate() : IItemListWindow
      {
         return _SafeStr_5742;
      }
      
      public function get cellTemplate() : CellTemplate
      {
         return _SafeStr_9898;
      }
      
      public function set onRowSelectedCallback(param1:Function) : void
      {
         _onRowSelectedCallback = param1;
      }
      
      public function set onRowClickedCallback(param1:Function) : void
      {
         _onRowClickedCallback = param1;
      }
      
      public function set onRowHoveredCallback(param1:Function) : void
      {
         _onRowHoverCallback = param1;
      }
      
      public function set onCellEditCallback(param1:Function) : void
      {
         _onCellEditCallback = param1;
      }
      
      public function get rowCount() : int
      {
         return _rowModels.length;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_7227.dispose();
         _SafeStr_7227 = null;
         clear();
         _SafeStr_5267 = false;
         _container.dispose();
         _container = null;
         _parent = null;
         _SafeStr_5265 = null;
         _SafeStr_6083 = null;
         _SafeStr_7226.dispose();
         _SafeStr_7226 = null;
         _SafeStr_5742.dispose();
         _SafeStr_5742 = null;
         _SafeStr_5033 = null;
         _onRowHoverCallback = null;
         _onRowSelectedCallback = null;
         _onRowClickedCallback = null;
         _onCellEditCallback = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get border() : _SafeCls_2254
      {
         return _container.findChildByName("table_border") as _SafeCls_2254;
      }
      
      private function get tableContents() : IItemListWindow
      {
         return _container.findChildByName("table_contents") as IItemListWindow;
      }
      
      private function get tableItems() : IScrollableListWindow
      {
         return _container.findChildByName("table_items") as IScrollableListWindow;
      }
      
      private function get emptyTextContainer() : _SafeCls_1828
      {
         return _container.findChildByName("empty_container") as _SafeCls_1828;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2326 = "_-f8"
 * @identifier _SafeStr_4907 = "_-Vl"
 * @identifier _SafeStr_5028 = "_-a1S"
 * @identifier _SafeStr_5033 = "_-xY"
 * @identifier _SafeStr_5265 = "_-Vh"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_5742 = "_-Z2V"
 * @identifier _SafeStr_5875 = "_-ch"
 * @identifier _SafeStr_6083 = "_-a1Z"
 * @identifier _SafeStr_6257 = "_-y1N"
 * @identifier _SafeStr_7226 = "_-91j"
 * @identifier _SafeStr_7227 = "_-8d"
 * @identifier _SafeStr_7926 = "_-12O"
 * @identifier _SafeStr_8288 = "_-GR"
 * @identifier _SafeStr_8710 = "_-HX"
 * @identifier _SafeStr_9898 = "_-sy"
 */
