package com.sulake.habbo.navigator.view
{
   import _SafePkg_1731._SafeCls_2185;
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_1804._SafeCls_3871;
   import _SafePkg_1804._SafeCls_2709;
   import _SafePkg_1804._SafeCls_3009;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.HabboNewNavigator;
   import com.sulake.habbo.navigator.roomsettings.RoomSettingsCtrl;
   import com.sulake.habbo.navigator.transitional.LegacyNavigator;
   import com.sulake.habbo.session.enum.RoomTradingLevelEnum;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RoomInfoPopup
   {
      
      private var _window:_SafeCls_1828;
      
      private var _navigator:HabboNewNavigator;
      
      private var _SafeStr_6993:Vector.<String> = new Vector.<String>(0);
      
      private var _SafeStr_4586:_SafeCls_2172 = null;
      
      private var _SafeStr_8017:Point = new Point(-1,-1);
      
      private var _SafeStr_5935:Boolean = false;
      
      private var _SafeStr_10133:Boolean;
      
      private var _SafeStr_6798:Boolean = false;
      
      private var _SafeStr_9465:Boolean;
      
      public function RoomInfoPopup(param1:HabboNewNavigator)
      {
         super();
         _navigator = param1;
      }
      
      public function show(param1:Boolean) : void
      {
         if(param1)
         {
            if(!_window)
            {
               createWindow();
            }
            populate();
            _window.visible = true;
         }
         else
         {
            _SafeStr_5935 = false;
            _SafeStr_6798 = false;
            if(_window)
            {
               _window.visible = false;
            }
         }
      }
      
      public function get visible() : Boolean
      {
         if(!_window)
         {
            return false;
         }
         return _window.visible;
      }
      
      public function showAt(param1:Boolean, param2:int, param3:int) : void
      {
         var _loc5_:Point = null;
         var _loc4_:Boolean = !this.visible;
         show(param1);
         if(param1)
         {
            _loc5_ = new Point(param2,param3 - _window.height / 2);
            if(_SafeStr_8017 != _loc5_)
            {
               if(_loc4_ && param1 && _SafeStr_4586)
               {
                  _navigator.trackEventLog("browse.openroominfo","Results",_SafeStr_4586.roomName,_SafeStr_4586.flatId);
               }
            }
            position = _loc5_;
            _window.activate();
         }
      }
      
      public function setData(param1:_SafeCls_2172) : void
      {
         if(_SafeStr_4586 == null || _SafeStr_4586.flatId != param1.flatId)
         {
            _SafeStr_5935 = false;
            _SafeStr_6798 = false;
         }
         this._SafeStr_4586 = param1;
      }
      
      public function getGlobalRectangle(param1:Rectangle) : void
      {
         _window.getGlobalRectangle(param1);
      }
      
      private function set position(param1:Point) : void
      {
         _window.position = param1;
         _SafeStr_8017 = param1;
      }
      
      private function get roomIsHome() : Boolean
      {
         if(_SafeStr_5935)
         {
            return _SafeStr_10133;
         }
         return _navigator.legacyNavigator.isRoomHome(_SafeStr_4586.flatId);
      }
      
      private function set roomIsHome(param1:Boolean) : void
      {
         _SafeStr_5935 = true;
         _SafeStr_10133 = param1;
      }
      
      private function get roomIsFavorite() : Boolean
      {
         if(_SafeStr_6798)
         {
            return _SafeStr_9465;
         }
         return _navigator.legacyNavigator.isRoomFavorite(_SafeStr_4586.flatId);
      }
      
      private function set roomIsFavorite(param1:Boolean) : void
      {
         _SafeStr_6798 = true;
         _SafeStr_9465 = param1;
      }
      
      private function populate() : void
      {
         var _loc7_:_SafeCls_2185 = null;
         var _loc5_:String = null;
         var _loc1_:String = null;
         var _loc10_:int = 0;
         if(_SafeStr_4586 == null)
         {
            return;
         }
         var _loc4_:IItemListWindow = IItemListWindow(_window.findChildByName("main_content"));
         var _loc9_:IItemListWindow = IItemListWindow(_window.findChildByName("header_content"));
         var _loc6_:IItemListWindow = IItemListWindow(_window.findChildByName("bottom_itemlist"));
         _window.findChildByName("room_owner_region").visible = _SafeStr_4586.showOwner;
         _window.findChildByName("room_group_region").visible = _SafeStr_4586.groupBadgeCode != "";
         _window.findChildByName("room_name").caption = _SafeStr_4586.roomName;
         _window.findChildByName("room_desc").caption = _SafeStr_4586.description;
         _window.findChildByName("owner_name").caption = _SafeStr_4586.ownerName;
         _window.findChildByName("room_owner_region").id = _SafeStr_4586.ownerId;
         _window.findChildByName("room_owner_region").procedure = ownerLinkProcedure;
         _window.findChildByName("favorite_region").procedure = roomFavoriteRegionProcedure;
         _window.findChildByName("home_region").procedure = homeRoomRegionProcedure;
         _window.findChildByName("settings_region").procedure = settingsRegionProcedure;
         _window.findChildByName("settings_container").visible = _SafeStr_4586.ownerName == _navigator.sessionData.userName;
         if(_navigator.context.configuration.getBoolean("room.report.enabled") && _SafeStr_4586.ownerName != _navigator.sessionData.userName)
         {
            _window.findChildByName("report_region").id = _SafeStr_4586.ownerId;
            _window.findChildByName("report_region").procedure = reportRegionProcedure;
            _window.findChildByName("report_region").visible = true;
            _window.findChildByName("report_container").visible = true;
         }
         else
         {
            _window.findChildByName("report_region").visible = false;
            _window.findChildByName("report_container").visible = false;
         }
         IItemListWindow(_window.findChildByName("midBottom_itemlist")).arrangeListItems();
         IStaticBitmapWrapperWindow(_window.findChildByName("favorite_icon")).assetUri = "newnavigator_icon_fav_" + (roomIsFavorite ? "yes" : "no");
         IStaticBitmapWrapperWindow(_window.findChildByName("home_icon")).assetUri = "newnavigator_icon_home_" + (roomIsHome ? "yes" : "no");
         var _loc8_:Boolean = _SafeStr_4586.groupBadgeCode != "";
         _window.findChildByName("room_group_badge").visible = _loc8_;
         _window.findChildByName("room_owner_region").visible = _SafeStr_4586.showOwner;
         _window.findChildByName("room_group_region").visible = _loc8_;
         _window.findChildByName("room_group_owner_container").visible = _loc8_ || _SafeStr_4586.showOwner;
         if(_loc8_)
         {
            _SafeCls_2654(_SafeCls_2270(_window.findChildByName("room_group_badge")).widget).badgeId = _SafeStr_4586.groupBadgeCode;
            _window.findChildByName("group_name").caption = _SafeStr_4586.groupName;
            _window.findChildByName("group_name").id = _SafeStr_4586.habboGroupId;
            _window.findChildByName("room_group_region").id = _SafeStr_4586.habboGroupId;
            _window.findChildByName("room_group_region").procedure = groupLinkProcedure;
            _loc7_ = _navigator.getCachedGroupDetails(_SafeStr_4586.habboGroupId);
            if(_loc7_)
            {
               if(_loc7_.isOwner)
               {
                  IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_admin")).assetUri = "newnavigator_icon_group_owner";
               }
               else if(_loc7_.isAdmin)
               {
                  IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_admin")).assetUri = "newnavigator_icon_group_admin";
               }
               else
               {
                  IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_admin")).assetUri = null;
               }
               IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_size")).assetUri = "${image.library.url}guilds/grouptype_icon_" + _loc7_.type + ".png";
               IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_furnish")).assetUri = !_loc7_.membersCanDecorate ? null : "${image.library.url}guilds/group_decorate_icon.png";
            }
         }
         else
         {
            IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_admin")).assetUri = null;
            IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_size")).assetUri = null;
            IStaticBitmapWrapperWindow(_window.findChildByName("group_mode_furnish")).assetUri = null;
         }
         var _loc3_:Boolean = _SafeStr_4586.roomAdExpiresInMin > 0;
         if(_loc3_)
         {
            _loc5_ = _navigator.localization.getLocalizationWithParams("navigator.eventsettings.name") + ": " + _SafeStr_4586.roomAdName;
            _loc1_ = _navigator.localization.getLocalizationWithParams("navigator.eventsettings.desc") + ": " + _SafeStr_4586.roomAdDescription + "\n";
            _loc1_ += _navigator.localization.getLocalizationWithParams("roomad.event.expiration_time") + FriendlyTime.getFriendlyTime(_navigator.localization,_SafeStr_4586.roomAdExpiresInMin * 60);
            _window.findChildByName("event_name").caption = _loc5_;
            _window.findChildByName("event_desc").caption = _loc1_;
         }
         _loc6_.getListItemByName("event_info").visible = _loc3_;
         _loc9_.arrangeListItems();
         _SafeStr_6993 = new Vector.<String>(0);
         var _loc2_:IItemListWindow = IItemListWindow(_window.findChildByName("tag_list"));
         _loc2_.destroyListItems();
         _loc10_ = 0;
         while(_loc10_ < _SafeStr_4586.tags.length)
         {
            _SafeStr_6993.push(_SafeStr_4586.tags[_loc10_]);
            _loc2_.addListItem(getNewTagItem(_SafeStr_4586.tags[_loc10_],_loc10_));
            _loc10_++;
         }
         clearProperties();
         addProperty("properties","${navigator.roompopup.property.trading}",RoomTradingLevelEnum.getLocalizationKey(_SafeStr_4586.tradeMode));
         if(_navigator.context.configuration.getBoolean("room.ranking.enabled"))
         {
            addProperty("properties","${navigator.roompopup.property.ranking}",_SafeStr_4586.ranking.toString());
         }
         addProperty("properties","${navigator.roompopup.property.max_users}",_SafeStr_4586.maxUserCount.toString());
         IStaticBitmapWrapperWindow(_window.findChildByName("room_thumbnail")).assetUri = "newnavigator_default_room";
         if(_navigator.sessionData.isPerkAllowed("NAVIGATOR_ROOM_THUMBNAIL_CAMERA"))
         {
            if(_SafeStr_4586.officialRoomPicRef != null)
            {
               if(_navigator.getBoolean("new.navigator.official.room.thumbnails.in.amazon"))
               {
                  IStaticBitmapWrapperWindow(_window.findChildByName("room_thumbnail")).assetUri = _navigator.getProperty("navigator.thumbnail.url_base") + _SafeStr_4586.flatId + ".png";
               }
               else
               {
                  IStaticBitmapWrapperWindow(_window.findChildByName("room_thumbnail")).assetUri = _navigator.getProperty("image.library.url") + _SafeStr_4586.officialRoomPicRef;
               }
            }
            else
            {
               IStaticBitmapWrapperWindow(_window.findChildByName("room_thumbnail")).assetUri = _navigator.getProperty("navigator.thumbnail.url_base") + _SafeStr_4586.flatId + ".png";
            }
         }
         _loc6_.arrangeListItems();
         _loc4_.arrangeListItems();
      }
      
      private function clearProperties() : void
      {
         IItemListWindow(_window.findChildByName("properties")).destroyListItems();
      }
      
      private function addProperty(param1:String, param2:String, param3:String) : void
      {
         var _loc5_:IItemListWindow = IItemListWindow(_window.findChildByName(param1));
         var _loc4_:_SafeCls_1828 = _SafeCls_1828(_navigator.windowManager.buildFromXML(XML(_navigator.assets.getAssetByName("property_xml").content)));
         _loc4_.findChildByName("property_name").caption = param2;
         _loc4_.findChildByName("property_value").caption = param3;
         _loc5_.addListItem(_loc4_);
      }
      
      private function getNewTagItem(param1:String, param2:int) : _SafeCls_1728
      {
         var _loc3_:_SafeCls_1828 = _SafeCls_1828(_navigator.windowManager.buildFromXML(XML(_navigator.assets.getAssetByName("tag_xml").content)));
         var _loc4_:IRegionWindow = IRegionWindow(_loc3_.findChildByName("tag_region"));
         _loc4_.id = param2;
         _loc4_.procedure = tagRegionProcedure;
         _loc4_.findChildByName("tag_text").caption = "#" + param1;
         return _loc4_;
      }
      
      private function createWindow() : void
      {
         _window = _SafeCls_1828(_navigator.windowManager.buildFromXML(XML(_navigator.assets.getAssetByName("room_info_popup_bubble_xml").content)));
      }
      
      private function ownerLinkProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.getExtendedProfile(param2.id);
            destroy();
         }
      }
      
      private function groupLinkProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.getGuildInfo(param2.id);
            destroy();
         }
      }
      
      private function reportRegionProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.habboHelp.reportRoom(_SafeStr_4586.flatId,_SafeStr_4586.roomName,_SafeStr_4586.description);
            destroy();
         }
      }
      
      private function tagRegionProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _navigator.performTagSearch(_SafeStr_6993[param2.id]);
            destroy();
         }
      }
      
      private function settingsRegionProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:RoomSettingsCtrl = null;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = LegacyNavigator(_navigator.legacyNavigator).roomSettingsCtrl;
            _loc3_.startRoomSettingsEditFromNavigator(_SafeStr_4586.flatId,_SafeStr_4586.habboGroupId);
            destroy();
         }
      }
      
      private function roomFavoriteRegionProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(!roomIsFavorite)
            {
               _navigator.communication.connection.send(new _SafeCls_3871(_SafeStr_4586.flatId));
               roomIsFavorite = true;
            }
            else
            {
               _navigator.communication.connection.send(new _SafeCls_2709(_SafeStr_4586.flatId));
               roomIsFavorite = false;
            }
            IStaticBitmapWrapperWindow(_window.findChildByName("favorite_icon")).assetUri = "newnavigator_icon_fav_" + (roomIsFavorite ? "yes" : "no");
         }
      }
      
      private function homeRoomRegionProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(!roomIsHome)
            {
               _navigator.communication.connection.send(new _SafeCls_3009(_SafeStr_4586.flatId));
               roomIsHome = true;
            }
            IStaticBitmapWrapperWindow(_window.findChildByName("home_icon")).assetUri = "newnavigator_icon_home_" + (roomIsHome ? "yes" : "no");
         }
      }
      
      public function refreshHomeState() : void
      {
         _SafeStr_5935 = false;
         if(_window && _window.visible && _SafeStr_4586)
         {
            IStaticBitmapWrapperWindow(_window.findChildByName("home_icon")).assetUri = "newnavigator_icon_home_" + (roomIsHome ? "yes" : "no");
         }
      }
      
      private function destroy() : void
      {
         if(_window)
         {
            _window.destroy();
         }
         _window = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2185 = "_-R1x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2709 = "_-V1I"
 * @identifier _SafeCls_3009 = "_-Xz"
 * @identifier _SafeCls_3871 = "_-U7"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafeStr_4586 = "_-mP"
 * @identifier _SafeStr_5935 = "_-m1g"
 * @identifier _SafeStr_6798 = "_-B1K"
 * @identifier _SafeStr_6993 = "_-A1k"
 * @identifier _SafeStr_8017 = "_-g10"
 * @identifier _SafeStr_9465 = "_-417"
 * @identifier _SafeStr_10133 = "_-22e"
 */
