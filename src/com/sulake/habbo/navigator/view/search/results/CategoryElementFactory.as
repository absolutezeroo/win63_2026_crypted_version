package com.sulake.habbo.navigator.view.search.results
{
   import _SafePkg_2008._SafeCls_2172;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   
   public class CategoryElementFactory
   {
      
      private static const MARGIN_LAYOUT_CATEGORY_CONTAINER:int = 13;
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_5013:BlockResultsView;
      
      private var _SafeStr_6034:RoomEntryElementFactory;
      
      private var _SafeStr_9659:_SafeCls_1828;
      
      private var _SafeStr_9592:_SafeCls_1828;
      
      private var _SafeStr_9744:_SafeCls_1828;
      
      public function CategoryElementFactory(param1:HabboNewNavigator, param2:RoomEntryElementFactory)
      {
         super();
         _navigator = param1;
         _SafeStr_6034 = param2;
      }
      
      public function set blockResultsView(param1:BlockResultsView) : void
      {
         _SafeStr_5013 = param1;
      }
      
      public function set categoryTemplate(param1:_SafeCls_1828) : void
      {
         _SafeStr_9659 = param1;
      }
      
      public function set collapsedCategoryTemplate(param1:_SafeCls_1828) : void
      {
         _SafeStr_9592 = param1;
      }
      
      public function set noResultsTemplate(param1:_SafeCls_1828) : void
      {
         _SafeStr_9744 = param1;
      }
      
      public function getOpenCategoryElement(param1:Vector.<_SafeCls_2172>, param2:String, param3:int = -1, param4:int = 0, param5:int = -1) : _SafeCls_1828
      {
         var headerControls:IItemListWindow;
         var roomList:IItemListWindow;
         var colorMod:uint;
         var color:int;
         var colorModAccumulator:int;
         var currentTileContainer:IItemListWindow;
         var guestRoom:_SafeCls_2172;
         var alternatingColor:int;
         var guestRooms:Vector.<_SafeCls_2172> = param1;
         var title:String = param2;
         var showMoreId:int = param3;
         var actionAllowed:int = param4;
         var resultMode:int = param5;
         var container:_SafeCls_1828 = _SafeCls_1828(_SafeStr_9659.clone());
         container.width = _SafeStr_5013.itemListWidth - 13;
         container.height = 16 + _SafeStr_6034.rowEntryTemplateHeight * (guestRooms.length + 1);
         container.findChildByName("category_name").caption = title;
         container.findChildByName("category_back").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryBackClicked);
         container.findChildByName("category_back").visible = actionAllowed == 2;
         container.findChildByName("category_collapse").visible = actionAllowed != 2;
         container.findChildByName("category_collapse").id = showMoreId;
         container.findChildByName("category_collapse").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryCollapseClicked);
         container.findChildByName("category_name_region").id = showMoreId;
         container.findChildByName("category_name_region").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryCollapseClicked);
         container.findChildByName("category_show_more").id = showMoreId;
         container.findChildByName("category_show_more").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryShowMoreClicked);
         container.findChildByName("category_show_more").visible = actionAllowed == 1;
         container.findChildByName("category_add_quick_link").id = showMoreId;
         container.findChildByName("category_add_quick_link").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryAddQuickLinkClicked);
         container.findChildByName("category_content_background").background = true;
         container.findChildByName("category_content_background").height = 12 + _SafeStr_6034.rowEntryTemplateHeight * (guestRooms.length + 1);
         container.findChildByName("category_add_quick_link").visible = _navigator.currentResults.searchCodeOriginal.indexOf("official_view") == -1;
         headerControls = IItemListWindow(container.findChildByName("category_controls_itemlist"));
         if(_navigator.sessionData.isPerkAllowed("NAVIGATOR_ROOM_THUMBNAIL_CAMERA"))
         {
            headerControls.getListItemByName("category_toggle_tiles").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryToggleModeClicked);
            headerControls.getListItemByName("category_toggle_tiles").id = showMoreId;
            headerControls.getListItemByName("category_toggle_tiles").visible = resultMode == 0;
            headerControls.getListItemByName("category_toggle_rows").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryToggleModeClicked);
            headerControls.getListItemByName("category_toggle_rows").id = showMoreId;
            headerControls.getListItemByName("category_toggle_rows").visible = resultMode == 1;
         }
         else
         {
            headerControls.removeListItem(headerControls.getListItemByName("category_toggle_tiles"));
            headerControls.removeListItem(headerControls.getListItemByName("category_toggle_rows"));
         }
         headerControls.arrangeListItems();
         roomList = IItemListWindow(container.findChildByName("category_content"));
         if(resultMode == 0)
         {
            roomList.spacing = 0;
         }
         colorMod = 9412607;
         color = -1;
         colorModAccumulator = 1;
         currentTileContainer = null;
         for each(guestRoom in guestRooms)
         {
            alternatingColor = int(colorModAccumulator % 2 == 0 ? color : colorMod);
            if(resultMode == 0)
            {
               roomList.addListItem(_SafeStr_6034.getNewRowElement(guestRoom,alternatingColor));
               colorModAccumulator = colorModAccumulator + 1;
            }
            else
            {
               if(!currentTileContainer)
               {
                  currentTileContainer = _SafeStr_6034.getNewTileContainerElement();
                  roomList.addListItem(currentTileContainer);
                  currentTileContainer.addEventListener("WME_WHEEL",function(param1:WindowMouseEvent):void
                  {
                     _SafeStr_5013.itemList.scrollWithWheel(param1.delta,false);
                  });
               }
               currentTileContainer.addListItem(_SafeStr_6034.getNewTileElement(guestRoom,alternatingColor));
               if(currentTileContainer.numListItems >= 3)
               {
                  currentTileContainer = null;
                  colorModAccumulator = colorModAccumulator + 1;
               }
            }
         }
         roomList.arrangeListItems();
         return container;
      }
      
      public function getCollapsedCategoryElement(param1:String, param2:int = -1, param3:int = 0) : _SafeCls_1828
      {
         var _loc4_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_9592.clone());
         _loc4_.findChildByName("category_name").caption = param1;
         _loc4_.findChildByName("category_show_more").id = param2;
         _loc4_.findChildByName("category_show_more").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryShowMoreClicked);
         _loc4_.findChildByName("category_show_more").visible = param3 == 1;
         _loc4_.findChildByName("category_expand").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryExpandClicked);
         _loc4_.findChildByName("category_expand").id = param2;
         _loc4_.findChildByName("category_name_region").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryExpandClicked);
         _loc4_.findChildByName("category_name_region").id = param2;
         _loc4_.findChildByName("category_add_quick_link").addEventListener("WME_CLICK",_SafeStr_5013.onCategoryAddQuickLinkClicked);
         _loc4_.findChildByName("category_add_quick_link").id = param2;
         _loc4_.findChildByName("category_add_quick_link").visible = _navigator.currentResults.searchCodeOriginal.indexOf("official_view") == -1;
         _loc4_.width = _SafeStr_5013.itemListWidth - 13;
         IItemListWindow(_loc4_.findChildByName("category_controls_itemlist")).arrangeListItems();
         return _loc4_;
      }
      
      public function getNoResultsELement() : _SafeCls_1828
      {
         return _SafeCls_1828(_SafeStr_9744.clone());
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_5013 = "_-KE"
 * @identifier _SafeStr_6034 = "_-H2K"
 * @identifier _SafeStr_9592 = "_-lO"
 * @identifier _SafeStr_9659 = "_-VL"
 * @identifier _SafeStr_9744 = "_-k17"
 */
