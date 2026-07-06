package com.sulake.habbo.navigator.view.search.results
{
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_1804._SafeCls_3871;
   import _SafePkg_1804._SafeCls_2709;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import com.sulake.habbo.navigator.view.search.ViewMode;
   import com.sulake.habbo.window.utils._SafeCls_4215;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   import flash.geom.Rectangle;
   
   public class RoomEntryElementFactory
   {
      
      public static const TILES_PER_CONTAINER:int = 3;
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_8571:_SafeCls_1828;
      
      private var _SafeStr_9487:_SafeCls_1828;
      
      private var _SafeStr_9445:IItemListWindow;
      
      private var _viewMode:int;
      
      public function RoomEntryElementFactory(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
         _viewMode = ViewMode.getViewMode("hotel_view");
      }
      
      public function set viewMode(param1:int) : void
      {
         _viewMode = param1;
      }
      
      public function set rowEntryTemplate(param1:_SafeCls_1828) : void
      {
         _SafeStr_8571 = param1;
      }
      
      public function set tileEntryTemplate(param1:_SafeCls_1828) : void
      {
         _SafeStr_9487 = param1;
      }
      
      public function set tileContainerTemplate(param1:IItemListWindow) : void
      {
         _SafeStr_9445 = param1;
      }
      
      public function get rowEntryTemplateHeight() : int
      {
         return _SafeStr_8571.height;
      }
      
      public function getNewRowElement(param1:_SafeCls_2172, param2:int, param3:int = -1) : _SafeCls_1828
      {
         var _loc4_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_8571.clone());
         if(param3 != -1)
         {
            _loc4_.width = param3;
         }
         _SafeCls_2254(_loc4_).color = RoomEntryUtils.getModulatedBackgroundColor(param2,_SafeCls_2254(_loc4_).color);
         updateCommonEntryElements(_loc4_,param1,false);
         _loc4_.findChildByName("grouphome_icon").visible = param1.groupBadgeCode != "";
         return _loc4_;
      }
      
      public function getNewTileElement(param1:_SafeCls_2172, param2:int) : _SafeCls_1828
      {
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_9487.clone());
         updateCommonEntryElements(_loc3_,param1,true);
         if(param1.groupBadgeCode != "")
         {
            _loc3_.findChildByName("room_group_badge").visible = true;
            _SafeCls_2654(_SafeCls_2270(_loc3_.findChildByName("room_group_badge")).widget).badgeId = param1.groupBadgeCode;
         }
         if(param1.officialRoomPicRef != null)
         {
            if(_navigator.getBoolean("new.navigator.official.room.thumbnails.in.amazon"))
            {
               IStaticBitmapWrapperWindow(_loc3_.findChildByName("room_pic_placeholder")).assetUri = _navigator.getProperty("navigator.thumbnail.url_base") + param1.officialRoomPicRef;
            }
            else
            {
               IStaticBitmapWrapperWindow(_loc3_.findChildByName("room_pic_placeholder")).assetUri = _navigator.getProperty("image.library.url") + param1.officialRoomPicRef;
            }
         }
         else
         {
            IStaticBitmapWrapperWindow(_loc3_.findChildByName("room_pic_placeholder")).assetUri = _navigator.getProperty("navigator.thumbnail.url_base") + param1.flatId + ".png";
         }
         return _loc3_;
      }
      
      private function updateCommonEntryElements(param1:_SafeCls_1828, param2:_SafeCls_2172, param3:Boolean) : void
      {
         param1.findChildByName("room_usercount").caption = param2.userCount.toString();
         param1.findChildByName("room_name").caption = ViewMode.isEventViewMode(_viewMode) ? param2.roomAdName : param2.roomName;
         param1.findChildByName("go_to_room_region").id = param2.flatId;
         param1.findChildByName("go_to_room_region").addEventListener("WME_CLICK",onGoButtonClicked);
         param1.findChildByName("go_to_room_region").addEventListener("WME_OVER",param3 ? onTileGoToRoomMouseOver : onGoToRoomMouseOver);
         param1.findChildByName("info_popup_click_region").id = param2.flatId;
         param1.findChildByName("info_popup_click_region").addEventListener("WME_CLICK",onMouseClicked);
         param1.findChildByName("info_popup_click_region").addEventListener("WME_OVER",onRoomRoomInfoMouseOver);
         _SafeCls_2254(param1.findChildByName("room_info_usercount_border")).color = _SafeCls_4215.getUserCountColor(param2.userCount,param2.maxUserCount);
         IStaticBitmapWrapperWindow(param1.findChildByName("doormode_icon")).assetUri = RoomEntryUtils.getDoorModeIconAsset(param2.doorMode);
      }
      
      public function getNewTileContainerElement() : IItemListWindow
      {
         return _SafeStr_9445.clone() as IItemListWindow;
      }
      
      private function onGoButtonClicked(param1:_SafeCls_1884) : void
      {
         _navigator.goToRoom(param1.window.id);
      }
      
      private function onMouseClicked(param1:_SafeCls_1884) : void
      {
         var _loc2_:Rectangle = new Rectangle();
         param1.window.getGlobalRectangle(_loc2_);
         _navigator.view.showRoomInfoBubbleAt(_navigator.currentResults.findGuestRoom(param1.window.id),_loc2_.right,(_loc2_.bottom - _loc2_.top) / 2 + _loc2_.top);
      }
      
      private function onRoomRoomInfoMouseOver(param1:_SafeCls_1884) : void
      {
         var _loc2_:Rectangle = null;
         if(_navigator.view.isRoomInfoBubbleVisible)
         {
            _loc2_ = new Rectangle();
            param1.window.getGlobalRectangle(_loc2_);
            _navigator.view.showRoomInfoBubbleAt(_navigator.currentResults.findGuestRoom(param1.window.id),_loc2_.right,(_loc2_.bottom - _loc2_.top) / 2 + _loc2_.top,true);
         }
      }
      
      private function onTileGoToRoomMouseOver(param1:_SafeCls_1884) : void
      {
         var _loc2_:Rectangle = null;
         if(_navigator.view.isRoomInfoBubbleVisible)
         {
            _loc2_ = new Rectangle();
            param1.window.getGlobalRectangle(_loc2_);
            _navigator.view.showRoomInfoBubbleAt(_navigator.currentResults.findGuestRoom(param1.window.id),_loc2_.right - 6,(_loc2_.bottom - _loc2_.top) / 2 + _loc2_.top + 56,true);
         }
      }
      
      private function onGoToRoomMouseOver(param1:_SafeCls_1884) : void
      {
         var _loc2_:Rectangle = null;
         if(_navigator.view.isRoomInfoBubbleVisible)
         {
            _loc2_ = new Rectangle();
            param1.window.getGlobalRectangle(_loc2_);
            _navigator.view.showRoomInfoBubbleAt(_navigator.currentResults.findGuestRoom(param1.window.id),_loc2_.right + 20,(_loc2_.bottom - _loc2_.top) / 2 + _loc2_.top,true);
         }
      }
      
      private function onOwnerLinkClicked(param1:_SafeCls_1884) : void
      {
         _navigator.getExtendedProfile(param1.window.id);
      }
      
      private function onGroupLinkClicked(param1:_SafeCls_1884) : void
      {
         _navigator.getGuildInfo(param1.window.id);
      }
      
      private function onFavoriteRegionClicked(param1:_SafeCls_1884) : void
      {
         var _loc2_:Boolean = _navigator.legacyNavigator.isRoomFavorite(param1.window.id);
         if(_loc2_)
         {
            _navigator.communication.connection.send(new _SafeCls_2709(param1.window.id));
         }
         else
         {
            _navigator.communication.connection.send(new _SafeCls_3871(param1.window.id));
         }
         IStaticBitmapWrapperWindow(IRegionWindow(param1.window).findChildByName("favourite_icon")).assetUri = RoomEntryUtils.getFavoriteIcon(!_loc2_);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2709 = "_-V1I"
 * @identifier _SafeCls_3871 = "_-U7"
 * @identifier _SafeCls_4215 = "_-f1G"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_8571 = "_-Tr"
 * @identifier _SafeStr_9445 = "_-41n"
 * @identifier _SafeStr_9487 = "_-X1b"
 */
