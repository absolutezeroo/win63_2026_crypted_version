package com.sulake.habbo.roomevents.wired_menu.tabs.tab_settings
{
   import _SafePkg_2538._SafeCls_3408;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_3775;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_3462;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_3420;
   import com.sulake.habbo.communication.messages.parser.userdefinedroomevents.wiredmenu._SafeCls_4285;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuDefaultTab;
   import com.sulake.habbo.roomevents.wired_setup.UserDefinedRoomEventsCtrl;
   
   public class WiredMenuSettingsTab extends WiredMenuDefaultTab
   {
      
      private var MODIFY_PERMISSION_OPTIONS:Array;
      
      private var READ_PERMISSION_OPTIONS:Array;
      
      private var _SafeStr_5370:int = -1;
      
      private var _SafeStr_5475:int = -1;
      
      private var _SafeStr_5395:String = null;
      
      private var _ignoringCheckboxEvents:Boolean = false;
      
      private var _ignoringTimezoneEvents:Boolean = false;
      
      private var _ignoringUiStyleEvents:Boolean = false;
      
      public function WiredMenuSettingsTab(param1:WiredMenuController, param2:_SafeCls_1828)
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_1857 = null;
         MODIFY_PERMISSION_OPTIONS = [1,2,3];
         READ_PERMISSION_OPTIONS = [0,1,2,3];
         super(param1,param2);
         addMessageEvent(new _SafeCls_3408(onWiredSettings));
         updateLoadingState();
         requestData();
         for each(_loc4_ in MODIFY_PERMISSION_OPTIONS)
         {
            _loc3_ = getModifyCheckbox(_loc4_);
            _loc3_.addEventListener("WE_SELECTED",onPermissionsChanged);
            _loc3_.addEventListener("WE_UNSELECTED",onPermissionsChanged);
         }
         for each(_loc4_ in READ_PERMISSION_OPTIONS)
         {
            _loc3_ = getReadCheckbox(_loc4_);
            _loc3_.addEventListener("WE_SELECTED",onPermissionsChanged);
            _loc3_.addEventListener("WE_UNSELECTED",onPermissionsChanged);
         }
         toolbarCheckbox.addEventListener("WE_SELECTED",onPreferencesChanged);
         toolbarCheckbox.addEventListener("WE_UNSELECTED",onPreferencesChanged);
         wiredInspectButton.addEventListener("WE_SELECTED",onPreferencesChanged);
         wiredInspectButton.addEventListener("WE_UNSELECTED",onPreferencesChanged);
         playtestCheckbox.addEventListener("WE_SELECTED",onPreferencesChanged);
         playtestCheckbox.addEventListener("WE_UNSELECTED",onPreferencesChanged);
         allNotificationsCheckbox.addEventListener("WE_SELECTED",onPreferencesChanged);
         allNotificationsCheckbox.addEventListener("WE_UNSELECTED",onPreferencesChanged);
         uiStyleDropdown.addEventListener("WE_SELECTED",onPreferencesChanged);
         saveReloadButton.addEventListener("WME_CLICK",onClickReload);
         rollbackButton.addEventListener("WME_CLICK",onClickRollback);
         timezoneDropdown.addEventListener("WE_SELECTED",onSelectTimezone);
         wiredStyleBorder.visible = param1.getBoolean("wired.ui_picker_enabled");
      }
      
      private function onClickRollback(param1:WindowMouseEvent) : void
      {
         controller.windowManager.confirm("${wiredmenu.settings.room_state.roll_back}","${wiredmenu.settings.room_state.roll_back.warning}",0,onRollbackConfirmed).titleBarColor = 13909337;
      }
      
      private function onRollbackConfirmed(param1:_SafeCls_1785, param2:_SafeCls_1884) : void
      {
         if(param2.type == "WE_OK")
         {
            controller.send(new _SafeCls_3462(true));
         }
         param1.dispose();
      }
      
      private function onClickReload(param1:WindowMouseEvent) : void
      {
         controller.send(new _SafeCls_3462(false));
      }
      
      private function onWiredSettings(param1:_SafeCls_3408) : void
      {
         var _loc2_:_SafeCls_4285 = param1.getParser();
         _SafeStr_5370 = _loc2_.modifyPermissionMask;
         _SafeStr_5475 = _loc2_.readPermissionMask;
         _SafeStr_5395 = _loc2_.timezone;
         updateLoadingState();
      }
      
      override protected function isDataReady() : Boolean
      {
         return _SafeStr_5370 != -1 && _SafeStr_5475 != -1 && _SafeStr_5395 != null;
      }
      
      private function requestData() : void
      {
         controller.send(new _SafeCls_3420());
      }
      
      override public function permissionsUpdated() : void
      {
         updateButtonsUI();
      }
      
      override protected function initializeInterface() : void
      {
         updatePermissionsUI();
         updatePreferencesUI();
         updateTimezoneUI();
         updateButtonsUI();
         updateUiStyleUI();
      }
      
      private function onPermissionsChanged(param1:_SafeCls_1884) : void
      {
         if(_ignoringCheckboxEvents)
         {
            return;
         }
         var _loc3_:_SafeCls_1857 = param1.target as _SafeCls_1857;
         var _loc2_:int = int(_loc3_.id);
         var _loc5_:Boolean = _loc3_.name.indexOf("modify_") == 0;
         var _loc4_:Boolean = param1.type == "WE_SELECTED";
         if(_loc5_)
         {
            if(_loc4_)
            {
               _SafeStr_5370 |= 1 << _loc2_;
            }
            else
            {
               _SafeStr_5370 &= ~(1 << _loc2_);
            }
         }
         else if(_loc4_)
         {
            _SafeStr_5475 |= 1 << _loc2_;
         }
         else
         {
            _SafeStr_5475 &= ~(1 << _loc2_);
         }
         updatePermissionsUI();
         updateTimezoneUI();
         controller.send(new _SafeCls_3775(_SafeStr_5370,_SafeStr_5475,_SafeStr_5395));
      }
      
      private function onSelectTimezone(param1:_SafeCls_1884) : void
      {
         if(_ignoringTimezoneEvents)
         {
            return;
         }
         var _loc2_:int = timezoneDropdown.selection;
         if(_loc2_ < 0 || _loc2_ >= timezoneDropdown.numMenuItems)
         {
            _SafeStr_5395 = "";
         }
         else
         {
            _SafeStr_5395 = timezoneDropdown.enumerateSelection()[_loc2_];
         }
         controller.send(new _SafeCls_3775(_SafeStr_5370,_SafeStr_5475,_SafeStr_5395));
      }
      
      private function updateButtonsUI() : void
      {
         var _loc1_:Boolean = controller.isRoomOwnerOrStaff();
         var _loc2_:Boolean = controller.hasWritePermission;
         Util.disableSection(saveReloadButton,!_loc2_);
         Util.disableSection(rollbackButton,!_loc1_);
      }
      
      private function updateTimezoneUI() : void
      {
         var _loc5_:int = 0;
         var _loc4_:String = null;
         _ignoringTimezoneEvents = true;
         var _loc2_:_SafeCls_2308 = timezoneDropdown;
         var _loc3_:String = controller.getProperty("wired.timezones");
         var _loc1_:Array = _loc3_ == null || _loc3_ == "" ? ["UTC"] : _loc3_.split(",");
         var _loc6_:Vector.<String> = new Vector.<String>();
         if(_SafeStr_5395 != "")
         {
            _loc6_.push(_SafeStr_5395);
         }
         _loc5_ = 0;
         while(_loc5_ < _loc1_.length)
         {
            _loc4_ = _loc1_[_loc5_];
            if(_loc4_ != _SafeStr_5395)
            {
               _loc6_.push(_loc4_);
            }
            _loc5_++;
         }
         _loc2_.populateWithVector(_loc6_);
         if(_loc6_.length > 0)
         {
            _loc2_.selection = 0;
         }
         Util.disableSection(_loc2_,_loc6_.length < 2 || !timezoneContainer.isEnabled());
         _ignoringTimezoneEvents = false;
      }
      
      private function updateUiStyleUI() : void
      {
         _ignoringUiStyleEvents = true;
         var _loc1_:_SafeCls_2308 = uiStyleDropdown;
         var _loc3_:String = localization.getLocalizationWithParams("wiredmenu.settings.preferences.wired_style.default","","name",Util.snakeToTitle("illumina"));
         var _loc2_:Array = [_loc3_];
         for each(var _loc5_ in UserDefinedRoomEventsCtrl.STYLE_OPTIONS)
         {
            _loc2_.push(Util.snakeToTitle(_loc5_));
         }
         _loc1_.populate(_loc2_);
         pickedWiredStyleName = controller.uiStyle;
         _ignoringUiStyleEvents = false;
      }
      
      private function updatePermissionsUI() : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_1857 = null;
         var _loc1_:_SafeCls_1857 = null;
         _ignoringCheckboxEvents = true;
         selectedModifyMask = _SafeStr_5370;
         selectedReadMask = _SafeStr_5475;
         var _loc2_:Boolean = controller.isRoomOwnerOrStaff();
         Util.disableSection(modifySettingsContainer,!_loc2_);
         Util.disableSection(readSettingsContainer,!_loc2_);
         Util.disableSection(timezoneContainer,!_loc2_);
         if(getModifyCheckbox(2).isSelected)
         {
            getModifyCheckbox(3).select();
            Util.disableSection(getModifyCheckbox(3));
         }
         if(getReadCheckbox(2).isSelected)
         {
            getReadCheckbox(3).select();
            Util.disableSection(getReadCheckbox(3));
         }
         if(getReadCheckbox(0).isSelected)
         {
            for each(_loc4_ in READ_PERMISSION_OPTIONS)
            {
               if(_loc4_ != 0)
               {
                  _loc3_ = getReadCheckbox(_loc4_);
                  _loc3_.select();
                  Util.disableSection(_loc3_);
               }
            }
         }
         for each(_loc4_ in MODIFY_PERMISSION_OPTIONS)
         {
            _loc3_ = getModifyCheckbox(_loc4_);
            if(_loc3_.isSelected)
            {
               _loc1_ = getReadCheckbox(_loc4_);
               _loc1_.select();
               Util.disableSection(_loc1_);
            }
         }
         _ignoringCheckboxEvents = false;
      }
      
      public function updatePreferencesUI() : void
      {
         _ignoringCheckboxEvents = true;
         Util.select(toolbarCheckbox,controller.wiredMenuButton);
         Util.select(wiredInspectButton,controller.wiredInspectButton);
         Util.select(playtestCheckbox,controller.playTestMode);
         Util.select(allNotificationsCheckbox,controller.showAllNotifications);
         _ignoringCheckboxEvents = false;
      }
      
      private function onPreferencesChanged(param1:_SafeCls_1884) : void
      {
         if(_ignoringCheckboxEvents || _ignoringUiStyleEvents)
         {
            return;
         }
         controller.wiredMenuButton = toolbarCheckbox.isSelected;
         controller.wiredInspectButton = wiredInspectButton.isSelected;
         controller.setPlayTestMode(playtestCheckbox.isSelected,true);
         controller.showAllNotifications = allNotificationsCheckbox.isSelected;
         controller.uiStyle = pickedWiredStyleName;
         controller.sendPreferences();
      }
      
      private function set pickedWiredStyleName(param1:String) : void
      {
         _ignoringUiStyleEvents = true;
         if(param1 == "")
         {
            uiStyleDropdown.selection = 0;
            return;
         }
         var _loc2_:int = UserDefinedRoomEventsCtrl.STYLE_OPTIONS.indexOf(param1) + 1;
         uiStyleDropdown.selection = _loc2_;
         _ignoringUiStyleEvents = false;
      }
      
      private function get pickedWiredStyleName() : String
      {
         if(uiStyleDropdown.selection <= 0)
         {
            return "";
         }
         return UserDefinedRoomEventsCtrl.STYLE_OPTIONS[uiStyleDropdown.selection - 1];
      }
      
      private function get modifySettingsContainer() : _SafeCls_1828
      {
         return container.findChildByName("modify_settings_container") as _SafeCls_1828;
      }
      
      private function get readSettingsContainer() : _SafeCls_1828
      {
         return container.findChildByName("read_settings_container") as _SafeCls_1828;
      }
      
      private function get timezoneContainer() : _SafeCls_1828
      {
         return container.findChildByName("timezone_container") as _SafeCls_1828;
      }
      
      private function get toolbarCheckbox() : _SafeCls_1857
      {
         return container.findChildByName("preference_toolbar_checkbox") as _SafeCls_1857;
      }
      
      private function get wiredInspectButton() : _SafeCls_1857
      {
         return container.findChildByName("preference_inspect_button_checkbox") as _SafeCls_1857;
      }
      
      private function get playtestCheckbox() : _SafeCls_1857
      {
         return container.findChildByName("preference_playtest_checkbox") as _SafeCls_1857;
      }
      
      private function get allNotificationsCheckbox() : _SafeCls_1857
      {
         return container.findChildByName("preference_all_notifications_checkbox") as _SafeCls_1857;
      }
      
      private function getModifyCheckbox(param1:int) : _SafeCls_1857
      {
         return container.findChildByName("modify_" + param1 + "_checkbox") as _SafeCls_1857;
      }
      
      private function getReadCheckbox(param1:int) : _SafeCls_1857
      {
         return container.findChildByName("read_" + param1 + "_checkbox") as _SafeCls_1857;
      }
      
      private function get timezoneDropdown() : _SafeCls_2308
      {
         return container.findChildByName("timezone_picker") as _SafeCls_2308;
      }
      
      private function get uiStyleDropdown() : _SafeCls_2308
      {
         return container.findChildByName("wired_style_picker") as _SafeCls_2308;
      }
      
      private function get wiredStyleBorder() : _SafeCls_2254
      {
         return container.findChildByName("wired_style_border") as _SafeCls_2254;
      }
      
      private function get saveReloadButton() : _SafeCls_2013
      {
         return container.findChildByName("reload_room_btn") as _SafeCls_2013;
      }
      
      private function get rollbackButton() : _SafeCls_2013
      {
         return container.findChildByName("roll_back_btn") as _SafeCls_2013;
      }
      
      private function get selectedModifyMask() : int
      {
         var _loc1_:_SafeCls_1857 = null;
         var _loc3_:int = 0;
         for each(var _loc2_ in MODIFY_PERMISSION_OPTIONS)
         {
            _loc1_ = getModifyCheckbox(_loc2_);
            if(_loc1_.isSelected)
            {
               _loc3_ |= 1 << _loc2_;
            }
         }
         return _loc3_;
      }
      
      private function get selectedReadMask() : int
      {
         var _loc1_:_SafeCls_1857 = null;
         var _loc3_:int = 0;
         for each(var _loc2_ in READ_PERMISSION_OPTIONS)
         {
            _loc1_ = getReadCheckbox(_loc2_);
            if(_loc1_.isSelected)
            {
               _loc3_ |= 1 << _loc2_;
            }
         }
         return _loc3_;
      }
      
      private function set selectedModifyMask(param1:int) : void
      {
         var _loc2_:_SafeCls_1857 = null;
         for each(var _loc3_ in MODIFY_PERMISSION_OPTIONS)
         {
            _loc2_ = getModifyCheckbox(_loc3_);
            Util.select(_loc2_,(param1 & 1 << _loc3_) != 0);
         }
      }
      
      private function set selectedReadMask(param1:int) : void
      {
         var _loc2_:_SafeCls_1857 = null;
         for each(var _loc3_ in READ_PERMISSION_OPTIONS)
         {
            _loc2_ = getReadCheckbox(_loc3_);
            Util.select(_loc2_,(param1 & 1 << _loc3_) != 0);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_3408 = "_-Kx"
 * @identifier _SafeCls_3420 = "_-z2"
 * @identifier _SafeCls_3462 = "_-v1B"
 * @identifier _SafeCls_3775 = "_-X1G"
 * @identifier _SafeCls_4285 = "_-51v"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafeStr_5370 = "_-6e"
 * @identifier _SafeStr_5395 = "_-hh"
 * @identifier _SafeStr_5475 = "_-y1o"
 */
