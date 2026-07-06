package com.sulake.habbo.navigator.view.search.results
{
   import _SafePkg_1845._SafeCls_2107;
   import _SafePkg_1845._SafeCls_2012;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import flash.utils.Dictionary;
   
   public class BlockResultsView
   {
      
      private var _navigator:HabboNewNavigator;
      
      private var _itemList:IItemListWindow;
      
      private var _SafeStr_6449:CategoryElementFactory;
      
      private var _SafeStr_5039:Dictionary = new Dictionary();
      
      private var _SafeStr_6855:Dictionary = new Dictionary();
      
      private var _searchCodeViewMode:Dictionary = new Dictionary();
      
      public function BlockResultsView(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function get itemList() : IItemListWindow
      {
         return _itemList;
      }
      
      public function set itemList(param1:IItemListWindow) : void
      {
         _itemList = param1;
      }
      
      public function set categoryElementFactory(param1:CategoryElementFactory) : void
      {
         _SafeStr_6449 = param1;
      }
      
      public function displayCurrentResults() : void
      {
         var _loc1_:_SafeCls_1728 = null;
         var _loc4_:_SafeCls_2107 = null;
         var _loc2_:int = 0;
         var _loc3_:_SafeCls_2012 = null;
         if(_navigator.currentResults == null)
         {
            return;
         }
         _SafeStr_6855 = new Dictionary();
         _SafeStr_5039 = new Dictionary();
         _searchCodeViewMode = new Dictionary();
         _itemList.destroyListItems();
         if(_navigator.currentResults.resultSet.blocks.length == 0)
         {
            _itemList.addListItem(_SafeStr_6449.getNoResultsELement());
         }
         else
         {
            _loc4_ = _navigator.currentResults.resultSet;
            _loc2_ = 0;
            while(_loc2_ < _loc4_.blocks.length)
            {
               _loc3_ = _loc4_.blocks[_loc2_];
               _loc1_ = renderCurrentResultsBlock(_loc2_,(!isMinimized(_loc3_.searchCode) || isSingleBlock(_loc4_)) && !_loc3_.forceClosed);
               _loc1_.id = _loc2_;
               _itemList.addListItem(_loc1_);
               _SafeStr_6855[_loc2_] = _loc1_;
               _SafeStr_5039[_loc2_] = _loc3_.searchCode;
               _searchCodeViewMode[_loc2_] = _loc3_.viewMode;
               _loc2_++;
            }
         }
         _itemList.arrangeListItems();
      }
      
      public function onCategoryShowMoreClicked(param1:_SafeCls_1884) : void
      {
         _navigator.performSearch(_SafeStr_5039[param1.window.id],_navigator.currentResults.filteringData);
         _navigator.trackEventLog("browse.expandsearch","Results",HabboNewNavigator.getEventLogExtraStringFromSearch(_SafeStr_5039[param1.window.id],_navigator.currentResults.filteringData));
      }
      
      public function onCategoryBackClicked(param1:_SafeCls_1884) : void
      {
         _navigator.goBack();
      }
      
      public function onCategoryCollapseClicked(param1:_SafeCls_1884) : void
      {
         _navigator.sendAddCollapsedCategory(_SafeStr_5039[param1.window.id]);
         _navigator.collapsedCategories.push(_SafeStr_5039[param1.window.id]);
         replaceBlock(param1.window.id,false);
         _navigator.trackEventLog("browse.collapsecategory","Results",HabboNewNavigator.getEventLogExtraStringFromSearch(_SafeStr_5039[param1.window.id],_navigator.currentResults.filteringData));
      }
      
      public function onCategoryExpandClicked(param1:_SafeCls_1884) : void
      {
         _navigator.sendRemoveCollapsedCategory(_SafeStr_5039[param1.window.id]);
         _navigator.collapsedCategories.splice(_navigator.collapsedCategories.indexOf(_SafeStr_5039[param1.window.id]),1);
         replaceBlock(param1.window.id,true);
         _navigator.trackEventLog("browse.uncollapsecategory","Results",HabboNewNavigator.getEventLogExtraStringFromSearch(_SafeStr_5039[param1.window.id],_navigator.currentResults.filteringData));
      }
      
      public function onCategoryAddQuickLinkClicked(param1:_SafeCls_1884) : void
      {
         _navigator.addSavedSearch(_SafeStr_5039[param1.window.id],_navigator.currentResults.filteringData);
      }
      
      public function onCategoryToggleModeClicked(param1:_SafeCls_1884) : void
      {
         var _loc2_:int = getToggledViewMode(_searchCodeViewMode[param1.window.id]);
         _navigator.toggleSearchCodeViewMode(_SafeStr_5039[param1.window.id],_loc2_);
         _navigator.currentResults.resultSet.blocks[param1.window.id].viewMode = _loc2_;
         replaceBlock(param1.window.id,true);
         _searchCodeViewMode[param1.window.id] = _loc2_;
      }
      
      private function getToggledViewMode(param1:int) : int
      {
         if(param1 == 0)
         {
            return 1;
         }
         return 0;
      }
      
      public function get itemListWidth() : int
      {
         return _itemList.width;
      }
      
      private function isMinimized(param1:String) : Boolean
      {
         return _navigator.collapsedCategories.indexOf(param1) != -1;
      }
      
      private function isSingleBlock(param1:_SafeCls_2107) : Boolean
      {
         return param1.blocks.length == 1;
      }
      
      private function renderCurrentResultsBlock(param1:int, param2:Boolean) : _SafeCls_1728
      {
         var _loc5_:int = 0;
         var _loc3_:_SafeCls_2012 = _navigator.currentResults.resultSet.blocks[param1];
         var _loc4_:String = _loc3_.text == "" ? "${navigator.searchcode.title." + _loc3_.searchCode + "}" : _loc3_.text;
         if(param2)
         {
            _loc5_ = !_navigator.sessionData.isPerkAllowed("NAVIGATOR_ROOM_THUMBNAIL_CAMERA") && _navigator.currentResults.searchCodeOriginal != "official_view" ? 0 : _loc3_.viewMode;
            return _SafeStr_6449.getOpenCategoryElement(_loc3_.guestRooms,_loc4_,param1,_loc3_.actionAllowed,_loc5_);
         }
         return _SafeStr_6449.getCollapsedCategoryElement(_loc4_,param1,_loc3_.actionAllowed);
      }
      
      private function replaceBlock(param1:int, param2:Boolean) : void
      {
         var _loc4_:int = _itemList.getListItemIndex(_SafeStr_6855[param1]);
         _itemList.removeListItemAt(_loc4_);
         var _loc3_:_SafeCls_1728 = renderCurrentResultsBlock(param1,param2);
         _loc3_.id = param1;
         _itemList.addListItemAt(_loc3_,_loc4_);
         _SafeStr_6855[param1] = _loc3_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2012 = "_-N1i"
 * @identifier _SafeCls_2107 = "_-22j"
 * @identifier _SafePkg_1845 = "_-72i"
 * @identifier _SafeStr_5039 = "_-A1A"
 * @identifier _SafeStr_6449 = "_-U2n"
 * @identifier _SafeStr_6855 = "_-q1k"
 */
