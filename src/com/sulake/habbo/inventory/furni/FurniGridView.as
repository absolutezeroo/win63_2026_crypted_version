package com.sulake.habbo.inventory.furni
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.inventory.items.FurnitureItem;
   import com.sulake.habbo.inventory.items.GroupItem;
   import com.sulake.habbo.inventory.wired_trading.requirements.WiredTradeRequirementsModel;
   
   public class FurniGridView
   {
      
      private var _SafeStr_5211:IItemGridWindow;
      
      private var _items:Vector.<GroupItem>;
      
      private var _passedItems:Vector.<GroupItem>;
      
      private var _pages:IItemListWindow;
      
      private var _SafeStr_7258:IRegionWindow;
      
      private var _SafeStr_8970:int = 200;
      
      private var _SafeStr_4846:int = -1;
      
      private var _currentPageItems:Vector.<GroupItem>;
      
      private var _SafeStr_4691:String = "";
      
      private var _showingRentedItems:Boolean = false;
      
      private var _SafeStr_7390:Boolean = false;
      
      private var _SafeStr_6834:Boolean = true;
      
      private var _SafeStr_8319:String = "all";
      
      private var _SafeStr_7832:String = "any";
      
      private var _SafeStr_7060:WiredTradeRequirementsModel;
      
      public function FurniGridView(param1:IItemGridWindow, param2:IItemListWindow)
      {
         super();
         _SafeStr_5211 = param1;
         _SafeStr_5211.shouldRebuildGridOnResize = false;
         _items = new Vector.<GroupItem>(0);
         _passedItems = new Vector.<GroupItem>(0);
         _pages = param2;
         if(_pages)
         {
            _SafeStr_7258 = _pages.removeListItemAt(0) as IRegionWindow;
         }
      }
      
      public function get visibleCount() : int
      {
         return _SafeStr_5211.numGridItems;
      }
      
      public function get currentPageItems() : Vector.<GroupItem>
      {
         return _currentPageItems;
      }
      
      private function get pageCount() : int
      {
         return _passedItems.length / _SafeStr_8970 + 1;
      }
      
      public function dispose() : void
      {
         _SafeStr_5211 = null;
         _items = null;
      }
      
      public function clearGrid() : void
      {
         if(_SafeStr_5211 != null)
         {
            _SafeStr_5211.removeGridItems();
         }
         _SafeStr_5211.destroyGridItems();
      }
      
      public function setFilter(param1:String, param2:String, param3:Boolean, param4:Boolean, param5:String, param6:Boolean) : void
      {
         _SafeStr_8319 = param1;
         _SafeStr_7832 = param2;
         _showingRentedItems = param3;
         _SafeStr_7390 = param4;
         _SafeStr_6834 = param6;
         _SafeStr_4691 = param5.toLowerCase();
         _SafeStr_7060 = null;
         update();
      }
      
      public function setFilterByWired(param1:String, param2:String, param3:String, param4:WiredTradeRequirementsModel) : void
      {
         _SafeStr_8319 = param1;
         _SafeStr_7832 = param2;
         _showingRentedItems = false;
         _SafeStr_7390 = true;
         _SafeStr_6834 = false;
         _SafeStr_4691 = param3.toLowerCase();
         _SafeStr_7060 = param4;
         update();
      }
      
      public function itemWasUpdated(param1:GroupItem) : void
      {
         if(passFilter(param1))
         {
            update();
         }
      }
      
      public function itemsWereUpdated(param1:Array) : void
      {
         var _loc2_:Boolean = false;
         for each(var _loc3_ in param1)
         {
            if(passFilter(_loc3_))
            {
               _loc2_ = true;
               break;
            }
         }
         if(_loc2_)
         {
            update();
         }
      }
      
      public function getFirstThumb() : _SafeCls_1828
      {
         if(_SafeStr_5211.numGridItems == 0)
         {
            return null;
         }
         return _SafeStr_5211.getGridItemAt(0) as _SafeCls_1828;
      }
      
      public function setItems(param1:Vector.<GroupItem>) : void
      {
         _items = param1;
         update();
      }
      
      private function update() : void
      {
         var item:GroupItem;
         var changes:Boolean;
         var i:int;
         var currentItems:Vector.<GroupItem> = new Vector.<GroupItem>(0);
         for each(item in _items)
         {
            if(passFilter(item))
            {
               currentItems.push(item);
            }
         }
         if(!_SafeStr_7390 && _showingRentedItems)
         {
            currentItems = currentItems.sort(function(param1:GroupItem, param2:GroupItem):Number
            {
               var _loc5_:FurnitureItem = param1.peek();
               var _loc4_:FurnitureItem = param2.peek();
               var _loc3_:int = int(_loc4_.hasRentPeriodStarted) - int(_loc5_.hasRentPeriodStarted);
               return _loc3_ != 0 ? _loc3_ : _loc5_.secondsToExpiration - _loc4_.secondsToExpiration;
            });
         }
         if(currentItems.length == _passedItems.length)
         {
            changes = false;
            i = 0;
            while(i < currentItems.length)
            {
               if(currentItems[i] != _passedItems[i])
               {
                  changes = true;
                  break;
               }
               i = i + 1;
            }
            if(!changes)
            {
               return;
            }
         }
         _passedItems = currentItems;
         changeToPage(_SafeStr_4846,true);
         updatePaging();
      }
      
      private function changeToPage(param1:int, param2:Boolean = false) : void
      {
         var _loc5_:int = 0;
         if(param1 > -1)
         {
            if(_SafeStr_4846 == param1 && !param2)
            {
               return;
            }
         }
         else
         {
            param1 = 0;
         }
         _SafeStr_4846 = param1;
         if(_SafeStr_4846 >= pageCount)
         {
            _SafeStr_4846 = pageCount - 1;
         }
         _SafeStr_4846 = Math.max(_SafeStr_4846,0);
         _currentPageItems = new Vector.<GroupItem>(0);
         clearGrid();
         var _loc3_:int = _SafeStr_4846 * _SafeStr_8970;
         var _loc4_:int = _loc3_ + _SafeStr_8970;
         _loc4_ = Math.min(_loc4_,_passedItems.length);
         _loc5_ = _loc3_;
         while(_loc5_ < _loc4_)
         {
            _SafeStr_5211.addGridItem(_passedItems[_loc5_].window);
            _currentPageItems.push(_passedItems[_loc5_]);
            _loc5_++;
         }
      }
      
      private function updatePassedItems(param1:GroupItem) : void
      {
      }
      
      private function updatePaging() : void
      {
         var _loc4_:IRegionWindow = null;
         var _loc3_:int = 0;
         var _loc2_:ITextWindow = null;
         if(!_pages)
         {
            return;
         }
         var _loc1_:int = pageCount;
         _pages.visible = _loc1_ > 1;
         if(_SafeStr_4846 >= _loc1_)
         {
            _SafeStr_4846 = _loc1_ - 1;
         }
         _SafeStr_4846 = Math.max(_SafeStr_4846,0);
         if(pageCount != _pages.numListItems)
         {
            for each(_loc4_ in _pages)
            {
               _loc4_.removeEventListener("WME_CLICK",onPageEventProc);
            }
            _pages.destroyListItems();
            _loc3_ = 0;
            while(_loc3_ < _loc1_)
            {
               _loc4_ = _SafeStr_7258.clone() as IRegionWindow;
               _loc4_.addEventListener("WME_CLICK",onPageEventProc);
               _loc4_.addEventListener("WME_OVER",onPageEventProc);
               _loc4_.addEventListener("WME_OUT",onPageEventProc);
               _loc4_.id = _loc3_;
               _loc4_.name = "page_" + _loc3_;
               _pages.addListItem(_loc4_);
               _loc3_++;
            }
         }
         _loc3_ = 0;
         while(_loc3_ < _loc1_)
         {
            _loc4_ = _pages.getListItemAt(_loc3_) as IRegionWindow;
            _loc2_ = _loc4_.findChildByTag("PAGE") as ITextWindow;
            _loc2_.caption = _loc3_.toString();
            if(_loc3_ == _SafeStr_4846)
            {
               _loc2_.underline = true;
               _loc2_.textColor = 16711680;
            }
            else
            {
               _loc2_.underline = false;
               _loc2_.textColor = 0;
            }
            _loc3_++;
         }
      }
      
      private function onPageEventProc(param1:WindowMouseEvent) : void
      {
         var _loc3_:int = param1.window.id;
         var _loc2_:ITextWindow = (param1.target as _SafeCls_1828).findChildByTag("PAGE") as ITextWindow;
         switch(param1.type)
         {
            case "WME_CLICK":
               changeToPage(_loc3_);
               updatePaging();
               break;
            case "WME_OVER":
               _loc2_.textColor = 16711680;
               break;
            case "WME_OUT":
               if(_loc3_ != _SafeStr_4846)
               {
                  _loc2_.textColor = 0;
               }
         }
      }
      
      private function passFilter(param1:GroupItem) : Boolean
      {
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc2_:String = null;
         if(!passMainFilter(param1))
         {
            return false;
         }
         if(!passTypeFilter(param1))
         {
            return false;
         }
         if(!_SafeStr_7390 && _showingRentedItems != param1.isRented)
         {
            return false;
         }
         if(!_SafeStr_6834 && param1.isNft())
         {
            return false;
         }
         if(_SafeStr_4691.length > 0)
         {
            _loc3_ = param1.name.toLowerCase();
            _loc4_ = param1.description.toLowerCase();
            _loc2_ = param1.stuffData.chestName.toLowerCase();
            if(_loc3_.indexOf(_SafeStr_4691) == -1 && _loc4_.indexOf(_SafeStr_4691) == -1 && (_loc2_ == "" || _loc2_.indexOf(_SafeStr_4691) == -1))
            {
               return false;
            }
         }
         if(_SafeStr_7060 != null && !_SafeStr_7060.canOfferFurni(param1))
         {
            return false;
         }
         return true;
      }
      
      private function passMainFilter(param1:GroupItem) : Boolean
      {
         switch(_SafeStr_8319)
         {
            case "all":
               return true;
            case "floor_items":
               return !param1.isWallItem;
            case "wall_items":
               return param1.isWallItem && !_SafeCls_4087.isRoomLayout(param1);
            case "room_layout":
               return _SafeCls_4087.isRoomLayout(param1);
            default:
               return true;
         }
      }
      
      private function passTypeFilter(param1:GroupItem) : Boolean
      {
         switch(_SafeStr_7832)
         {
            case "any":
               return true;
            case "sittable":
               return _SafeCls_4087.isSittable(param1);
            case "layable":
               return _SafeCls_4087.isLayable(param1);
            case "tiles_or_rugs":
               return _SafeCls_4087.isTilesOrRugs(param1);
            case "ltd":
               return _SafeCls_4087.isLtd(param1);
            case "wired":
               return _SafeCls_4087.isWired(param1);
            case "credit_furni":
               return _SafeCls_4087.isCreditFurni(param1);
            case "clothes":
               return _SafeCls_4087.isClothes(param1);
            case "pet_food":
               return _SafeCls_4087.isPetFood(param1);
            case "collectibles":
               return _SafeCls_4087.isCollectible(param1);
            case "tradable":
               return _SafeCls_4087.isTradable(param1);
            case "non_tradable":
               return _SafeCls_4087.isNonTradable(param1);
            case "recyclable":
               return _SafeCls_4087.isRecyclable(param1);
            case "windows":
               return _SafeCls_4087.isWindow(param1);
            case "dimmers":
               return _SafeCls_4087.isDimmer(param1);
            case "stickies":
               return _SafeCls_4087.isStickie(param1);
            case "paintings":
               return _SafeCls_4087.isPainting(param1);
            case "floors":
               return _SafeCls_4087.isFloor(param1);
            case "wallpapers":
               return _SafeCls_4087.isWallpaper(param1);
            case "landscape":
               return _SafeCls_4087.isLandscape(param1);
            default:
               return true;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_4087 = "_-R2R"
 * @identifier _SafeStr_4691 = "_-bS"
 * @identifier _SafeStr_4846 = "_-x1z"
 * @identifier _SafeStr_5211 = "_-L1C"
 * @identifier _SafeStr_6834 = "_-rh"
 * @identifier _SafeStr_7060 = "_-rP"
 * @identifier _SafeStr_7258 = "_-A1I"
 * @identifier _SafeStr_7390 = "_-K2x"
 * @identifier _SafeStr_7832 = "_-gn"
 * @identifier _SafeStr_8319 = "_-A1M"
 * @identifier _SafeStr_8970 = "_-F2u"
 */
