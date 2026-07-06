package com.sulake.habbo.catalog.habbicons
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   
   public class HabbiconCollectionTrayGroupView implements _SafeCls_47
   {
      
      private static const BOTTOM_PADDING:int = 8;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6757:_SafeCls_1828;
      
      private var _SafeStr_4593:HabbiconController;
      
      private var _SafeStr_7482:Function;
      
      private var _group:HabbiconSetModel;
      
      private var _tiles:Vector.<HabbiconTileView>;
      
      private var _baseHeight:int;
      
      private var _SafeStr_8705:int;
      
      private var _disposed:Boolean;
      
      public function HabbiconCollectionTrayGroupView(param1:_SafeCls_1828, param2:_SafeCls_1828, param3:HabbiconController, param4:Function)
      {
         super();
         _window = param1.clone() as _SafeCls_1828;
         _SafeStr_6757 = param2;
         _SafeStr_4593 = param3;
         _SafeStr_7482 = param4;
         _tiles = new Vector.<HabbiconTileView>(0);
         _baseHeight = _window.height;
         _SafeStr_8705 = trayGroupGrid.height;
         removeClonedTileTemplate();
      }
      
      public function initialize(param1:HabbiconSetModel) : void
      {
         var _loc3_:HabbiconTileView = null;
         _group = param1;
         recycleTiles();
         trayGroupTitle.text = param1.title;
         _window.visible = true;
         for each(var _loc2_ in param1.habbicons)
         {
            _loc3_ = HabbiconTileView.claim(_SafeStr_6757);
            _loc3_.initialize(_SafeStr_4593,_loc2_,_SafeStr_7482);
            trayGroupGrid.addGridItem(_loc3_.window);
            _tiles.push(_loc3_);
         }
         resizeToContent();
      }
      
      public function refreshEntry(param1:HabbiconEntryModel) : void
      {
         if(param1 == null)
         {
            return;
         }
         for each(var _loc2_ in _tiles)
         {
            if(_loc2_.item != null && _loc2_.item.habbiconId == param1.habbiconId)
            {
               _loc2_.refresh(param1);
               return;
            }
         }
      }
      
      public function recycle() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_window.parent != null)
         {
            (_window.parent as _SafeCls_1828).removeChild(_window);
         }
         recycleTiles();
         _group = null;
         _window.visible = false;
         trayGroupGrid.height = _SafeStr_8705;
         _window.height = _baseHeight;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         recycle();
         _window.dispose();
         _window = null;
         _SafeStr_6757 = null;
         _SafeStr_4593 = null;
         _SafeStr_7482 = null;
         _group = null;
         _tiles = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get group() : HabbiconSetModel
      {
         return _group;
      }
      
      private function recycleTiles() : void
      {
         trayGroupGrid.removeGridItems();
         for each(var _loc1_ in _tiles)
         {
            HabbiconTileView.release(_loc1_);
         }
         _tiles.length = 0;
      }
      
      private function removeClonedTileTemplate() : void
      {
         var _loc2_:_SafeCls_1828 = null;
         var _loc1_:_SafeCls_1728 = trayTileTemplate;
         if(_loc1_ == null)
         {
            return;
         }
         var _loc3_:IItemListWindow = _loc1_.parent as IItemListWindow;
         if(_loc3_ != null)
         {
            _loc3_.removeListItem(_loc1_);
         }
         else if(_loc1_.parent != null)
         {
            _loc2_ = _loc1_.parent as _SafeCls_1828;
            if(_loc2_ != null)
            {
               _loc2_.removeChild(_loc1_);
            }
         }
         _loc1_.dispose();
      }
      
      private function resizeToContent() : void
      {
         trayGroupGrid.height = Math.max(_SafeStr_8705,trayGroupGrid.scrollableRegion.height);
         _window.height = Math.max(_baseHeight,trayGroupGrid.y + trayGroupGrid.height + 8);
         _window.invalidate();
      }
      
      private function get trayGroupTitle() : ITextWindow
      {
         return _window.findChildByName("tray_group_title") as ITextWindow;
      }
      
      private function get trayGroupGrid() : IItemGridWindow
      {
         return _window.findChildByName("tray_group_grid") as IItemGridWindow;
      }
      
      private function get trayTileTemplate() : _SafeCls_1728
      {
         return trayGroupGrid.getGridItemByName("tray_tile_template");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_6757 = "_-12V"
 * @identifier _SafeStr_7482 = "_-Ht"
 * @identifier _SafeStr_8705 = "_-Q1E"
 */
