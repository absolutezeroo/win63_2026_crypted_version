package com.sulake.habbo.inventory.badges
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class BadgeGridView
   {
      
      private static const FILTER_ALL:int = 0;
      
      private static const FILTER_NORMAL_BADGES:int = 1;
      
      private static const FILTER_ACHIEVEMENTS:int = 2;
      
      private static const _SafeStr_10728:int = -1;
      
      private static const _SafeStr_11437:int = -2;
      
      private static const ACHIEVEMENT_PREFIX:String = "ACH_";
      
      private var _SafeStr_4550:BadgesView;
      
      private var _SafeStr_5211:IItemGridWindow;
      
      private var _items:Vector.<Badge>;
      
      private var _passedItems:Vector.<Badge>;
      
      private var _pages:IItemListWindow;
      
      private var _SafeStr_7258:IRegionWindow;
      
      private var _SafeStr_8970:int = 200;
      
      private var _SafeStr_4846:int = -1;
      
      private var _currentPageItems:Vector.<Badge>;
      
      private var _SafeStr_4691:String = "";
      
      private var _SafeStr_8758:int = 0;
      
      private var _SafeStr_7613:int = -1;
      
      public function BadgeGridView(param1:BadgesView, param2:IItemGridWindow, param3:IItemListWindow)
      {
         super();
         _SafeStr_4550 = param1;
         _SafeStr_5211 = param2;
         _SafeStr_5211.shouldRebuildGridOnResize = false;
         _items = new Vector.<Badge>(0);
         _passedItems = new Vector.<Badge>(0);
         _pages = param3;
         if(_pages)
         {
            _SafeStr_7258 = _pages.removeListItemAt(0) as IRegionWindow;
         }
      }
      
      public function get visibleCount() : int
      {
         return _SafeStr_5211.numGridItems;
      }
      
      public function get currentPageItems() : Vector.<Badge>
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
      
      public function setFilter(param1:int, param2:int, param3:String) : void
      {
         _SafeStr_8758 = param1;
         _SafeStr_7613 = param2;
         _SafeStr_4691 = param3 == null ? "" : param3.toLowerCase();
         update();
      }
      
      public function itemWasUpdated(param1:Badge) : void
      {
         if(passFilter(param1))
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
      
      public function setItems(param1:Vector.<Badge>) : void
      {
         _items = param1;
         update();
      }
      
      private function update() : void
      {
         var _loc2_:* = null;
         var _loc3_:Boolean = false;
         var _loc4_:int = 0;
         var _loc1_:Vector.<Badge> = new Vector.<Badge>(0);
         for each(_loc2_ in _items)
         {
            if(passFilter(_loc2_))
            {
               _loc1_.push(_loc2_);
            }
         }
         if(_loc1_.length == _passedItems.length)
         {
            _loc3_ = false;
            _loc4_ = 0;
            while(_loc4_ < _loc1_.length)
            {
               if(_loc1_[_loc4_] != _passedItems[_loc4_])
               {
                  _loc3_ = true;
                  break;
               }
               _loc4_++;
            }
            if(!_loc3_)
            {
               return;
            }
         }
         _passedItems = _loc1_;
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
         _currentPageItems = new Vector.<Badge>(0);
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
      
      private function updatePassedItems(param1:Badge) : void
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
      
      private function passFilter(param1:Badge) : Boolean
      {
         var _loc2_:String = null;
         var _loc4_:String = null;
         if(param1 == null || param1.badgeName == null || param1.badgeDescription == null)
         {
            return false;
         }
         var _loc3_:Boolean = param1.badgeId != null && param1.badgeId.indexOf("ACH_") == 0;
         if(_SafeStr_8758 == 1 && _loc3_)
         {
            return false;
         }
         if(_SafeStr_8758 == 2 && !_loc3_)
         {
            return false;
         }
         if(_SafeStr_7613 == -2)
         {
            if(_SafeStr_4550.isStandaloneBadgeRarity(param1.badgeRarityId))
            {
               return false;
            }
         }
         else if(_SafeStr_7613 != -1 && param1.badgeRarityId != _SafeStr_7613)
         {
            return false;
         }
         if(_SafeStr_4691.length > 0)
         {
            _loc2_ = param1.badgeName.toLowerCase();
            _loc4_ = param1.badgeDescription.toLowerCase();
            if(_loc2_.indexOf(_SafeStr_4691) == -1 && _loc4_.indexOf(_SafeStr_4691) == -1)
            {
               return false;
            }
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4691 = "_-bS"
 * @identifier _SafeStr_4846 = "_-x1z"
 * @identifier _SafeStr_5211 = "_-L1C"
 * @identifier _SafeStr_7258 = "_-A1I"
 * @identifier _SafeStr_7613 = "_-3B"
 * @identifier _SafeStr_8758 = "_-3a"
 * @identifier _SafeStr_8970 = "_-F2u"
 * @identifier _SafeStr_10728 = "_-Ub"
 * @identifier _SafeStr_11437 = "_-D1B"
 */
