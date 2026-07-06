package com.sulake.habbo.navigator.inroom
{
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_1804._SafeCls_2507;
   import _SafePkg_1804._SafeCls_3871;
   import _SafePkg_1804._SafeCls_2709;
   import _SafePkg_1804._SafeCls_3009;
   import _SafePkg_2557._SafeCls_3502;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.navigator.GuildInfoCtrl;
   import com.sulake.habbo.navigator.SimpleAlertView;
   import com.sulake.habbo.navigator.TagRenderer;
   import com.sulake.habbo.navigator.Util;
   import com.sulake.habbo.navigator._SafeCls_94;
   import com.sulake.habbo.session.IRoomSession;
   import com.sulake.habbo.utils._SafeCls_3877;
   import flash.events.Event;
   
   public class RoomInfoViewCtrl
   {
      
      private var _navigator:_SafeCls_94;
      
      private var _SafeStr_6620:GuildInfoCtrl;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_6391:TagRenderer;
      
      private var _embedExpanded:Boolean = false;
      
      private var _SafeStr_5208:Boolean = false;
      
      public function RoomInfoViewCtrl(param1:_SafeCls_94)
      {
         super();
         _navigator = param1;
         _SafeStr_6620 = new GuildInfoCtrl(_navigator);
         _SafeStr_6391 = new TagRenderer(_navigator);
      }
      
      public function dispose() : void
      {
         _navigator = null;
         _SafeStr_5208 = false;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6391)
         {
            _SafeStr_6391.dispose();
            _SafeStr_6391 = null;
         }
         if(_SafeStr_6620)
         {
            _SafeStr_6620.dispose();
            _SafeStr_6620 = null;
         }
      }
      
      public function close() : void
      {
         if(_window == null)
         {
            return;
         }
         _SafeStr_5208 = false;
         _window.dispose();
         _window = null;
         _navigator.events.dispatchEvent(new Event("HABBO_ROOM_SETTINGS_TRACKING_EVENT_CLOSED"));
      }
      
      public function reload() : void
      {
         if(_SafeStr_5208)
         {
            refresh();
         }
      }
      
      public function toggle() : void
      {
         if(_SafeStr_5208)
         {
            _SafeStr_5208 = false;
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
         }
         else
         {
            _SafeStr_5208 = true;
            refresh();
            if(_window != null)
            {
               _window.activate();
            }
         }
      }
      
      private function refresh() : void
      {
         if(_navigator.data.enteredGuestRoom == null)
         {
            return;
         }
         _SafeStr_6391.useHashTags = true;
         prepareWindow();
         Util.hideChildren(_window.content);
         refreshRoomDetails(_navigator.data.enteredGuestRoom);
         refreshEmbed();
         _SafeStr_6620.refresh(_window.content,_navigator.data.enteredGuestRoom);
         refreshButtons(_navigator.data.enteredGuestRoom);
         Util.moveChildrenToColumn(_window.content,["room_details","public_space_details","guild_info","embed_info","buttons_cont"],0,3);
         _window.findChildByName("guild_info").x = 11;
         _window.height = Util.getLowestPoint(_window.content) + 45;
      }
      
      private function isHome(param1:_SafeCls_2172) : Boolean
      {
         return param1 != null && param1.flatId == _navigator.data.homeRoomId;
      }
      
      private function refreshEmbed() : void
      {
         var _loc6_:ITextWindow = null;
         var _loc4_:ITextFieldWindow = null;
         var _loc3_:_SafeCls_1728 = null;
         var _loc1_:_SafeCls_1828 = _SafeCls_1828(find("embed_info"));
         var _loc2_:Boolean = _navigator.getBoolean("embed.showInRoomInfo");
         var _loc5_:Boolean = _navigator.data.enteredGuestRoom != null;
         if(_loc5_ && _loc2_)
         {
            _loc6_ = ITextWindow(_loc1_.findChildByName("embed_info_txt"));
            _loc4_ = ITextFieldWindow(_loc1_.findChildByName("embed_src_txt"));
            _loc3_ = _loc1_.findChildByName("embed_info_region");
            _loc1_.visible = true;
            if(_embedExpanded)
            {
               _loc4_.text = this.getEmbedData();
            }
            _loc6_.visible = _embedExpanded;
            _loc4_.visible = _embedExpanded;
            _loc3_.visible = false;
            _loc1_.height = Util.getLowestPoint(_loc1_) + 5;
            _loc3_.visible = true;
            _loc3_.height = _embedExpanded ? _loc4_.y : int(_loc1_.height);
         }
         else
         {
            _loc1_.visible = false;
         }
      }
      
      private function refreshRoomDetails(param1:_SafeCls_2172) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc4_:_SafeCls_1828 = _SafeCls_1828(find("room_details"));
         var _loc6_:ITextWindow = ITextWindow(find("room_name"));
         _loc6_.text = param1.roomName;
         _loc6_.height = _loc6_.textHeight + 5;
         var _loc2_:ITextWindow = ITextWindow(find("owner_name"));
         if(param1.showOwner && param1.ownerId > 0)
         {
            find("owner_name_cont").visible = true;
            _loc2_.visible = true;
            _loc2_.text = param1.ownerName;
            _SafeCls_3877.setUserInfoState(false,_loc4_);
         }
         else
         {
            find("owner_name_cont").visible = false;
         }
         var _loc3_:ITextWindow = ITextWindow(find("room_desc"));
         _loc3_.text = param1.description;
         _SafeStr_6391.refreshTags(_loc4_,param1.tags);
         _loc3_.visible = false;
         if(param1.description != "")
         {
            _loc3_.height = _loc3_.textHeight + 5;
            _loc3_.visible = true;
         }
         find("rating_region").visible = _navigator.data.canRate;
         ITextWindow(find("rating_txt")).text = "" + _navigator.data.currentRoomRating;
         var _loc5_:_SafeCls_1728 = _window.findChildByName("rating_txt");
         _window.findChildByName("rating_region").x = _loc5_.x + _loc5_.width + 5;
         find("ranking_cont").visible = param1.ranking > 0;
         ITextWindow(find("ranking_txt")).text = "" + param1.ranking;
         _navigator.refreshButton(_loc4_,"home",isHome(param1),null,0);
         _window.findChildByName("make_home_region").visible = !isHome(param1);
         _window.findChildByName("make_favourite_region").visible = !_navigator.data.currentRoomOwner && !_navigator.data.isCurrentRoomFavourite();
         _window.findChildByName("favourite_region").visible = !_navigator.data.currentRoomOwner && _navigator.data.isCurrentRoomFavourite();
         _window.findChildByName("floor_plan_editor_button").visible = _navigator.data.canEditRoomSettings;
         Util.moveChildrenToColumn(_loc4_,["room_name","owner_name_cont","rating_cont","ranking_cont","padding_cont","tags","room_desc","thumbnail_container"],_loc6_.y,0);
         _loc4_.visible = true;
         _loc4_.height = Util.getLowestPoint(_loc4_);
      }
      
      private function refreshStaffPick(param1:Boolean = false) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         if(_window)
         {
            _loc2_ = _window.findChildByName("staff_pick_button");
            if(!_navigator.data.roomPicker)
            {
               _loc2_.visible = false;
               return;
            }
            _loc2_.visible = true;
            if(param1)
            {
               _loc2_.caption = _navigator.getText(!_navigator.data.currentRoomIsStaffPick ? "navigator.staffpicks.unpick" : "navigator.staffpicks.pick");
            }
            else
            {
               _loc2_.caption = _navigator.getText(_navigator.data.currentRoomIsStaffPick ? "navigator.staffpicks.unpick" : "navigator.staffpicks.pick");
            }
         }
      }
      
      public function refreshButtons(param1:_SafeCls_2172) : void
      {
         var _loc3_:_SafeCls_1828 = null;
         if(_navigator.data.enteredGuestRoom == null || _window == null)
         {
            return;
         }
         find("room_settings_button").visible = _navigator.data.canEditRoomSettings;
         find("room_filter_button").visible = _navigator.data.canEditRoomSettings && _navigator.getBoolean("room.custom.filter.enabled");
         if(!_navigator.getBoolean("room.report.enabled"))
         {
            _loc3_ = _SafeCls_1828(find("room_report_button"));
            if(_loc3_)
            {
               _loc3_.visible = false;
            }
         }
         refreshStaffPick();
         var _loc6_:_SafeCls_1728 = find("room_muteall_button");
         _loc6_.visible = _navigator.data.enteredGuestRoom.canMute && _navigator.getBoolean("room_moderation.mute_all.enabled");
         var _loc5_:Boolean = _navigator.data.enteredGuestRoom.allInRoomMuted;
         _loc6_.caption = _loc5_ ? "${navigator.muteall_on}" : "${navigator.muteall_off}";
         var _loc7_:IRoomSession = _navigator.roomSessionManager.getSession(_navigator.data.enteredGuestRoom.flatId);
         find("floor_plan_editor_button").visible = _loc7_.roomControllerLevel >= 1;
         var _loc4_:_SafeCls_1828 = _SafeCls_1828(_window.findChildByName("buttons_cont"));
         var _loc2_:Array = ["room_settings_button","room_filter_button","floor_plan_editor_button","staff_pick_button","room_report_button","room_muteall_button"];
         Util.moveChildrenToColumn(_loc4_,_loc2_,0,3);
         _loc4_.visible = Util.hasVisibleChildren(_SafeCls_1828(_loc4_));
         _loc4_.height = Util.getLowestPoint(_loc4_);
      }
      
      private function prepareWindow() : void
      {
         var _loc1_:String = null;
         var _loc3_:String = null;
         _SafeStr_5208 = true;
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_2110(_navigator.getXmlWindow("iro_room_details_framed"));
         _window.center();
         addMouseClickListener(find("make_favourite_region"),onAddFavouriteClick);
         addMouseClickListener(find("favourite_region"),onRemoveFavouriteClick);
         addMouseClickListener(find("room_settings_button"),onRoomSettingsClick);
         addMouseClickListener(find("room_filter_button"),onRoomFilterButtonClick);
         addMouseClickListener(find("floor_plan_editor_button"),onFloorPlanEditorButtonClick);
         addMouseClickListener(find("room_muteall_button"),onMuteAllClick);
         addMouseClickListener(find("make_home_region"),onMakeHomeClick);
         addMouseClickListener(find("remove_rights_region"),onRemoveRights);
         addMouseClickListener(find("embed_src_txt"),onEmbedSrcClick);
         addMouseClickListener(find("staff_pick_button"),onStaffPick);
         addMouseClickListener(find("room_report_button"),onRoomReport);
         _navigator.refreshButton(IRegionWindow(find("remove_rights_region")),"remove_rights",_navigator.hasRoomRightsButIsNotOwner(_navigator.data.enteredGuestRoom.flatId),null,0);
         _navigator.refreshButton(IRegionWindow(find("make_home_region")),"make_home",true,null,0);
         _navigator.refreshButton(IRegionWindow(find("favourite_region")),"favourite",true,null,0);
         _navigator.refreshButton(IRegionWindow(find("make_favourite_region")),"make_favourite",true,null,0);
         _navigator.refreshButton(_SafeCls_1828(find("embed_info")),"icon_weblink",true,null,0);
         addMouseClickListener(_window.findChildByTag("close"),onCloseButtonClick);
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(_window.findChildByName("owner_name_cont"));
         _loc2_.procedure = onOwnerName;
         Util.layoutChildrenInArea(_loc2_,1000,10,2,5);
         setupLabelAndValue("rating_cont","rating_caption","rating_txt");
         setupLabelAndValue("ranking_cont","ranking_caption","ranking_txt");
         var _loc4_:_SafeCls_1828 = _SafeCls_1828(find("embed_info"));
         var _loc5_:ITextWindow = ITextWindow(find("embed_info_txt"));
         _loc5_.height = _loc5_.textHeight + 5;
         Util.moveChildrenToColumn(_loc4_,["embed_info_txt","embed_src_txt"],_loc5_.y,2);
         _loc4_.height = Util.getLowestPoint(_loc4_) + 5;
         _loc4_.findChildByName("embed_info_region").procedure = onEmbedInfo;
         if(_navigator.sessionData.isPerkAllowed("NAVIGATOR_ROOM_THUMBNAIL_CAMERA"))
         {
            _window.findChildByName("add_thumbnail_region").visible = _navigator.data.canEditRoomSettings;
            if(_navigator.data.canEditRoomSettings)
            {
               addMouseClickListener(find("add_thumbnail_region"),onAddRoomThumbnail);
            }
            _loc3_ = "";
            if(_navigator.data.enteredGuestRoom.officialRoomPicRef != null)
            {
               if(_navigator.getBoolean("new.navigator.official.room.thumbnails.in.amazon"))
               {
                  _loc1_ = _navigator.getProperty("navigator.thumbnail.url_base");
                  _loc3_ = _loc1_ + _navigator.data.enteredGuestRoom.flatId + ".png";
               }
               else
               {
                  _loc3_ = _navigator.getProperty("image.library.url") + _navigator.data.enteredGuestRoom.officialRoomPicRef;
               }
            }
            else
            {
               _loc1_ = _navigator.getProperty("navigator.thumbnail.url_base");
               _loc3_ = _loc1_ + _navigator.data.enteredGuestRoom.flatId + ".png";
            }
            IStaticBitmapWrapperWindow(_window.findChildByName("thumbnail_image")).assetUri = _loc3_;
         }
         else
         {
            _window.findChildByName("thumbnail_container").visible = false;
         }
      }
      
      private function setupLabelAndValue(param1:String, param2:String, param3:String) : void
      {
         var _loc4_:_SafeCls_1828 = _SafeCls_1828(find(param1));
         var _loc5_:ITextWindow = ITextWindow(_loc4_.findChildByName(param2));
         _loc5_.width = _loc5_.textWidth;
         Util.moveChildrenToRow(_loc4_,[param2,param3],_loc5_.x,_loc5_.y,3);
      }
      
      private function addMouseClickListener(param1:_SafeCls_1728, param2:Function) : void
      {
         if(param1 != null)
         {
            param1.addEventListener("WME_CLICK",param2);
         }
      }
      
      private function find(param1:String) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1728 = _window.findChildByName(param1);
         if(_loc2_ == null)
         {
            throw new Error("Window element with name: " + param1 + " cannot be found!");
         }
         return _loc2_;
      }
      
      public function onAddFavouriteClick(param1:_SafeCls_1884) : void
      {
         var _loc2_:SimpleAlertView = null;
         if(_navigator.data.enteredGuestRoom == null)
         {
            return;
         }
         if(_navigator.data.isFavouritesFull())
         {
            _loc2_ = new SimpleAlertView(_navigator,"${navigator.favouritesfull.title}","${navigator.favouritesfull.body}");
            _loc2_.show();
         }
         else
         {
            _navigator.trackGoogle("roomInfo","addFavourite");
            _navigator.send(new _SafeCls_3871(_navigator.data.enteredGuestRoom.flatId));
         }
      }
      
      public function onRemoveFavouriteClick(param1:_SafeCls_1884) : void
      {
         if(_navigator.data.enteredGuestRoom == null)
         {
            return;
         }
         _navigator.trackGoogle("roomInfo","removeFavourite");
         _navigator.send(new _SafeCls_2709(_navigator.data.enteredGuestRoom.flatId));
      }
      
      private function onRoomSettingsClick(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_2172 = _navigator.data.enteredGuestRoom;
         if(_loc2_ == null)
         {
            _SafeCls_51.log("No entered room data?!");
            return;
         }
         _navigator.trackGoogle("roomInfo","editRoomSettings");
         _navigator.roomSettingsCtrl.startRoomSettingsEdit(_loc2_.flatId);
         close();
      }
      
      private function onRoomFilterButtonClick(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_2172 = _navigator.data.enteredGuestRoom;
         if(_loc2_ == null)
         {
            _SafeCls_51.log("No entered room data?!");
            return;
         }
         _navigator.trackGoogle("roomInfo","editRoomFilter");
         _navigator.roomFilterCtrl.startRoomFilterEdit(_loc2_.flatId);
         close();
      }
      
      private function onFloorPlanEditorButtonClick(param1:_SafeCls_1884) : void
      {
         _navigator.trackGoogle("roomInfo","floorPlanEditor");
         _navigator.windowManager.displayFloorPlanEditor();
         close();
      }
      
      private function onMuteAllClick(param1:_SafeCls_1884) : void
      {
         _navigator.send(new _SafeCls_3502());
      }
      
      private function onMakeHomeClick(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_2172 = _navigator.data.enteredGuestRoom;
         if(_loc2_ == null)
         {
            _SafeCls_51.log("No entered room data?!");
            return;
         }
         _SafeCls_51.log("SETTING HOME ROOM TO: " + _loc2_.flatId);
         _navigator.trackGoogle("roomInfo","makeHome");
         _navigator.send(new _SafeCls_3009(_loc2_.flatId));
      }
      
      private function onCloseButtonClick(param1:_SafeCls_1884) : void
      {
         hideInfo(null);
      }
      
      private function onRemoveRights(param1:_SafeCls_1884) : void
      {
         _navigator.removeRoomRights(_navigator.enteredGuestRoomData.flatId);
         find("remove_rights_region").visible = false;
      }
      
      private function onStaffPick(param1:_SafeCls_1884) : void
      {
         refreshStaffPick(true);
         _navigator.send(new _SafeCls_2507(_navigator.data.enteredGuestRoom.flatId,_navigator.data.currentRoomIsStaffPick));
      }
      
      private function onRoomReport(param1:_SafeCls_1884) : void
      {
         _navigator.trackGoogle("roomInfo","reportRoom");
         var _loc2_:_SafeCls_2172 = _navigator.data.enteredGuestRoom;
         _navigator.habboHelp.reportRoom(_loc2_.flatId,_loc2_.roomName,_loc2_.description);
         close();
      }
      
      private function onEmbedSrcClick(param1:_SafeCls_1884) : void
      {
         var _loc2_:ITextFieldWindow = ITextFieldWindow(find("embed_src_txt"));
         _loc2_.setSelection(0,_loc2_.text.length);
         _navigator.trackGoogle("roomInfo","embedSrc");
      }
      
      private function onAddRoomThumbnail(param1:_SafeCls_1884) : void
      {
         (_navigator.windowManager as _SafeCls_50).context.createLinkEvent("roomThumbnailCamera/open");
         close();
         var _loc2_:String = _navigator.getProperty("navigator.thumbnail.url_base") + _navigator.data.enteredGuestRoom.flatId + ".png";
         _navigator.windowManager.resourceManager.removeAsset(_loc2_);
         _navigator.trackGoogle("roomInfo","addThumbnail");
      }
      
      private function hideInfo(param1:Event) : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         _SafeStr_5208 = false;
      }
      
      private function getEmbedData() : String
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         if(_navigator.data.enteredGuestRoom != null)
         {
            _loc2_ = "private";
            _loc3_ = "" + _navigator.data.enteredGuestRoom.flatId;
         }
         var _loc1_:String = _navigator.getProperty("user.hash");
         _navigator.registerParameter("navigator.embed.src","roomType",_loc2_);
         _navigator.registerParameter("navigator.embed.src","embedCode",_loc1_);
         _navigator.registerParameter("navigator.embed.src","roomId",_loc3_);
         return _navigator.getText("navigator.embed.src");
      }
      
      private function onEmbedInfo(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _embedExpanded = !_embedExpanded;
         refresh();
      }
      
      private function onOwnerName(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         _SafeCls_3877.onEntry(param1,param2);
         if(param1.type == "WME_CLICK")
         {
            _navigator.trackGoogle("roomInfo","extendedProfile");
            _navigator.trackGoogle("extendedProfile","navigator_roomInfo");
            _navigator.send(new _SafeCls_2154(_navigator.data.enteredGuestRoom.ownerId));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2507 = "_-K9"
 * @identifier _SafeCls_2709 = "_-V1I"
 * @identifier _SafeCls_3009 = "_-Xz"
 * @identifier _SafeCls_3502 = "_-6o"
 * @identifier _SafeCls_3871 = "_-U7"
 * @identifier _SafeCls_3877 = "_-i1G"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1804 = "_-R2s"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2557 = "_-zx"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_6391 = "_-U2h"
 * @identifier _SafeStr_6620 = "_-tK"
 */
