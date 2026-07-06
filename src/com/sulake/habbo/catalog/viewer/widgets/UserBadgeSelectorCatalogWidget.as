package com.sulake.habbo.catalog.viewer.widgets
{
   import _SafePkg_2931._SafeCls_3926;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetExtraPurchaseParameterEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetRoomPreviewerStuffDataEvent;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room.object.data.StringArrayStuffData;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class UserBadgeSelectorCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private static const BADGE_GRID_ITEM_NAME:String = "badgeGridItem";
      
      private static const MAX_SEARCH_STRING_LENGTH:int = 40;
      
      private var _itemGrid:IItemGridWindow;
      
      private var _gridItemLayout:XML;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_4782:String;
      
      private var _SafeStr_7894:IMessageEvent;
      
      private var _excludedBadges:Array;
      
      private var _SafeStr_5733:Array;
      
      private var _SafeStr_4999:Array;
      
      private var _SafeStr_7012:String = "";
      
      private var _SafeStr_6795:Object;
      
      public function UserBadgeSelectorCatalogWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
         _excludedBadges = _catalog.getProperty("badge.display.excluded.badgeCodes").split(",");
      }
      
      override public function dispose() : void
      {
         if(_SafeStr_7894)
         {
            _catalog.connection.removeMessageEvent(_SafeStr_7894);
         }
         _catalog = null;
         _excludedBadges = null;
         _SafeStr_5733 = null;
         _SafeStr_4999 = null;
         _SafeStr_6795 = null;
         _SafeStr_4782 = null;
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         _itemGrid = _window.findChildByName("badgeGrid") as IItemGridWindow;
         var _loc1_:XmlAsset = page.viewer.catalog.assets.getAssetByName("badgeGridItem") as XmlAsset;
         _gridItemLayout = _loc1_.content as XML;
         _window.procedure = onWidgetEvent;
         refreshBadgeData();
         applyBadgeFilter(false);
         updateSearchUiState();
         events.addEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
         _SafeStr_7894 = new _SafeCls_3926(onUserBadgesUpdated);
         _catalog.connection.addMessageEvent(_SafeStr_7894);
         return true;
      }
      
      private function refreshBadgeData() : void
      {
         _SafeStr_5733 = _catalog.inventory.getAllMyBadgeIds(_excludedBadges);
         if(_SafeStr_5733 == null)
         {
            _SafeStr_5733 = [];
         }
         if(_SafeStr_4782 != null && _SafeStr_5733.indexOf(_SafeStr_4782) == -1)
         {
            _SafeStr_4782 = null;
         }
         rebuildBadgeSearchCache();
      }
      
      private function rebuildBadgeSearchCache() : void
      {
         _SafeStr_6795 = {};
         for each(var _loc1_ in _SafeStr_5733)
         {
            _SafeStr_6795[_loc1_] = buildBadgeSearchText(_loc1_);
         }
      }
      
      private function resetBadgeSelectorGrid() : void
      {
         if(_itemGrid == null)
         {
            return;
         }
         _itemGrid.destroyGridItems();
         var _loc2_:int = 0;
         for each(var _loc1_ in _SafeStr_4999)
         {
            _itemGrid.addGridItem(createGridItem(_loc1_,_loc2_++));
         }
         restoreSelectionState();
      }
      
      private function onWidgetsInitialized(param1:CatalogWidgetEvent) : void
      {
         if(page.offers.length == 0)
         {
            return;
         }
         var _loc2_:_SafeCls_1800 = page.offers[0];
         events.dispatchEvent(new CatalogWidgetEvent("CWE_EXTRA_PARAM_REQUIRED_FOR_BUY"));
         events.dispatchEvent(new SelectProductEvent(_loc2_));
      }
      
      protected function createGridItem(param1:String, param2:int) : _SafeCls_1828
      {
         var _loc4_:_SafeCls_1828 = page.viewer.catalog.windowManager.buildFromXML(_gridItemLayout) as _SafeCls_1828;
         var _loc3_:_SafeCls_2654 = _SafeCls_2654(_SafeCls_2270(_loc4_.findChildByName("badgeWidget")).widget);
         _loc3_.type = "normal";
         _loc3_.badgeId = param1;
         _loc4_.id = param2;
         _loc4_.name = "badgeGridItem";
         _loc4_.procedure = badgeGridItemWindowProc;
         return _loc4_;
      }
      
      private function setBadgeGridItemSelectionBg(param1:int, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_itemGrid.getGridItemAt(param1));
         if(_loc3_ != null)
         {
            _SafeCls_2254(_loc3_.findChildByName("bg")).style = param2 ? 0 : 2;
         }
      }
      
      private function restoreSelectionState() : void
      {
         if(_SafeStr_4782 == null || _SafeStr_4999 == null)
         {
            return;
         }
         var _loc1_:int = _SafeStr_4999.indexOf(_SafeStr_4782);
         if(_loc1_ >= 0)
         {
            setBadgeGridItemSelectionBg(_loc1_,true);
         }
      }
      
      private function clearSelectedBadge(param1:Boolean = true) : void
      {
         var _loc2_:int = 0;
         if(_SafeStr_4782 != null && _SafeStr_4999 != null)
         {
            _loc2_ = _SafeStr_4999.indexOf(_SafeStr_4782);
            if(_loc2_ >= 0)
            {
               setBadgeGridItemSelectionBg(_loc2_,false);
            }
         }
         _SafeStr_4782 = null;
         if(param1)
         {
            events.dispatchEvent(new SetExtraPurchaseParameterEvent(""));
            page.dispatchWidgetEvent(new SetRoomPreviewerStuffDataEvent(getPreviewerStuffData("")));
         }
      }
      
      private function setSelectedBadgeByIndex(param1:int) : void
      {
         if(_SafeStr_4999 == null || param1 < 0 || param1 >= _SafeStr_4999.length)
         {
            return;
         }
         if(_SafeStr_4782 != null && _SafeStr_4999.indexOf(_SafeStr_4782) >= 0)
         {
            setBadgeGridItemSelectionBg(_SafeStr_4999.indexOf(_SafeStr_4782),false);
         }
         _SafeStr_4782 = _SafeStr_4999[param1];
         setBadgeGridItemSelectionBg(param1,true);
         events.dispatchEvent(new SetExtraPurchaseParameterEvent(_SafeStr_4782));
         page.dispatchWidgetEvent(new SetRoomPreviewerStuffDataEvent(getPreviewerStuffData(_SafeStr_4782)));
      }
      
      private function getBadgeGridItemWindow(param1:_SafeCls_1728) : _SafeCls_1828
      {
         var _loc2_:_SafeCls_1728 = param1;
         while(_loc2_ != null)
         {
            if(_loc2_.name == "badgeGridItem")
            {
               return _loc2_ as _SafeCls_1828;
            }
            _loc2_ = _loc2_.parent;
         }
         return null;
      }
      
      private function badgeGridItemWindowProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         var _loc3_:_SafeCls_1828 = getBadgeGridItemWindow(param2);
         if(_loc3_ != null)
         {
            setSelectedBadgeByIndex(_loc3_.id);
         }
      }
      
      private function getPreviewerStuffData(param1:String) : IStuffData
      {
         var _loc2_:Array = [];
         _loc2_.push("0");
         _loc2_.push(param1 == null ? "" : param1);
         _loc2_.push("");
         _loc2_.push("");
         var _loc3_:StringArrayStuffData = new StringArrayStuffData();
         _loc3_.setArray(_loc2_);
         return _loc3_;
      }
      
      private function onWidgetEvent(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:ITextFieldWindow = null;
         var _loc4_:WindowKeyboardEvent = null;
         if(param2 == null)
         {
            param2 = param1.target as _SafeCls_1728;
         }
         if(param1.type == "WME_CLICK")
         {
            if(param2 != null && param2.name == "search_placeholder")
            {
               focusSearchInput();
            }
            else if(param2 != null && (param2.name == "cancel_search_btn" || param2.parent != null && param2.parent.name == "cancel_search_btn"))
            {
               clearSearch();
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
            _SafeStr_7012 = normalizeSearchText(_loc3_.text);
            applyBadgeFilter();
            updateSearchUiState();
         }
         else if(param1.type == "WKE_KEY_DOWN")
         {
            if(param2 is ITextFieldWindow && param2.name == "search_input")
            {
               _loc4_ = param1 as WindowKeyboardEvent;
               if(_loc4_ != null && _loc4_.keyCode == 27)
               {
                  clearSearch();
               }
            }
         }
      }
      
      private function focusSearchInput() : void
      {
         var _loc1_:ITextFieldWindow = _window.findChildByName("search_input") as ITextFieldWindow;
         if(_loc1_ != null)
         {
            _loc1_.focus();
            _loc1_.setSelection(0,_loc1_.text.length);
         }
      }
      
      private function clearSearch() : void
      {
         var _loc1_:ITextFieldWindow = _window.findChildByName("search_input") as ITextFieldWindow;
         if(_loc1_ != null)
         {
            _loc1_.text = "";
            _loc1_.scrollH = 0;
         }
         _SafeStr_7012 = "";
         applyBadgeFilter();
         updateSearchUiState();
      }
      
      private function applyBadgeFilter(param1:Boolean = true) : void
      {
         _SafeStr_4999 = [];
         for each(var _loc2_ in _SafeStr_5733)
         {
            if(matchesSearch(_loc2_))
            {
               _SafeStr_4999.push(_loc2_);
            }
         }
         if(param1 && _SafeStr_4782 != null && _SafeStr_4999.indexOf(_SafeStr_4782) == -1)
         {
            clearSelectedBadge();
         }
         resetBadgeSelectorGrid();
      }
      
      private function matchesSearch(param1:String) : Boolean
      {
         if(_SafeStr_7012 == "")
         {
            return true;
         }
         var _loc2_:String = _SafeStr_6795[param1];
         return _loc2_ != null && _loc2_.indexOf(_SafeStr_7012) >= 0;
      }
      
      private function buildBadgeSearchText(param1:String) : String
      {
         if(param1 == null || _catalog == null || _catalog.localization == null)
         {
            return "";
         }
         return normalizeSearchText(param1 + " " + _catalog.localization.getBadgeName(param1) + " " + _catalog.localization.getBadgeDesc(param1));
      }
      
      private function normalizeSearchText(param1:String) : String
      {
         return param1 == null ? "" : param1.toLowerCase();
      }
      
      private function updateSearchUiState() : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc1_:ITextFieldWindow = _window.findChildByName("search_input") as ITextFieldWindow;
         var _loc3_:_SafeCls_1728 = _window.findChildByName("search_placeholder");
         var _loc2_:_SafeCls_1728 = _window.findChildByName("cancel_search_btn");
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
      
      private function onUserBadgesUpdated(param1:IMessageEvent) : void
      {
         refreshBadgeData();
         applyBadgeFilter();
         updateSearchUiState();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeCls_3926 = "_-4y"
 * @identifier _SafePkg_2931 = "_-a2A"
 * @identifier _SafeStr_4782 = "_-rR"
 * @identifier _SafeStr_4999 = "_-ZQ"
 * @identifier _SafeStr_5733 = "_-01x"
 * @identifier _SafeStr_6795 = "_-M1r"
 * @identifier _SafeStr_7012 = "_-L1y"
 * @identifier _SafeStr_7894 = "_-uS"
 */
