package com.sulake.habbo.groups
{
   import _SafePkg_1731._SafeCls_1930;
   import _SafePkg_1731._SafeCls_1730;
   import _SafePkg_1731._SafeCls_2076;
   import _SafePkg_1731._SafeCls_2096;
   import _SafePkg_1731._SafeCls_1768;
   import _SafePkg_1731._SafeCls_1983;
   import _SafePkg_1731._SafeCls_2233;
   import _SafePkg_1891._SafeCls_2858;
   import _SafePkg_1789._SafeCls_3129;
   import _SafePkg_1789._SafeCls_2908;
   import _SafePkg_1789._SafeCls_2154;
   import _SafePkg_1789._SafeCls_2867;
   import _SafePkg_1789._SafeCls_2425;
   import _SafePkg_1789._SafeCls_3648;
   import _SafePkg_1789._SafeCls_2681;
   import _SafePkg_1789._SafeCls_3772;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.utils.InfoText;
   import com.sulake.habbo.utils.LoadingIcon;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.utils.Timer;
   import flash.utils.getTimer;
   
   public class GuildMembersWindowCtrl implements _SafeCls_47
   {
      
      public static const REQUEST_PAGE_RATELIMIT:uint = 500;
      
      private static const MEMBER_SPACING:Point = new Point(5,5);
      
      private var _SafeStr_4571:HabboGroupsManager;
      
      private var _window:_SafeCls_2110;
      
      private var _groupId:int;
      
      private var _SafeStr_5342:Timer = new Timer(1000,1);
      
      private var _SafeStr_4556:_SafeCls_2096;
      
      private var _SafeStr_5423:InfoText;
      
      private var _loadingIcon:LoadingIcon;
      
      private var _SafeStr_4846:int = -1;
      
      private var _SafeStr_6941:int = -1;
      
      private var _SafeStr_8573:int = 0;
      
      public function GuildMembersWindowCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_4571 = param1;
         _SafeStr_5342.addEventListener("timer",onSearchTimer);
         _loadingIcon = new LoadingIcon();
      }
      
      public function dispose() : void
      {
         _SafeStr_4571 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_SafeStr_5423 != null)
         {
            _SafeStr_5423.dispose();
            _SafeStr_5423 = null;
         }
         if(_SafeStr_5342)
         {
            _SafeStr_5342.removeEventListener("timer",onSearchTimer);
            _SafeStr_5342.stop();
            _SafeStr_5342 = null;
         }
         if(_loadingIcon)
         {
            _loadingIcon.dispose();
            _loadingIcon = null;
         }
      }
      
      private function setSearchingIcon(param1:Boolean) : void
      {
         if(_window)
         {
            _loadingIcon.setVisible(IIconWindow(_window.findChildByName("searching_icon")),param1);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4571 == null;
      }
      
      public function onGuildMembers(param1:IMessageEvent) : void
      {
         _SafeStr_4556 = _SafeCls_2233(param1).data;
         show();
         populateSearchTypes();
         populateUserNameFilter();
      }
      
      public function onGuildMembershipUpdated(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1730 = _SafeCls_1730(param1);
         if(_SafeStr_4556 != null && _SafeStr_4556.groupId == _loc2_.guildId)
         {
            _SafeStr_4556.update(_loc2_.data);
            reload();
         }
      }
      
      public function onGuildMemberMgmtFailed(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1768 = _SafeCls_1768(param1);
         var _loc3_:int = _loc2_.reason;
         var _loc4_:String = "group.membermgmt.fail." + _loc3_;
         var _loc5_:String = _SafeStr_4571.localization.getLocalization(_loc4_,_loc4_);
         _SafeStr_4571.windowManager.alert("${group.membermgmt.fail.title}",_loc5_,0,null);
         if(_SafeStr_4556 != null && _SafeStr_4556.groupId == _loc2_.guildId && _window != null && Boolean(_window.visible))
         {
            doSearch(_SafeStr_4556.pageIndex);
         }
      }
      
      public function onGuildMembershipRejected(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_1930 = _SafeCls_1930(param1);
         if(_window && _window.visible && _SafeStr_4556 != null && _SafeStr_4556.groupId == _loc2_.getParser().guildId)
         {
            doSearch(_SafeStr_4556.pageIndex);
         }
      }
      
      public function onMembershipRequested(param1:IMessageEvent) : void
      {
         var _loc2_:_SafeCls_2858 = _SafeCls_2076(param1).getParser();
         if(_window && _window.visible && _SafeStr_4556 != null && _SafeStr_4556.groupId == _loc2_.groupId)
         {
            doSearch(_SafeStr_4556.pageIndex);
         }
      }
      
      public function onMembersClick(param1:int, param2:int) : void
      {
         if(!_SafeStr_4571.getBoolean("groupMembers.enabled"))
         {
            return;
         }
         if(_window != null && Boolean(_window.visible) && _groupId == param1)
         {
            close();
         }
         else
         {
            if(_SafeStr_5423)
            {
               _SafeStr_5423.goBackToInitialState();
            }
            _groupId = param1;
            _SafeStr_4571.send(new _SafeCls_2908(param1,0,"",param2));
         }
      }
      
      public function show() : void
      {
         prepareWindow();
         refresh();
         _window.visible = true;
         _window.activate();
      }
      
      public function reload() : void
      {
         if(_window != null && Boolean(_window.visible))
         {
            refresh();
         }
      }
      
      private function refresh() : void
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc6_:String = null;
         _SafeStr_4571.localization.registerParameter("group.members.title","groupName",_SafeStr_4556.groupName);
         var _loc7_:_SafeCls_1828 = _SafeCls_1828(_window.findChildByName("members_cont"));
         var _loc8_:Array = _SafeStr_4556.entries;
         _loc4_ = 0;
         while(_loc4_ < _SafeStr_4556.pageSize)
         {
            refreshEntry(_loc7_,_loc4_,_loc8_[_loc4_]);
            _loc4_++;
         }
         var _loc1_:_SafeCls_2654 = _SafeCls_2270(_window.findChildByName("group_logo")).widget as _SafeCls_2654;
         _loc1_.badgeId = _SafeStr_4556.badgeCode;
         _loc1_.groupId = _SafeStr_4556.groupId;
         _SafeStr_4846 = _SafeStr_4556.pageIndex;
         if(_SafeStr_4556.pageIndex == _SafeStr_6941)
         {
            _SafeStr_6941 = -1;
         }
         var _loc3_:String = _SafeStr_4571.localization.getLocalization("group.members.pageinfo");
         var _loc2_:Array = _loc3_.split("%page%");
         if(_loc2_.length == 2)
         {
            _loc5_ = _loc2_[0];
            _loc6_ = _loc2_[1];
            pageTextStart.text = _loc5_.replace("%amount%",_SafeStr_4556.totalEntries);
            pageTextEnd.text = _loc6_.replace("%totalPages%",_SafeStr_4556.totalPages);
            pageNumberInput.text = _SafeStr_4556.pageIndex + 1 + "";
         }
         _window.findChildByName("previous_page_button").visible = hasPreviousPage();
         _window.findChildByName("next_page_button").visible = hasNextPage();
      }
      
      private function onPageInputClickAway(param1:WindowMouseEvent) : void
      {
         if(param1.related != null && param1.related.tags.indexOf("close") != -1)
         {
            return;
         }
         navigateToInputPage();
      }
      
      private function onPageInputDown(param1:WindowKeyboardEvent) : void
      {
         var _loc2_:WindowKeyboardEvent = param1 as WindowKeyboardEvent;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.keyCode == 13)
         {
            navigateToInputPage();
         }
      }
      
      private function navigateToInputPage() : void
      {
         var _loc2_:int = int(pageNumberInput.text);
         var _loc1_:int = limitPageIndex(_loc2_ - 1) + 1;
         if(_loc1_ != _loc2_)
         {
            pageNumberInput.text = String(_loc1_);
         }
         doSearch(_loc1_ - 1);
      }
      
      private function prepareWindow() : void
      {
         if(_window != null)
         {
            return;
         }
         _window = _SafeCls_2110(_SafeStr_4571.getXmlWindow("guild_members_window"));
         _window.findChildByTag("close").procedure = onClose;
         _window.findChildByName("previous_page_button").procedure = onPreviousPage;
         _window.findChildByName("next_page_button").procedure = onNextPage;
         _SafeStr_5423 = new InfoText(ITextFieldWindow(_window.findChildByName("filter_members_input")),_SafeStr_4571.localization.getLocalization("group.members.searchinfo"));
         pageNumberInput.restrict = "0-9";
         pageNumberInput.addEventListener("WKE_KEY_DOWN",onPageInputDown);
         pageNumberInput.addEventListener("WME_CLICK_AWAY",onPageInputClickAway);
         _window.center();
      }
      
      private function onClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         close();
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            _groupId = 0;
            _window.visible = false;
         }
      }
      
      private function refreshEntry(param1:_SafeCls_1828, param2:int, param3:_SafeCls_1983) : void
      {
         var _loc4_:_SafeCls_1828 = _SafeCls_1828(param1.getChildAt(param2));
         if(_loc4_ == null)
         {
            if(param3 == null)
            {
               return;
            }
            _loc4_ = getListEntry();
            _loc4_.tags[0] = "" + param2;
            param1.addChild(_loc4_);
            _loc4_.x = param2 % 2 == 0 ? 0 : _loc4_.width + MEMBER_SPACING.x;
            _loc4_.y = Math.floor(param2 / 2) * (_loc4_.height + MEMBER_SPACING.y);
         }
         if(param3 != null)
         {
            refreshUserEntry(_loc4_,param3);
            _loc4_.visible = true;
         }
         else
         {
            _loc4_.visible = false;
         }
      }
      
      public function refreshUserEntry(param1:_SafeCls_1828, param2:_SafeCls_1983) : void
      {
         var _loc8_:Boolean = false;
         param1.findChildByName("user_name_txt").caption = param2.userName;
         param1.findChildByName("icon_owner").visible = param2.owner;
         this.setAdminState(param2.member,param2.admin,param1);
         var _loc5_:_SafeCls_1728 = param1.findChildByName("admin_container");
         _loc5_.visible = !_loc8_ && (param2.admin || _SafeStr_4556.allowedToManage);
         var _loc9_:IRegionWindow = IRegionWindow(param1.findChildByName("bg_region"));
         _loc9_.id = param2.userId;
         this.setRemoveState(false,param1);
         this.setActionLinkState(false,param1);
         _loc8_ = param2.userId == _SafeStr_4571.avatarId;
         var _loc11_:IRegionWindow = IRegionWindow(param1.findChildByName("remove_region"));
         _loc11_.toolTipCaption = _SafeStr_4571.localization.getLocalization(param2.member ? "group.members.kick" : "group.members.reject");
         _loc11_.visible = !param2.owner && !_loc8_ && _SafeStr_4556.allowedToManage && !param2.blocked;
         _loc11_.id = param2.userId;
         var _loc6_:Boolean = param2.member && !param2.owner && !_loc8_ && _SafeStr_4556.allowedToManage && _SafeStr_4571.getBoolean("group.blocking.enabled") && !param2.blocked;
         var _loc3_:IRegionWindow = IRegionWindow(param1.findChildByName("block_region"));
         _loc3_.toolTipCaption = _SafeStr_4571.localization.getLocalization("group.members.block");
         _loc3_.visible = _loc6_;
         _loc3_.id = param2.userId;
         var _loc4_:Boolean = !_loc8_ && _SafeStr_4556.allowedToManage;
         var _loc10_:IRegionWindow = IRegionWindow(param1.findChildByName("action_link_region"));
         _loc10_.visible = _loc4_;
         _loc10_.id = param2.userId;
         var _loc7_:ITextWindow = ITextWindow(param1.findChildByName("member_since_txt"));
         _loc7_.visible = !_loc4_ && param2.memberSince != "";
         _SafeStr_4571.localization.registerParameter("group.members.since","date",param2.memberSince);
         _loc7_.caption = _SafeStr_4571.localization.getLocalization("group.members.since");
         _SafeCls_2592(_SafeCls_2270(param1.findChildByName("avatar_image")).widget).figure = param2.figure;
         if(param2.blocked)
         {
            setActionLink(param1,"group.members.unblock",false);
         }
         else if(param2.owner)
         {
            setActionLink(param1,"group.members.owner",false);
         }
         else if(param2.admin)
         {
            setActionLink(param1,"group.members.removerights",true);
         }
         else if(param2.member)
         {
            setActionLink(param1,"group.members.giverights",true);
         }
         else
         {
            setActionLink(param1,"group.members.accept",true);
         }
      }
      
      public function getListEntry() : _SafeCls_1828
      {
         var _loc1_:_SafeCls_1828 = _SafeCls_1828(_SafeStr_4571.getXmlWindow("member_entry"));
         var _loc3_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("bg_region"));
         _loc3_.procedure = onBg;
         var _loc2_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("block_region"));
         _loc2_.addEventListener("WME_OVER",onRemoveMouseOver);
         _loc2_.addEventListener("WME_OUT",onRemoveMouseOut);
         _loc2_.addEventListener("WME_CLICK",onBlockMouseClick);
         var _loc5_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("remove_region"));
         _loc5_.addEventListener("WME_OVER",onRemoveMouseOver);
         _loc5_.addEventListener("WME_OUT",onRemoveMouseOut);
         _loc5_.addEventListener("WME_CLICK",onRemoveMouseClick);
         var _loc4_:IRegionWindow = IRegionWindow(_loc1_.findChildByName("action_link_region"));
         _loc4_.addEventListener("WME_OVER",onActionLinkMouseOver);
         _loc4_.addEventListener("WME_OUT",onActionLinkMouseOut);
         _loc4_.addEventListener("WME_CLICK",onActionLinkClick);
         return _loc1_;
      }
      
      private function onRemoveMouseOver(param1:_SafeCls_1884) : void
      {
         var _loc2_:IRegionWindow = IRegionWindow(param1.target);
         setRemoveState(true,_loc2_);
      }
      
      private function onRemoveMouseOut(param1:_SafeCls_1884) : void
      {
         var _loc2_:IRegionWindow = IRegionWindow(param1.target);
         setRemoveState(false,_loc2_);
      }
      
      private function onRemoveMouseClick(param1:_SafeCls_1884) : void
      {
         var _loc3_:_SafeCls_1728 = param1.target;
         var _loc2_:_SafeCls_1983 = _SafeStr_4556.getUser(_loc3_.id);
         if(_loc2_ == null || _loc2_.owner)
         {
            return;
         }
         if(_loc2_.member)
         {
            _SafeStr_4571.handleUserKick(_loc3_.id,_SafeStr_4556.groupId);
         }
         else
         {
            _SafeStr_4571.send(new _SafeCls_2681(_SafeStr_4556.groupId,_loc2_.userId));
         }
      }
      
      private function onBlockMouseClick(param1:_SafeCls_1884) : void
      {
         var _loc3_:_SafeCls_1728 = param1.target;
         var _loc2_:_SafeCls_1983 = _SafeStr_4556.getUser(_loc3_.id);
         if(_loc2_ == null || _loc2_.owner)
         {
            return;
         }
         if(_loc2_.member)
         {
            _SafeStr_4571.handleUserBlock(_loc3_.id,_SafeStr_4556.groupId);
         }
      }
      
      private function setActionLink(param1:_SafeCls_1828, param2:String, param3:Boolean) : void
      {
         var _loc4_:ITextWindow = ITextWindow(param1.findChildByName("action_link"));
         _loc4_.text = _SafeStr_4571.localization.getLocalization(param2,param2);
         _loc4_.underline = param3;
      }
      
      private function setRemoveState(param1:Boolean, param2:_SafeCls_1828) : void
      {
         param2.findChildByName("icon_close_off").visible = !param1;
         param2.findChildByName("icon_close_over").visible = param1;
         param2.findChildByName("icon_close_down").visible = false;
      }
      
      private function setActionLinkState(param1:Boolean, param2:_SafeCls_1828) : void
      {
         var _loc3_:ITextWindow = ITextWindow(param2.findChildByName("action_link"));
         _loc3_.textColor = param1 ? 4280984060 : 4285492837;
      }
      
      private function onActionLinkMouseOver(param1:_SafeCls_1884) : void
      {
         var _loc3_:IRegionWindow = IRegionWindow(param1.target);
         var _loc2_:_SafeCls_1983 = _SafeStr_4556.getUser(param1.target.id);
         if(_loc2_ == null || _loc2_.owner)
         {
            return;
         }
         setActionLinkState(true,_loc3_);
         setAdminState(_loc2_.member,!_loc2_.admin,_SafeCls_1828(_loc3_.parent));
      }
      
      private function onActionLinkMouseOut(param1:_SafeCls_1884) : void
      {
         var _loc3_:IRegionWindow = IRegionWindow(param1.target);
         setActionLinkState(false,_loc3_);
         var _loc2_:_SafeCls_1983 = _SafeStr_4556.getUser(param1.target.id);
         if(_loc2_ != null)
         {
            setAdminState(_loc2_.member,_loc2_.admin,_SafeCls_1828(_loc3_.parent));
         }
      }
      
      private function onActionLinkClick(param1:_SafeCls_1884) : void
      {
         var _loc2_:_SafeCls_1983 = _SafeStr_4556.getUser(param1.target.id);
         if(_loc2_ == null || _loc2_.owner)
         {
            return;
         }
         if(_loc2_.blocked)
         {
            _SafeStr_4571.send(new _SafeCls_2867(_SafeStr_4556.groupId,_loc2_.userId));
         }
         else if(_loc2_.admin)
         {
            _SafeStr_4571.send(new _SafeCls_3648(_SafeStr_4556.groupId,_loc2_.userId));
         }
         else if(_loc2_.member)
         {
            _SafeStr_4571.send(new _SafeCls_3129(_SafeStr_4556.groupId,_loc2_.userId));
         }
         else
         {
            _SafeStr_4571.send(new _SafeCls_3772(_SafeStr_4556.groupId,_loc2_.userId));
         }
      }
      
      private function setAdminState(param1:Boolean, param2:Boolean, param3:_SafeCls_1828) : void
      {
         param3.findChildByName("icon_admin_off").visible = param1 && param2;
         param3.findChildByName("icon_admin_over").visible = param1 && !param2;
      }
      
      private function onBg(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4571.send(new _SafeCls_2154(param2.id));
         }
      }
      
      private function onFilterMembers(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WE_CHANGE")
         {
            _SafeStr_5342.reset();
            _SafeStr_5342.start();
            setSearchingIcon(true);
         }
      }
      
      private function onTypeDropmenu(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WE_SELECTED")
         {
            doSearch(0);
         }
      }
      
      private function doSearch(param1:int) : void
      {
         var _loc2_:int = getTimer();
         if(_SafeStr_8573 > _loc2_ - 500)
         {
            return;
         }
         _SafeStr_6941 = param1;
         _SafeStr_8573 = _loc2_;
         _SafeStr_5342.stop();
         _SafeStr_5342.reset();
         setSearchingIcon(true);
         var _loc3_:_SafeCls_2096 = _SafeStr_4556;
         var _loc4_:String = _SafeStr_5423.getText();
         var _loc5_:int = getTypeDropMenu().selection;
         _SafeStr_4571.send(new _SafeCls_2908(_loc3_.groupId,param1,_loc4_,_loc5_));
      }
      
      private function onAcceptAll(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _SafeStr_4571.send(new _SafeCls_2425(_SafeStr_4556.groupId));
      }
      
      private function getTypeDropMenu() : _SafeCls_2308
      {
         return _SafeCls_2308(_window.findChildByName("type_drop_menu"));
      }
      
      private function onSearchTimer(param1:Event) : void
      {
         if(_window != null && Boolean(_window.visible))
         {
            doSearch(0);
         }
      }
      
      private function onNextPage(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         doSearch(limitPageIndex(_SafeStr_4556.pageIndex + 1));
      }
      
      private function onPreviousPage(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         doSearch(limitPageIndex(_SafeStr_4556.pageIndex - 1));
      }
      
      private function hasPreviousPage() : Boolean
      {
         return _SafeStr_4556.pageIndex != limitPageIndex(_SafeStr_4556.pageIndex - 1);
      }
      
      private function hasNextPage() : Boolean
      {
         return _SafeStr_4556.pageIndex != limitPageIndex(_SafeStr_4556.pageIndex + 1);
      }
      
      private function limitPageIndex(param1:int) : int
      {
         var _loc2_:int = Math.ceil(_SafeStr_4556.totalEntries / _SafeStr_4556.pageSize);
         return Math.max(0,Math.min(param1,_loc2_ - 1));
      }
      
      public function get data() : _SafeCls_2096
      {
         return _SafeStr_4556;
      }
      
      private function populateSearchTypes() : void
      {
         var _loc2_:Array = [];
         _loc2_.push("${group.members.search.all}");
         _loc2_.push("${group.members.search.admins}");
         if(_SafeStr_4556.allowedToManage)
         {
            _loc2_.push("${group.members.search.pending}");
            if(_SafeStr_4571.getBoolean("group.blocking.enabled"))
            {
               _loc2_.push("${group.members.search.blocked}");
            }
         }
         var _loc1_:_SafeCls_2308 = getTypeDropMenu();
         _loc1_.procedure = null;
         _loc1_.populate(_loc2_);
         _loc1_.selection = _SafeStr_4556.allowedToManage ? _SafeStr_4556.searchType : Math.min(_SafeStr_4556.searchType,1);
         _loc1_.procedure = onTypeDropmenu;
      }
      
      private function populateUserNameFilter() : void
      {
         var _loc1_:ITextFieldWindow = _SafeStr_5423.input;
         _loc1_.procedure = null;
         if(_SafeStr_5423.getText() != _SafeStr_4556.userNameFilter)
         {
            _SafeStr_5423.setText(_SafeStr_4556.userNameFilter);
         }
         _loc1_.procedure = onFilterMembers;
         _SafeStr_5342.stop();
         setSearchingIcon(false);
      }
      
      private function get pageTextStart() : ITextWindow
      {
         return _window.findChildByName("pagina_text_start") as ITextWindow;
      }
      
      private function get pageNumberInput() : ITextFieldWindow
      {
         return _window.findChildByName("pagina_number_input") as ITextFieldWindow;
      }
      
      private function get pageTextEnd() : ITextWindow
      {
         return _window.findChildByName("pagina_text_end") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1730 = "_-2C"
 * @identifier _SafeCls_1768 = "_-dS"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1930 = "_-012"
 * @identifier _SafeCls_1983 = "_-q1F"
 * @identifier _SafeCls_2076 = "_-72r"
 * @identifier _SafeCls_2096 = "_-D20"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2233 = "_-sz"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2425 = "_-I0"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2681 = "_-n18"
 * @identifier _SafeCls_2858 = "_-hS"
 * @identifier _SafeCls_2867 = "_-Hp"
 * @identifier _SafeCls_2908 = "_-3i"
 * @identifier _SafeCls_3129 = "_-31k"
 * @identifier _SafeCls_3648 = "_-k1i"
 * @identifier _SafeCls_3772 = "_-y1h"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_4846 = "_-x1z"
 * @identifier _SafeStr_5342 = "_-EC"
 * @identifier _SafeStr_5423 = "_-E0"
 * @identifier _SafeStr_6941 = "_-t3"
 * @identifier _SafeStr_8573 = "_-X1m"
 */
