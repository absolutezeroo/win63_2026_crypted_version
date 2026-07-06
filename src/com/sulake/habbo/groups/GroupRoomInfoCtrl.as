package com.sulake.habbo.groups
{
   import _SafePkg_1731._SafeCls_2185;
   import _SafePkg_2008._SafeCls_2172;
   import _SafePkg_2176._SafeCls_2175;
   import _SafePkg_1789._SafeCls_1949;
   import _SafePkg_1789._SafeCls_3683;
   import _SafePkg_1789._SafeCls_2905;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.toolbar.events.HabboToolbarEvent;
   import com.sulake.habbo.window.widgets._SafeCls_2654;
   
   public class GroupRoomInfoCtrl implements _SafeCls_47
   {
      
      private static const TOOLBAR_EXTENSION_ID:String = "room_group_info";
      
      private var _SafeStr_4571:HabboGroupsManager;
      
      private var _window:_SafeCls_1828;
      
      private var _expanded:Boolean = true;
      
      private var _group:_SafeCls_2185;
      
      private var _SafeStr_5663:int;
      
      public function GroupRoomInfoCtrl(param1:HabboGroupsManager)
      {
         super();
         _SafeStr_4571 = param1;
      }
      
      public function dispose() : void
      {
         if(toolbarAttachAllowed())
         {
            _SafeStr_4571.toolbar.extensionView.detachExtension("room_group_info");
         }
         _SafeStr_4571 = null;
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4571 == null;
      }
      
      public function onRoomInfo(param1:_SafeCls_2172) : void
      {
         if(!_SafeStr_4571.groupRoomInfoEnabled)
         {
            return;
         }
         if(param1.habboGroupId > 0)
         {
            _SafeStr_5663 = param1.habboGroupId;
            _SafeStr_4571.send(new _SafeCls_1949(param1.habboGroupId,false));
         }
         else
         {
            _SafeStr_5663 = 0;
            close();
         }
      }
      
      public function onGroupDeactivated(param1:int) : void
      {
         if(param1 == _group.groupId || param1 == _SafeStr_5663)
         {
            expectedGroupId = 0;
            close();
         }
      }
      
      public function onGroupDetails(param1:_SafeCls_2185) : void
      {
         if(!_SafeStr_4571.groupRoomInfoEnabled)
         {
            return;
         }
         if(param1.groupId == _SafeStr_5663)
         {
            _expanded = true;
            _group = param1;
            refresh();
         }
      }
      
      public function isDisplayingGroup(param1:int) : Boolean
      {
         return _window != null && _group != null && param1 == _group.groupId;
      }
      
      private function refresh() : void
      {
         if(!_group.isGuild)
         {
            return;
         }
         prepareWindow();
         _window.findChildByName("bg_expanded").visible = _expanded;
         _window.findChildByName("bg_contracted").visible = !_expanded;
         _window.findChildByName("group_name_txt").visible = _expanded;
         _window.findChildByName("join_button").visible = _expanded && _group.joiningAllowed;
         _window.findChildByName("join_button").enable();
         _window.findChildByName("request_membership_button").visible = _expanded && _group.requestMembershipAllowed;
         _window.findChildByName("manage_button").visible = _expanded && _group.isOwner;
         _window.findChildByName("group_logo").visible = _expanded;
         _window.findChildByName("group_name_txt").caption = _group.groupName;
         _window.findChildByName("info_region").visible = _expanded;
         var _loc1_:_SafeCls_2654 = _SafeCls_2270(_window.findChildByName("group_logo")).widget as _SafeCls_2654;
         _loc1_.badgeId = _group.badgeCode;
         _loc1_.groupId = _group.groupId;
         _window.x = 0;
         _window.y = 0;
         _window.height = _expanded ? _window.findChildByName("bg_expanded").height : int(_window.findChildByName("bg_contracted").height);
         if(toolbarAttachAllowed())
         {
            _SafeStr_4571.toolbar.extensionView.attachExtension("room_group_info",_window,-1,["next_quest_timer","quest_tracker","event_info_window"]);
         }
      }
      
      private function prepareWindow() : void
      {
         if(this._window != null)
         {
            return;
         }
         _window = _SafeCls_1828(_SafeStr_4571.getXmlWindow("group_room_info"));
         _window.findChildByName("join_button").procedure = onJoin;
         _window.findChildByName("request_membership_button").procedure = onJoin;
         _window.findChildByName("manage_button").procedure = onManage;
         _window.findChildByName("title_region").procedure = onTitleClick;
         _window.findChildByName("info_region").procedure = onInfoClick;
      }
      
      public function close() : void
      {
         if(_window != null)
         {
            if(toolbarAttachAllowed())
            {
               _SafeStr_4571.toolbar.extensionView.detachExtension("room_group_info");
            }
            _SafeStr_5663 = 0;
            _group = null;
         }
      }
      
      private function onTitleClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         _expanded = !_expanded;
         refresh();
         _SafeStr_4571.toolbar.events.dispatchEvent(new HabboToolbarEvent("HTE_GROUP_ROOM_INFO_CLICK"));
      }
      
      private function onInfoClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4571.trackGoogle("groupRoomInfo","groupInfo");
            _SafeStr_4571.send(new _SafeCls_1949(_group.groupId,true));
            _SafeStr_4571.toolbar.events.dispatchEvent(new HabboToolbarEvent("HTE_GROUP_ROOM_INFO_CLICK"));
         }
      }
      
      private function onManage(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4571.trackGoogle("groupRoomInfo","manageGroup");
            _SafeStr_4571.send(new _SafeCls_2905(_group.groupId));
            _SafeStr_4571.toolbar.events.dispatchEvent(new HabboToolbarEvent("HTE_GROUP_ROOM_INFO_CLICK"));
         }
      }
      
      private function onJoin(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            _SafeStr_4571.trackGoogle("groupRoomInfo","joinGroup");
            _window.findChildByName("join_button").disable();
            _SafeStr_4571.send(new _SafeCls_3683(_group.groupId));
            _SafeStr_4571.send(new _SafeCls_2175("HabboGroups","" + _group.groupId,"join"));
            _SafeStr_4571.toolbar.events.dispatchEvent(new HabboToolbarEvent("HTE_GROUP_ROOM_INFO_CLICK"));
         }
      }
      
      public function set expectedGroupId(param1:int) : void
      {
         _SafeStr_5663 = param1;
      }
      
      private function toolbarAttachAllowed() : Boolean
      {
         return _SafeStr_4571 != null && _SafeStr_4571.toolbar != null && _SafeStr_4571.toolbar.extensionView != null && _SafeStr_4571.toolbarAttachEnabled;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1949 = "_-1S"
 * @identifier _SafeCls_2172 = "_-32y"
 * @identifier _SafeCls_2175 = "_-F2i"
 * @identifier _SafeCls_2185 = "_-R1x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2905 = "_-zT"
 * @identifier _SafeCls_3683 = "_-R2q"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_4571 = "_-81s"
 * @identifier _SafeStr_5663 = "_-g1q"
 */
