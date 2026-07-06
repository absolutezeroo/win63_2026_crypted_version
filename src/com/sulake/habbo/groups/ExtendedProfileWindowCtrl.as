package com.sulake.habbo.groups
{
   import _SafePkg_1731._SafeCls_3623;
   import _SafePkg_1731._SafeCls_2185;
   import _SafePkg_1731._SafeCls_3300;
   import _SafePkg_1731._SafeCls_3266;
   import _SafePkg_1731._SafeCls_2228;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_1789._SafeCls_1949;
   import _SafePkg_1789._SafeCls_3465;
   import _SafePkg_1789._SafeCls_3974;
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_1789._SafeCls_2680;
   import _SafePkg_1789._SafeCls_3846;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.communication.enum._SafeCls_3609;
   import com.sulake.habbo.friendlist._SafeCls_2095;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   import flash.geom.Rectangle;
   
   public class ExtendedProfileWindowCtrl implements _SafeCls_47, ILinkEventTracker
   {
      
      private var _SafeStr_4571:HabboGroupsManager;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5964:IItemListWindow;
      
      private var _SafeStr_8371:_SafeCls_1828;
      
      private var _SafeStr_4935:int;
      
      private var _SafeStr_6738:GroupDetailsCtrl;
      
      private var _SafeStr_6927:_SafeCls_1828;
      
      private var _SafeStr_4556:_SafeCls_2228;
      
      private var _SafeStr_7676:Boolean;
      
      private var _SafeStr_7764:Boolean = false;
      
      private var _playGlowOnNextBadgeUpdate:Boolean = true;
      
      private var _SafeStr_6955:Array = [];
      
      private var _badgeDetails:_SafeCls_2254;
      
      private var _SafeStr_5493:_SafeCls_481 = new _SafeCls_481();
      
      private var _SafeStr_8041:Boolean = false;
      
      public function ExtendedProfileWindowCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_4571 = param1;
         _SafeStr_6738 = new GroupDetailsCtrl(param1,false);
      }
      
      public function dispose() : void
      {
         _SafeStr_4571 = null;
         _SafeStr_5964 = null;
         _SafeStr_4556 = null;
         disposeBadgeDetails();
         clearBadgeGlowEffects();
         if(_SafeStr_5493)
         {
            _SafeStr_5493.dispose();
            _SafeStr_5493 = null;
         }
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_6738)
         {
            _SafeStr_6738.dispose();
            _SafeStr_6738 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4571 == null;
      }
      
      private function prepareWindow() : void
      {
         var _loc1_:int = 0;
         var _loc2_:_SafeCls_1728 = null;
         if(_window != null)
         {
            return;
         }
         if(_SafeStr_8371 == null)
         {
            _SafeStr_8371 = _SafeCls_1828(_SafeStr_4571.getXmlWindow("group_entry"));
         }
         if(_SafeStr_6927 == null)
         {
            _SafeStr_6927 = _SafeCls_1828(_SafeStr_4571.getXmlWindow("no_groups"));
            _SafeStr_6927.findChildByName("view_groups_button").procedure = onViewGroups;
         }
         _window = _SafeCls_2110(_SafeStr_4571.getXmlWindow("new_extended_profile"));
         _window.findChildByTag("close").procedure = onClose;
         _window.findChildByName("addasfriend_button").procedure = onAddAsFriend;
         _window.findChildByName("rooms_button").procedure = onRooms;
         _SafeStr_5964 = IItemListWindow(_window.findChildByName("groups_list"));
         _window.center();
         _window.findChildByName("change_looks").procedure = onChangeLooks;
         _window.findChildByName("change_badges").procedure = onChangeBadges;
         _window.findChildByName("badgeCountRegion").procedure = onBadgeCountClicked;
         _window.findChildByName("user_activity_points").visible = _SafeStr_4571.isActivityDisplayEnabled;
         _window.findChildByName("block_button").procedure = onBlock;
         _loc1_ = 0;
         while(_loc1_ < 5)
         {
            _loc2_ = _window.findChildByName("badge_" + _loc1_);
            if(_loc2_ != null)
            {
               _loc2_.addEventListener("WME_OVER",showBadgeInfo);
               _loc2_.addEventListener("WME_OUT",hideBadgeInfo);
            }
            _loc1_++;
         }
         for each(var _loc3_ in _SafeCls_2095.displayableStatuses)
         {
            _window.findChildByName(_SafeCls_2095.statusAsString(_loc3_) + "_friend_name_link_region").procedure = onRelationshipLink;
         }
      }
      
      public function onProfileChanged(param1:int) : void
      {
         if(_SafeStr_4556 != null && _SafeStr_4556.userId == param1 && _window != null && Boolean(_window.visible))
         {
            _SafeStr_4571.send(new _SafeCls_2154(param1));
            _SafeStr_7676 = true;
         }
      }
      
      public function onProfile(param1:_SafeCls_2228) : void
      {
         var _loc2_:Boolean = _SafeStr_4556 != null && _SafeStr_4556.userId == param1.userId && _window != null && Boolean(_window.visible);
         _SafeStr_4556 = param1;
         var _loc3_:_SafeCls_3623 = getSelectedGroup();
         if(_loc3_ == null)
         {
            if(_SafeStr_4556.guilds.length > 0)
            {
               _SafeStr_4935 = _SafeStr_4556.guilds[0].groupId;
               _loc3_ = _SafeStr_4556.guilds[0];
            }
            else
            {
               _SafeStr_4935 = 0;
            }
         }
         if(_SafeStr_4935 > 0)
         {
            _SafeStr_4571.send(new _SafeCls_1949(_SafeStr_4935,false));
         }
         refresh(_loc2_);
         _window.visible = true;
         if(!_SafeStr_7676)
         {
            _window.activate();
         }
         _SafeStr_7676 = false;
      }
      
      private function getSelectedGroup() : _SafeCls_3623
      {
         for each(var _loc1_ in _SafeStr_4556.guilds)
         {
            if(_loc1_.groupId == _SafeStr_4935)
            {
               return _loc1_;
            }
         }
         return null;
      }
      
      private function refresh(param1:Boolean = false) : void
      {
         prepareWindow();
         if(!param1)
         {
            clearSelectedBadges();
         }
         _playGlowOnNextBadgeUpdate = !param1;
         _SafeStr_8041 = true;
         _SafeStr_7764 = true;
         _SafeStr_4571.send(new _SafeCls_2680(_SafeStr_4556.userId));
         _SafeStr_4571.send(new _SafeCls_3846(_SafeStr_4556.userId));
         refreshHeader();
         refreshGroupList();
      }
      
      private function clearSelectedBadges() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_2654 = null;
         if(_window == null)
         {
            return;
         }
         _SafeStr_6955 = [];
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = _SafeCls_2654(_SafeCls_2270(_window.findChildByName("badge_" + _loc2_)).widget);
            _loc1_.type = "normal";
            _loc1_.badgeId = "";
            _loc2_++;
         }
      }
      
      private function refreshGroupList() : void
      {
         var _loc1_:_SafeCls_1828 = null;
         var _loc2_:_SafeCls_2654 = null;
         var _loc4_:_SafeCls_1828 = null;
         var _loc3_:Boolean = _SafeStr_4556.userId == _SafeStr_4571.avatarId;
         _SafeStr_5964.visible = _SafeStr_4556.guilds.length > 0;
         _SafeStr_5964.destroyListItems();
         for each(var _loc5_ in _SafeStr_4556.guilds)
         {
            _loc1_ = _SafeCls_1828(_SafeStr_8371.clone());
            _loc1_.id = _loc5_.groupId;
            _loc1_.findChildByName("bg_region").procedure = onSelectGroup;
            _loc1_.findChildByName("bg_region").id = _loc5_.groupId;
            _loc1_.findChildByName("clear_favourite").procedure = onClearFavourite;
            _loc1_.findChildByName("clear_favourite").visible = _loc5_.favourite && _loc3_;
            _loc1_.findChildByName("clear_favourite").id = _loc5_.groupId;
            _loc1_.findChildByName("make_favourite").procedure = onMakeFavourite;
            _loc1_.findChildByName("make_favourite").visible = !_loc5_.favourite && _loc3_;
            _loc1_.findChildByName("make_favourite").id = _loc5_.groupId;
            _loc2_ = _SafeCls_2654(_SafeCls_2270(_loc1_.findChildByName("group_pic_bitmap")).widget);
            _loc2_.type = "group";
            _loc2_.badgeId = _loc5_.badgeCode;
            _loc2_.groupId = _loc5_.groupId;
            _SafeStr_5964.addListItem(_loc1_);
         }
         refreshGroupListSelection();
         _SafeStr_4571.localization.registerParameter("extendedprofile.groups.count","count",_SafeStr_4556.guilds.length.toString());
         if(_SafeStr_4556.guilds.length < 1)
         {
            _loc4_ = _SafeCls_1828(_window.findChildByName("group_cont"));
            _loc4_.removeChildAt(0);
            _loc4_.addChild(_SafeStr_6927);
            _SafeStr_6927.findChildByName("no_groups_caption").caption = _SafeStr_4571.localization.getLocalization(_loc3_ ? "extendedprofile.nogroups.me" : "extendedprofile.nogroups.user");
            _SafeStr_6927.findChildByName("view_groups_button").visible = true;
         }
      }
      
      private function refreshGroupListSelection() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_1828 = null;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_5964.numListItems)
         {
            _loc1_ = _SafeCls_1828(_SafeStr_5964.getListItemAt(_loc2_));
            _loc1_.findChildByName("bg_selected_bitmap").visible = _SafeStr_4935 == _loc1_.id;
            _loc1_.findChildByName("bg_unselected_bitmap").visible = _SafeStr_4935 != _loc1_.id;
            _loc2_++;
         }
      }
      
      private function refreshHeader() : void
      {
         var _loc1_:Boolean = _SafeStr_4556.userId == _SafeStr_4571.avatarId;
         var _loc2_:Boolean = _SafeStr_4556.isHidden && !_loc1_;
         _window.findChildByName("motto_txt").caption = _SafeStr_4556.motto;
         _window.findChildByName("status_txt").visible = _SafeStr_4556.isFriend || _loc1_;
         _window.findChildByName("friend_request_sent_txt").visible = _SafeStr_4556.isFriendRequestSent;
         _window.findChildByName("online_icon").visible = _SafeStr_4556.onlineStatus == 1;
         _window.findChildByName("offline_icon").visible = _SafeStr_4556.onlineStatus == 0;
         _window.findChildByName("hidden_icon").visible = _SafeStr_4556.onlineStatus == 2;
         _window.findChildByName("status").invalidate();
         _SafeStr_4571.localization.registerParameter("extendedprofile.username","username",_SafeStr_4556.userName);
         _SafeStr_4571.localization.registerParameter("extendedprofile.created","created",_SafeStr_4556.creationDate);
         _SafeStr_4571.localization.registerParameter("extendedprofile.activitypoints","activitypoints",_SafeStr_4556.achievementScore.toString());
         _SafeStr_4571.localization.registerParameter("extendedprofile.last.login","lastlogin",_SafeStr_4556.lastAccessSinceInSeconds == -1 ? "-" : FriendlyTime.getFriendlyTime(_SafeStr_4571.localization,_SafeStr_4556.lastAccessSinceInSeconds,".ago"));
         _SafeStr_4571.localization.registerParameter("extendedprofile.friends.count","count",_SafeStr_4556.friendCount == -1 ? "-" : _SafeStr_4556.friendCount.toString());
         _window.findChildByName("bottom").visible = !_loc2_;
         _window.findChildByName("full_profile_hidden").visible = _loc2_;
         refreshAvatarImage();
         var _loc4_:Boolean = _SafeStr_4556.isFriend || _loc1_;
         _window.findChildByName("addasfriend_button").visible = !_SafeStr_4556.isFriend && !_SafeStr_4556.isFriendRequestSent && !_loc1_ && _SafeStr_4571.friendlist.canBeAskedForAFriend(_SafeStr_4556.userId);
         _window.findChildByName("ok_icon").visible = _loc4_;
         _window.findChildByName("status_txt").visible = _loc4_;
         _window.findChildByName("status_txt").caption = _SafeStr_4571.localization.getLocalization(_SafeStr_4556.isFriend ? "extendedprofile.friend" : "extendedprofile.me");
         _window.findChildByName("change_own_attributes").visible = _loc1_;
         _window.findChildByName("levelValue").caption = _SafeStr_4556.accountLevel.toString();
         _window.findChildByName("badgeCount").caption = _SafeStr_4556.totalBadges.toString();
         var _loc3_:_SafeCls_1728 = _window.findChildByName("badgeRank");
         if(_loc3_ != null)
         {
            _loc3_.visible = _SafeStr_4556.totalBadgesRank >= 0;
            if(_loc3_.visible)
            {
               _loc3_.caption = "(#" + _SafeStr_4556.totalBadgesRank.toString() + ")";
            }
         }
         _window.findChildByName("blocked_container").visible = _SafeStr_4571.sessionDataManager.isBlocked(_SafeStr_4556.userId);
         _window.findChildByName("block_button").visible = !_loc1_;
      }
      
      private function refreshRelationships() : void
      {
         var _loc1_:Boolean = _SafeStr_4571.getBoolean("relationship.status.enabled");
         if(_loc1_ && _window)
         {
            _window.findChildByName("rel_status_label_txt").visible = true;
            for each(var _loc2_ in _SafeCls_2095.displayableStatuses)
            {
               setRelationshipDetails(_loc2_);
            }
         }
      }
      
      private function setRelationshipDetails(param1:int) : void
      {
         var _loc4_:_SafeCls_3266 = _SafeStr_5493.getValue(param1);
         var _loc5_:String = _SafeCls_2095.statusAsString(param1);
         var _loc6_:_SafeCls_1728 = _window.findChildByName(_loc5_ + "_txt");
         var _loc3_:_SafeCls_1728 = _window.findChildByName(_loc5_ + "_friend_name_link_text");
         var _loc2_:_SafeCls_2270 = _SafeCls_2270(_window.findChildByName(_loc5_ + "_head"));
         if(_loc4_ && _loc4_.friendCount > 0)
         {
            _loc3_.caption = _loc4_.randomFriendName;
            _loc2_.visible = true;
            _SafeCls_2592(_loc2_.widget).figure = _loc4_.randomFriendFigure;
            if(_loc4_.friendCount > 1)
            {
               _loc6_.visible = true;
               _loc6_.invalidate();
               _loc6_.caption = _SafeStr_4571.localization.getLocalizationWithParams("extendedprofile.relstatus.others." + _loc5_,"","count","" + (_loc4_.friendCount - 1));
            }
            else
            {
               _loc6_.visible = false;
            }
         }
         else
         {
            _loc2_.visible = false;
            _loc3_.caption = "${extendedprofile.add.friends}";
            _loc6_.caption = "${extendedprofile.no.friends.in.this.category}";
            _loc6_.visible = true;
         }
      }
      
      public function onGroupDetails(param1:_SafeCls_2185) : void
      {
         var _loc2_:_SafeCls_1828 = null;
         if(_SafeStr_4935 == param1.groupId)
         {
            _loc2_ = _SafeCls_1828(_window.findChildByName("group_cont"));
            _loc2_.removeChildAt(0);
            _loc2_.invalidate();
            _SafeStr_6738.onGroupDetails(_loc2_,param1);
         }
      }
      
      public function onRelationshipStatusInfo(param1:int, param2:_SafeCls_481) : void
      {
         if(_SafeStr_4556 && relationshipUpdateExpected)
         {
            _SafeStr_5493 = param2.clone();
            refreshRelationships();
            relationshipUpdateExpected = false;
         }
      }
      
      public function onUserBadges(param1:int, param2:Array) : void
      {
         var _loc3_:Boolean = false;
         if(_SafeStr_4556 && badgeUpdateExpected && _window != null && _SafeStr_4556.userId == param1)
         {
            param2 = param2 == null ? [] : param2;
            _loc3_ = _playGlowOnNextBadgeUpdate;
            _playGlowOnNextBadgeUpdate = true;
            clearSelectedBadges();
            for each(var _loc4_ in param2)
            {
               if(!(_loc4_ == null || _loc4_.slotIndex < 0 || _loc4_.slotIndex > 4))
               {
                  _SafeStr_6955[_loc4_.slotIndex] = _loc4_;
                  setSelectedBadge(_loc4_.slotIndex,_loc4_,_loc3_);
               }
            }
            badgeUpdateExpected = false;
         }
      }
      
      private function setSelectedBadge(param1:int, param2:_SafeCls_3300, param3:Boolean) : void
      {
         var _loc5_:_SafeCls_2270 = _SafeCls_2270(_window.findChildByName("badge_" + param1));
         var _loc4_:_SafeCls_2654 = _loc5_.widget as _SafeCls_2654;
         var _loc6_:Boolean = isUncommonBadgeRarityEnabled();
         _loc4_.type = "normal";
         _loc4_.badgeId = param2.badgeCode;
         _loc4_.glowColor = _SafeCls_3609.isStandaloneTier(param2.badgeRarityId,_loc6_) ? int(_SafeCls_3609.getGlowColor(param2.badgeRarityId,_loc6_)) : -1;
         if(param3 && _loc4_.glowColor >= 0)
         {
            _loc4_.playGlow(uint(_loc4_.glowColor));
         }
      }
      
      private function isUncommonBadgeRarityEnabled() : Boolean
      {
         return _SafeStr_4571 != null && _SafeStr_4571.getBoolean("badge_rarity.uncommon");
      }
      
      private function showBadgeInfo(param1:WindowMouseEvent) : void
      {
         if(param1.window == null)
         {
            return;
         }
         var _loc5_:int = int(param1.window.name.replace("badge_",""));
         if(_loc5_ < 0 || _loc5_ > 4)
         {
            return;
         }
         var _loc4_:_SafeCls_3300 = _SafeStr_6955[_loc5_] as _SafeCls_3300;
         if(_loc4_ == null)
         {
            return;
         }
         var _loc2_:_SafeCls_2654 = _SafeCls_2270(param1.window).widget as _SafeCls_2654;
         if(_loc2_ != null && _loc2_.glowColor >= 0)
         {
            _loc2_.playGlow(uint(_loc2_.glowColor));
         }
         populateBadgeDetails(_SafeStr_4571.localization.getBadgeName(_loc4_.badgeCode),_SafeStr_4571.localization.getBadgeDesc(_loc4_.badgeCode),_loc4_);
         if(_badgeDetails.desktop != null)
         {
            _badgeDetails.desktop.addChild(_badgeDetails);
         }
         _badgeDetails.activate();
         var _loc3_:Rectangle = new Rectangle();
         param1.window.getGlobalRectangle(_loc3_);
         _badgeDetails.x = _loc3_.left + _loc3_.width;
         _badgeDetails.y = _loc3_.top + (_loc3_.height - _badgeDetails.height) / 2;
      }
      
      private function hideBadgeInfo(param1:WindowMouseEvent) : void
      {
         disposeBadgeDetails();
      }
      
      private function createBadgeDetails() : void
      {
         if(_badgeDetails != null)
         {
            return;
         }
         _badgeDetails = _SafeStr_4571.getXmlWindow("extended_profile_badge_details") as _SafeCls_2254;
         if(_badgeDetails == null)
         {
            throw new Error("Failed to construct extended profile badge details window from XML!");
         }
      }
      
      private function populateBadgeDetails(param1:String, param2:String, param3:_SafeCls_3300) : void
      {
         createBadgeDetails();
         var _loc5_:IItemListWindow = _badgeDetails.findChildByName("details_list") as IItemListWindow;
         var _loc8_:ITextWindow = _badgeDetails.findChildByName("name") as ITextWindow;
         var _loc9_:ITextWindow = _badgeDetails.findChildByName("description") as ITextWindow;
         var _loc6_:_SafeCls_2254 = _badgeDetails.findChildByName("rarity_tag") as _SafeCls_2254;
         var _loc4_:ITextWindow = _badgeDetails.findChildByName("rarity_border") as ITextWindow;
         var _loc11_:ITextWindow = _badgeDetails.findChildByName("rarity") as ITextWindow;
         var _loc7_:ITextWindow = _badgeDetails.findChildByName("owner_count") as ITextWindow;
         _loc8_.text = param1;
         _loc9_.visible = param2 != "";
         _loc9_.text = param2;
         var _loc10_:Boolean = param3 != null;
         _loc6_.visible = _loc10_;
         _loc4_.text = "";
         _loc11_.text = "";
         if(_loc10_)
         {
            _loc11_.textColor = 16777215;
            _loc11_.text = _SafeStr_4571.localization.getLocalizationWithParams("badge.rarity.badge","","rarity",_SafeStr_4571.localization.getLocalization(_SafeCls_3609.getLabelLocalizationKey(param3.badgeRarityId,isUncommonBadgeRarityEnabled())));
            _loc4_.text = _loc11_.text;
            _loc6_.color = _SafeCls_3609.getWhiteBackgroundTagColor(param3.badgeRarityId,isUncommonBadgeRarityEnabled());
         }
         var _loc12_:Boolean = param3 != null && _SafeCls_2379.shouldShowOwnerCount(param3.ownerCount);
         _loc7_.visible = _loc12_;
         _loc7_.text = "";
         if(_loc12_)
         {
            _loc7_.text = _SafeStr_4571.localization.getLocalizationWithParams("badge.owner_count","","count",_SafeCls_2379.formatOwnerCount(param3.ownerCount));
         }
         if(_loc5_ != null)
         {
            _loc5_.arrangeListItems();
            _badgeDetails.height = _loc5_.y + _loc5_.height + 6;
         }
      }
      
      private function disposeBadgeDetails() : void
      {
         if(_badgeDetails != null)
         {
            _badgeDetails.dispose();
            _badgeDetails = null;
         }
      }
      
      private function clearBadgeGlowEffects() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_2654 = null;
         _loc2_ = 0;
         while(_loc2_ < 5)
         {
            _loc1_ = getBadgeWidget(_loc2_);
            if(_loc1_ != null)
            {
               _loc1_.clearGlow();
            }
            _loc2_++;
         }
      }
      
      private function getBadgeWidget(param1:int) : _SafeCls_2654
      {
         if(_window == null)
         {
            return null;
         }
         var _loc2_:_SafeCls_2270 = _window.findChildByName("badge_" + param1) as _SafeCls_2270;
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.widget as _SafeCls_2654;
      }
      
      private function setProc(param1:String, param2:Function) : void
      {
         var _loc3_:_SafeCls_1728 = _window.findChildByName(param1);
         _loc3_.mouseThreshold = 0;
         _loc3_.procedure = param2;
      }
      
      private function onAddAsFriend(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(!_SafeStr_4571.friendlist.askForAFriend(_SafeStr_4556.userId,_SafeStr_4556.userName))
         {
            return;
         }
         _SafeStr_4556.isFriendRequestSent = true;
         refreshHeader();
      }
      
      private function onRooms(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4571.newNavigator.performSearch("hotel_view","owner:" + _SafeStr_4556.userName);
      }
      
      private function onBlock(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4571.windowManager.confirm("${extendedprofile.block_player.title}","${extendedprofile.block_player.desc}",0,onConfirmBlock);
      }
      
      private function onConfirmBlock(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         if(param1 == null || Boolean(param1.disposed))
         {
            return;
         }
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _SafeStr_4571.sessionDataManager.blockUser(_SafeStr_4556.userId);
            _window.findChildByName("blocked_container").visible = true;
         }
      }
      
      private function onConfirmUnblock(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         if(param1 == null || Boolean(param1.disposed))
         {
            return;
         }
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _SafeStr_4571.sessionDataManager.unblockUser(_SafeStr_4556.userId);
            _window.findChildByName("blocked_container").visible = false;
         }
      }
      
      public function get linkPattern() : String
      {
         return "profile/";
      }
      
      public function linkReceived(param1:String) : void
      {
         var _loc2_:Array = param1.split("/");
         if(_loc2_.length != 2)
         {
            return;
         }
         var _loc3_:String = _loc2_[1];
         if(_loc3_ == "unblock")
         {
            _SafeStr_4571.windowManager.confirm("${extendedprofile.unblock_player.title}","${extendedprofile.unblock_player.desc}",0,onConfirmUnblock);
         }
      }
      
      private function onRelationshipLink(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:String = null;
         var _loc3_:_SafeCls_3266 = null;
         var _loc5_:int = 0;
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         if(param1.target != null && param2.name != null && _SafeStr_5493 != null)
         {
            _loc4_ = param2.name.substr(0,param2.name.indexOf("_"));
            _loc3_ = _SafeStr_5493.getValue(_SafeCls_2095.stringAsStatus(_loc4_));
            if(_loc3_ != null)
            {
               _loc5_ = _loc3_.randomFriendId;
               if(_loc5_)
               {
                  _SafeStr_4571.showExtendedProfile(_loc5_);
               }
            }
            else
            {
               _SafeStr_4571.windowManager.alert("${extendedprofile.add.friends.alert.title}","${extendedprofile.add.friends.alert.body}",0,addFriendsAlertCallback);
            }
         }
      }
      
      private function onViewGroups(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4571.navigator.performGuildBaseSearch();
      }
      
      private function onSelectGroup(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4935 = param2.id;
         _SafeStr_4571.send(new _SafeCls_1949(_SafeStr_4935,false));
         _SafeStr_4571.send(new _SafeCls_2175("HabboGroups","" + param2.id,"select"));
         this.refreshGroupListSelection();
      }
      
      private function onMakeFavourite(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4571.send(new _SafeCls_3465(param2.id));
         _SafeStr_4571.send(new _SafeCls_2175("HabboGroups","" + param2.parent.id,"make favourite"));
         _SafeStr_4935 = param2.id;
      }
      
      private function onClearFavourite(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4571.send(new _SafeCls_3974(param2.id));
         _SafeStr_4571.send(new _SafeCls_2175("HabboGroups","" + param2.parent.id,"clear favourite"));
         _SafeStr_4935 = param2.id;
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         close();
      }
      
      private function onChangeLooks(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4571.context.createLinkEvent("avatareditor/open");
      }
      
      private function onChangeBadges(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4571.context.createLinkEvent("inventory/open/badges");
      }
      
      private function onBadgeCountClicked(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4571.context.createLinkEvent(_SafeCls_2379.getLink(0,-1,getBadgeLeaderboardPageForCurrentProfile()));
      }
      
      private function getBadgeLeaderboardPageForCurrentProfile() : int
      {
         return 0;
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            disposeBadgeDetails();
            clearBadgeGlowEffects();
            _window.visible = false;
         }
      }
      
      private function refreshAvatarImage(param1:Boolean = false) : void
      {
         var _loc2_:_SafeCls_2270 = _SafeCls_2270(_window.findChildByName("avatar_image"));
         var _loc3_:_SafeCls_2592 = _SafeCls_2592(_loc2_.widget);
         _loc3_.figure = _SafeStr_4556.figure;
      }
      
      public function updateVisibleExtendedProfile(param1:int) : void
      {
         if(_window != null && Boolean(_window.visible) && _SafeStr_4556 != null && _SafeStr_4556.userId != param1)
         {
            _SafeStr_4571.send(new _SafeCls_2154(param1));
         }
      }
      
      public function get badgeUpdateExpected() : Boolean
      {
         return _SafeStr_7764;
      }
      
      public function set badgeUpdateExpected(param1:Boolean) : void
      {
         _SafeStr_7764 = param1;
      }
      
      public function set relationshipUpdateExpected(param1:Boolean) : void
      {
         _SafeStr_8041 = param1;
      }
      
      public function get relationshipUpdateExpected() : Boolean
      {
         return _SafeStr_8041;
      }
      
      private function addFriendsAlertCallback(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         if(param2.type == "WE_OK")
         {
            _SafeStr_4571.context.createLinkEvent("friendbar/findfriends");
            close();
         }
         param1.dispose();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1949 = "_-1S"
 * @identifier _SafeCls_2095 = "_-R6"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2185 = "_-R1x"
 * @identifier _SafeCls_2228 = "_-tk"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2379 = "_-Qd"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2680 = "_-T2b"
 * @identifier _SafeCls_3266 = "_-U1N"
 * @identifier _SafeCls_3300 = "_-R23"
 * @identifier _SafeCls_3465 = "_-1d"
 * @identifier _SafeCls_3609 = "_-614"
 * @identifier _SafeCls_3623 = "_-Q17"
 * @identifier _SafeCls_3846 = "_-W2D"
 * @identifier _SafeCls_3974 = "_-9W"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_4935 = "_-02Z"
 * @identifier _SafeStr_5493 = "_-Lj"
 * @identifier _SafeStr_5964 = "_-H2z"
 * @identifier _SafeStr_6738 = "_-SW"
 * @identifier _SafeStr_6927 = "_-C1k"
 * @identifier _SafeStr_6955 = "_-E2u"
 * @identifier _SafeStr_7676 = "_-b1D"
 * @identifier _SafeStr_7764 = "_-Y2r"
 * @identifier _SafeStr_8041 = "_-52A"
 * @identifier _SafeStr_8371 = "_-u1w"
 */
