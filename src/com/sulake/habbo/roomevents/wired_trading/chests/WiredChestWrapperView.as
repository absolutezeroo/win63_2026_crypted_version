package com.sulake.habbo.roomevents.wired_trading.chests
{
   import _SafePkg_2407._SafeCls_3170;
   import _SafePkg_2417._SafeCls_3366;
   import _SafePkg_2417._SafeCls_3757;
   import _SafePkg_2417._SafeCls_3968;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconButtonWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3721;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_trading.UbuntuPresetManager;
   import com.sulake.habbo.roomevents.wired_trading.chests.settings.ChestNotificationSettingsUI;
   import com.sulake.habbo.roomevents.wired_trading.chests.settings.ChestSettingsUI;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers._SafeCls_3430;
   import com.sulake.habbo.roomevents.wired_trading.chests.upgrade_confirmation.WiredChestUpgradeConfirmationView;
   import com.sulake.habbo.roomevents.wired_trading.transactions.overview.TransactionConfig;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.object.IRoomObject;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class WiredChestWrapperView implements _SafeCls_47
   {
      
      public static const _SafeStr_11659:String = "locked";
      
      public static const AUTO_LOCK_KEY:String = "auto_lock";
      
      public static const CAPACITY_KEY:String = "capacity";
      
      public static const CONTENTS_COUNT_KEY:String = "contents_count";
      
      public static const CAPACITY_LEVEL_KEY:String = "capacity_level";
      
      public static const CHEST_NAME_KEY:String = "chest_name";
      
      public static const CHEST_DESC_KEY:String = "chest_desc";
      
      public static const _SafeStr_11672:String = "everyone_can_open";
      
      public static const _SafeStr_11110:String = "everyone_can_donate";
      
      public static const STATE_CONTROL_MODE:String = "state_control_mode";
      
      public static const IS_WIRED_ENABLED:String = "is_wired_enabled";
      
      public static const NOTIFY_MODE:String = "notify_mode";
      
      public static const PREVIEW_MODE_KEY:String = "preview_mode";
      
      public static const PREVIEW_AMOUNT_KEY:String = "preview_amount";
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4593:WiredChestController;
      
      private var _windowManager:_SafeCls_63;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5180:_SafeCls_3721;
      
      private var _SafeStr_5932:WiredChestUpgradeConfirmationView = null;
      
      private var _SafeStr_4933:int;
      
      private var _SafeStr_4984:IRoomObject;
      
      private var _SafeStr_5323:Boolean;
      
      private var _SafeStr_7421:Boolean;
      
      private var _SafeStr_4709:_SafeCls_3430;
      
      private var _maxCapacityCache:int = -1;
      
      private var _ignoreCheckboxSelectedEvents:Boolean;
      
      private var _ignoreCapacityChangeEvents:Boolean;
      
      private var _ignoreCheckboxSelectEvents:Boolean;
      
      private var _ignoreResizeEvents:Boolean;
      
      private var _lastResizableWidth:int = -1;
      
      private var _SafeStr_8717:int = -1;
      
      private var _SafeStr_8412:int;
      
      private var _SafeStr_6895:int;
      
      private var _chestSettings:ChestSettingsUI;
      
      private var _chestNotificationSettings:ChestNotificationSettingsUI;
      
      private var _SafeStr_4640:PresetManager;
      
      public function WiredChestWrapperView(param1:WiredChestController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _window = _windowManager.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("chest_generic_xml").content),1) as _SafeCls_2110;
         _window.enableLookupCache();
         _SafeStr_8412 = _window.width - chestContents.width;
         _SafeStr_6895 = _window.height - chestContents.height - footer.height - header.height;
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         lockInfoButton.addEventListener("WME_CLICK",onInfoButtonClick);
         withdrawAllButton.addEventListener("WME_CLICK",onWithdrawAllClick);
         startDepositButton.addEventListener("WME_CLICK",onDepositClick);
         viewLogsButton.addEventListener("WME_CLICK",onViewLogsClick);
         lockChestCheckbox.addEventListener("WE_SELECT",onAttemptLockChest);
         lockChestCheckbox.addEventListener("WE_UNSELECT",onAttemptUnlockChest);
         var _loc4_:Array = [lockChestCheckbox,autoLockChestCheckbox];
         for each(var _loc3_ in _loc4_)
         {
            _loc3_.addEventListener("WE_SELECTED",onOptionsChanged);
            _loc3_.addEventListener("WE_UNSELECTED",onOptionsChanged);
         }
         capacityInput.addEventListener("WME_CLICK_AWAY",onOptionsChanged);
         capacityInput.addEventListener("WKE_KEY_DOWN",onCapacityKeyDown);
         capacityInput.addEventListener("WE_CHANGE",onCapacityChange);
         maxCapacityUpgradeButton.addEventListener("WME_CLICK",onUpgradeCapacityClick);
         settingsButton.addEventListener("WME_CLICK",onClickSettings);
         notificationSettingsButton.addEventListener("WME_CLICK",onClickNotificationSettings);
         _SafeStr_5180 = _window.findChildByName("lock_info_bubble") as _SafeCls_3721;
         _window.desktop.addChild(_SafeStr_5180);
         _SafeStr_5180.visible = false;
         _SafeStr_5180.addEventListener("WE_DEACTIVATED",onLockInfoBubbleDeactivates);
         _window.addEventListener("WE_RESIZED",onResizeWindow);
         show(null,null,0,false,false);
         hide();
      }
      
      public static function relocateBubbleFocus(param1:_SafeCls_3721, param2:_SafeCls_1828) : void
      {
         var _loc3_:Rectangle = new Rectangle();
         param2.getGlobalRectangle(_loc3_);
         param1.position = new Point(_loc3_.x + _loc3_.width + 3,_loc3_.y + 1 + _loc3_.height / 2 - param1.height / 2);
         param1.activate();
      }
      
      private function onResizeWindow(param1:_SafeCls_1884) : void
      {
         if(_ignoreResizeEvents)
         {
            return;
         }
         chestContents.height = _window.height - _SafeStr_6895 - footer.height - header.height;
      }
      
      private function onClickSettings(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_481 = getStuffDataMap();
         if(_loc2_ == null || _SafeStr_4933 == 0 || _SafeStr_4709 == null)
         {
            return;
         }
         chestSettingsUI.onEdit(_SafeStr_4933,_SafeStr_4709.type,_SafeStr_4984.getModel().getNumber("furniture_type_id"),isStarterChest,_loc2_);
      }
      
      private function onClickNotificationSettings(param1:WindowMouseEvent) : void
      {
         var _loc2_:_SafeCls_481 = getStuffDataMap();
         if(_loc2_ == null || _SafeStr_4933 == 0 || _SafeStr_4709 == null)
         {
            return;
         }
         chestNotificationSettingsUI.onEdit(_SafeStr_4933,_SafeStr_4709.type,_loc2_);
      }
      
      private function get isStarterChest() : Boolean
      {
         var _loc2_:int = _SafeStr_4984.getModel().getNumber("furniture_type_id");
         var _loc1_:_SafeCls_2302 = _SafeStr_4593.sessionDataManager.getFloorItemData(_loc2_);
         if(_loc1_ == null)
         {
            return false;
         }
         var _loc3_:String = _SafeStr_4593.getProperty("wired.chests_starter_infix");
         return _loc3_ != "" && _loc1_.className.indexOf(_loc3_) != -1;
      }
      
      private function onUpgradeCapacityClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4933 == 0 || _SafeStr_4984 == null)
         {
            return;
         }
         if(_SafeStr_5932 == null)
         {
            _SafeStr_5932 = new WiredChestUpgradeConfirmationView(_SafeStr_4593);
         }
         _SafeStr_5932.initialize(_SafeStr_4933,_SafeStr_4709.type,_SafeStr_4984.getModel().getNumber("furniture_type_id"),currentCapacityLevel);
         _SafeStr_5932.show();
      }
      
      public function get viewingChestFurni() : IRoomObject
      {
         return _SafeStr_4984;
      }
      
      private function onViewLogsClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.send(new _SafeCls_3170(_SafeStr_4933,TransactionConfig.PAGE_SIZE,1));
      }
      
      private function onDepositClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.send(new _SafeCls_3757(_SafeStr_4933));
      }
      
      private function onWithdrawAllClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_4593.roomEvents.windowManager.confirm("${wiredchests.withdraw_all.confirm.title}","${wiredchests.withdraw_all.confirm.desc}",0,onWithdrawAllConfirmed);
      }
      
      private function onWithdrawAllConfirmed(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _SafeStr_4593.send(new _SafeCls_3968(_SafeStr_4933));
         }
      }
      
      private function onLockInfoBubbleDeactivates(param1:_SafeCls_1884) : void
      {
         _SafeStr_5180.visible = false;
      }
      
      private function onInfoButtonClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_5180.visible = true;
         relocateBubbleAndFocus();
      }
      
      private function relocateBubbleAndFocus() : void
      {
         relocateBubbleFocus(_SafeStr_5180,lockInfoButton);
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hide();
      }
      
      public function isShowing() : Boolean
      {
         return _window != null && _window.parent != null;
      }
      
      public function get viewingChestId() : int
      {
         return _SafeStr_4933;
      }
      
      public function show(param1:_SafeCls_3430, param2:IRoomObject, param3:int, param4:Boolean, param5:Boolean) : void
      {
         var _loc6_:_SafeCls_1829 = null;
         _SafeStr_4984 = param2;
         _SafeStr_4933 = param3;
         _SafeStr_5323 = param4;
         _SafeStr_7421 = param5;
         if(_SafeStr_4709 != null && _SafeStr_4709 != param1)
         {
            _SafeStr_4709.clear();
            if(_SafeStr_4709.allowResizing)
            {
               _lastResizableWidth = chestContents.width;
               _SafeStr_8717 = chestContents.height;
            }
            if(_chestSettings != null && _chestSettings.isShowing())
            {
               _chestSettings.hide();
            }
            if(_chestNotificationSettings != null && _chestNotificationSettings.isShowing())
            {
               _chestNotificationSettings.hide();
            }
         }
         _SafeStr_4709 = param1;
         if(_window.parent == null)
         {
            _loc6_ = _windowManager.getDesktop(1);
            if(_loc6_ != null)
            {
               _loc6_.addChild(_window);
            }
         }
         if(param1 != null)
         {
            resetChestCaches();
            setSubController(param1);
            updateLayout();
            updateUIOptions();
            updateUI();
            _SafeStr_5180.visible = false;
            _window.activate();
         }
         else
         {
            setSubController(null);
         }
      }
      
      private function resetChestCaches() : void
      {
         _maxCapacityCache = -1;
      }
      
      public function viewingChestUpdated() : void
      {
         resetChestCaches();
         if(isShowing() && !canRead && !isVisibleForEveryone)
         {
            hide();
         }
         else
         {
            updateLayout();
            updateUIOptions();
            updateUI();
         }
      }
      
      private function get currentCapacityLevel() : int
      {
         var _loc1_:_SafeCls_481 = getStuffDataMap();
         if(_loc1_ == null)
         {
            return 0;
         }
         return int(_loc1_.getValue("capacity_level"));
      }
      
      private function get maxCapacity() : int
      {
         if(_maxCapacityCache != -1)
         {
            return _maxCapacityCache;
         }
         var _loc2_:String = _SafeStr_4709 != null && _SafeStr_4709.type == _SafeCls_4300.TYPE_COIN ? "coins" : "furni";
         if(isStarterChest)
         {
            _maxCapacityCache = _SafeStr_4593.getInteger("wired." + _loc2_ + "_chest.starter_capacity",0);
            return _maxCapacityCache;
         }
         var _loc1_:int = _SafeStr_4593.getInteger("wired." + _loc2_ + "_chest.initial_capacity",0);
         var _loc3_:int = _SafeStr_4593.getInteger("wired." + _loc2_ + "_chest.upgrade_capacity",0);
         _maxCapacityCache = _loc1_ + _loc3_ * currentCapacityLevel;
         return _maxCapacityCache;
      }
      
      private function getStuffDataMap() : _SafeCls_481
      {
         if(_SafeStr_4984 == null || _SafeStr_4984.getModel() == null)
         {
            return null;
         }
         return _SafeStr_4984.getModel().getStringToStringMap("furniture_data");
      }
      
      public function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
            _SafeStr_5180.visible = false;
         }
         setSubController(null);
         _SafeStr_4593.setClosedStatus();
         _SafeStr_4933 = 0;
         _SafeStr_4984 = null;
         if(_SafeStr_4709 != null)
         {
            _SafeStr_4709.clear();
            _SafeStr_4709 = null;
         }
         resetChestCaches();
         if(_chestSettings != null && _chestSettings.isShowing())
         {
            _chestSettings.hide();
         }
         if(_chestNotificationSettings != null && _chestNotificationSettings.isShowing())
         {
            _chestNotificationSettings.hide();
         }
      }
      
      public function get isVisibleForEveryone() : Boolean
      {
         var _loc1_:_SafeCls_481 = getStuffDataMap();
         return _loc1_ != null && _loc1_.getValue("everyone_can_open") == "1";
      }
      
      public function updateLayout() : void
      {
         if(_SafeStr_4709 == null || _SafeStr_4984 == null)
         {
            return;
         }
         var _loc1_:_SafeCls_481 = getStuffDataMap();
         if(_loc1_ == null)
         {
            return;
         }
         var _loc2_:Boolean = _loc1_.getValue("is_wired_enabled") == "1";
         _ignoreResizeEvents = true;
         if(!canRead)
         {
            settingsButton.visible = false;
            notificationSettingsButton.visible = false;
            lockingOptions.visible = false;
            capacityOptions.visible = false;
            upgradeCapacityContainer.visible = false;
            itemCountText.visible = false;
            itemCountTextBottom.visible = true;
            lockInfoButton.visible = false;
            viewLogsButton.visible = false;
            withdrawAllButton.visible = false;
            startDepositButton.caption = "${wiredchests.donate}";
         }
         else if(!_loc2_)
         {
            settingsButton.visible = true;
            notificationSettingsButton.visible = true;
            lockingOptions.visible = false;
            capacityOptions.visible = true;
            capacityOverrideContainer.visible = false;
            upgradeCapacityContainer.visible = true;
            itemCountText.visible = true;
            itemCountTextBottom.visible = false;
            lockInfoButton.visible = false;
            viewLogsButton.visible = true;
            withdrawAllButton.visible = true;
            startDepositButton.caption = "${wiredchests.start_deposit}";
         }
         else
         {
            settingsButton.visible = true;
            notificationSettingsButton.visible = true;
            lockingOptions.visible = true;
            capacityOptions.visible = true;
            capacityOverrideContainer.visible = true;
            upgradeCapacityContainer.visible = true;
            itemCountText.visible = false;
            itemCountTextBottom.visible = false;
            lockInfoButton.visible = true;
            viewLogsButton.visible = true;
            withdrawAllButton.visible = true;
            startDepositButton.caption = "${wiredchests.start_deposit}";
         }
         _window.height = mainList.height + _SafeStr_6895;
         _ignoreResizeEvents = false;
      }
      
      public function updateUIOptions() : void
      {
         _ignoreCheckboxSelectedEvents = true;
         _ignoreCapacityChangeEvents = true;
         var _loc1_:_SafeCls_481 = getStuffDataMap();
         if(_loc1_ == null)
         {
            _ignoreCheckboxSelectedEvents = false;
            _ignoreCapacityChangeEvents = false;
            return;
         }
         Util.select(lockChestCheckbox,_loc1_.getValue("locked") != "0");
         Util.select(autoLockChestCheckbox,_loc1_.getValue("auto_lock") != "0");
         capacityInput.text = _loc1_.getValue("capacity");
         _ignoreCheckboxSelectedEvents = false;
         _ignoreCapacityChangeEvents = false;
         maxCapacityText.text = _SafeStr_4593.localization.getLocalizationWithParams("wiredchests.max_capacity","","max_capacity",String(maxCapacity));
      }
      
      public function updateUI() : void
      {
         if(_SafeStr_4709 == null || _SafeStr_4984 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_481 = getStuffDataMap();
         if(_loc2_ == null)
         {
            return;
         }
         _ignoreResizeEvents = true;
         var _loc3_:Boolean = _loc2_.getValue("everyone_can_donate") == "1";
         var _loc1_:String = _loc2_.getValue("chest_name");
         var _loc4_:String = _loc2_.getValue("chest_desc");
         if(_loc4_ == null || _loc4_ == "")
         {
            _loc4_ = "${wiredchests.description_placeholder}";
         }
         var _loc5_:int = _loc2_.getValue("capacity");
         itemCountText.caption = _SafeStr_4593.localization.getLocalizationWithParams("wiredchests.space_used2","","count",_SafeStr_4709.itemCount,"total",_loc5_);
         itemCountTextBottom.caption = _SafeStr_4593.localization.getLocalizationWithParams("wiredchests.space_used","","count",_SafeStr_4709.itemCount,"total",_loc5_);
         if(_loc1_ != null && _loc1_.length > 0)
         {
            _window.caption = _loc1_;
         }
         else
         {
            _window.caption = _SafeStr_4709.title;
         }
         description.text = _loc4_;
         Util.disableSection(lockChestCheckbox,!_SafeStr_5323 && (!_SafeStr_7421 || Boolean(lockChestCheckbox.isSelected)));
         Util.disableSection(autoLockChestCheckbox,!_SafeStr_5323);
         Util.disableSection(capacityInputBorder,!_SafeStr_5323);
         Util.disableSection(withdrawAllButton,!canWithdraw);
         Util.disableSection(startDepositButton,!_loc3_ && (!canEdit || lockChestCheckbox.isSelected && !_SafeStr_5323));
         Util.disableSection(viewLogsButton,!canRead);
         Util.disableSection(settingsButton,!_SafeStr_5323);
         Util.disableSection(notificationSettingsButton,!_SafeStr_5323);
         if(isStarterChest)
         {
            Util.disableSection(maxCapacityUpgradeButton,true);
            upgradeCapacityRegion.toolTipCaption = "${wiredchests.upgrade.result.error.10}";
         }
         else if(!_SafeStr_5323)
         {
            Util.disableSection(maxCapacityUpgradeButton,true);
            upgradeCapacityRegion.toolTipCaption = "${wiredchests.upgrade.error.reason.not_owner}";
         }
         else
         {
            Util.disableSection(maxCapacityUpgradeButton,false);
            upgradeCapacityRegion.toolTipCaption = "";
         }
         _SafeStr_4709.updateUI();
         _window.height = mainList.height + _SafeStr_6895;
         _ignoreResizeEvents = false;
      }
      
      private function onOptionsChanged(param1:_SafeCls_1884) : void
      {
         if(_ignoreCheckboxSelectedEvents)
         {
            return;
         }
         _SafeStr_4593.send(new _SafeCls_3366(_SafeStr_4933,lockChestCheckbox.isSelected,autoLockChestCheckbox.isSelected,int(capacityInput.text)));
      }
      
      private function onCapacityChange(param1:_SafeCls_1884) : void
      {
         if(_ignoreCapacityChangeEvents)
         {
            return;
         }
         if(int(capacityInput.text) > maxCapacity)
         {
            _ignoreCapacityChangeEvents = true;
            capacityInput.text = String(maxCapacity);
            _ignoreCapacityChangeEvents = false;
         }
      }
      
      private function onCapacityKeyDown(param1:WindowKeyboardEvent) : void
      {
         if(param1.keyCode == 13)
         {
            onOptionsChanged(null);
         }
      }
      
      private function onAttemptLockChest(param1:_SafeCls_1884) : void
      {
         if(_ignoreCheckboxSelectedEvents || _ignoreCheckboxSelectEvents)
         {
            return;
         }
         if(!_SafeStr_5323)
         {
            param1.preventWindowOperation();
            _SafeStr_4593.roomEvents.windowManager.confirm("${wiredchests.lock.confirm.title}","${wiredchests.lock.confirm.desc}",0,onConfirmLockChest);
         }
      }
      
      private function onAttemptUnlockChest(param1:_SafeCls_1884) : void
      {
         if(_ignoreCheckboxSelectedEvents || _ignoreCheckboxSelectEvents)
         {
            return;
         }
         param1.preventWindowOperation();
         _SafeStr_4593.roomEvents.windowManager.confirm("${wiredchests.unlock.confirm.title}","${wiredchests.unlock.confirm.desc}",0,onConfirmUnlockChest);
      }
      
      private function onConfirmLockChest(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _ignoreCheckboxSelectEvents = true;
            lockChestCheckbox.select();
            _ignoreCheckboxSelectEvents = false;
         }
      }
      
      private function onConfirmUnlockChest(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _ignoreCheckboxSelectEvents = true;
            lockChestCheckbox.unselect();
            _ignoreCheckboxSelectEvents = false;
         }
      }
      
      public function get canWithdraw() : Boolean
      {
         return _SafeStr_4709 != null && !_SafeStr_4709.isEmpty && canEdit && (!lockChestCheckbox.isSelected || _SafeStr_5323);
      }
      
      public function get canEdit() : Boolean
      {
         return _SafeStr_5323 || _SafeStr_4593.roomEvents.wiredMenu.hasWritePermission;
      }
      
      public function get canRead() : Boolean
      {
         return _SafeStr_5323 || _SafeStr_4593.roomEvents.wiredMenu.hasReadPermission;
      }
      
      private function setSubController(param1:_SafeCls_3430) : *
      {
         var _loc3_:_SafeCls_1828 = null;
         _ignoreResizeEvents = true;
         var _loc2_:_SafeCls_1828 = null;
         if(param1 != null)
         {
            _loc2_ = param1.view;
         }
         if(chestContents.numChildren > 0)
         {
            _loc3_ = chestContents.getChildAt(0) as _SafeCls_1828;
            if(_loc2_ == _loc3_)
            {
               _ignoreResizeEvents = false;
               return;
            }
            _loc3_.setParamFlag(128,false);
            _loc3_.setParamFlag(2048,false);
            chestContents.removeChild(_loc3_);
         }
         if(_loc2_ != null)
         {
            _loc2_.setParamFlag(128,false);
            _loc2_.setParamFlag(2048,false);
            if(!param1.allowResizing || _SafeStr_8717 == -1)
            {
               _window.width = _loc2_.width + _SafeStr_8412;
               chestContents.height = _loc2_.height;
               _window.height = mainList.height + _SafeStr_6895;
            }
            else
            {
               _window.width = _lastResizableWidth + _SafeStr_8412;
               chestContents.height = _SafeStr_8717;
            }
            _window.setParamFlag(65536,param1.allowResizing);
            _window.height = mainList.height + _SafeStr_6895;
            chestContents.addChild(_loc2_);
            if(param1.allowResizing)
            {
               _loc2_.width = chestContents.width;
               _loc2_.height = chestContents.height;
               _loc2_.setParamFlag(128,true);
               _loc2_.setParamFlag(2048,true);
            }
         }
         _ignoreResizeEvents = false;
      }
      
      public function get chestSettingsUI() : ChestSettingsUI
      {
         if(_SafeStr_4640 == null)
         {
            _SafeStr_4640 = new UbuntuPresetManager(_SafeStr_4593.roomEvents);
         }
         if(_chestSettings == null)
         {
            _chestSettings = new ChestSettingsUI(_SafeStr_4593,_SafeStr_4640);
         }
         return _chestSettings;
      }
      
      public function get chestNotificationSettingsUI() : ChestNotificationSettingsUI
      {
         if(_SafeStr_4640 == null)
         {
            _SafeStr_4640 = new UbuntuPresetManager(_SafeStr_4593.roomEvents);
         }
         if(_chestNotificationSettings == null)
         {
            _chestNotificationSettings = new ChestNotificationSettingsUI(_SafeStr_4593,_SafeStr_4640);
         }
         return _chestNotificationSettings;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_chestSettings != null)
         {
            _chestSettings.dispose();
            _chestSettings = null;
         }
         if(_chestNotificationSettings != null)
         {
            _chestNotificationSettings.dispose();
            _chestNotificationSettings = null;
         }
         if(_SafeStr_5932 != null)
         {
            _SafeStr_5932.dispose();
            _SafeStr_5932 = null;
         }
         hide();
         setSubController(null);
         _window.dispose();
         _window = null;
         _SafeStr_5180.dispose();
         _SafeStr_5180 = null;
         _SafeStr_4593 = null;
         _windowManager = null;
         _SafeStr_4640 = null;
         _SafeStr_4933 = 0;
         _SafeStr_4984 = null;
         resetChestCaches();
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get mainList() : IItemListWindow
      {
         return _window.findChildByName("main_list") as IItemListWindow;
      }
      
      private function get chestContents() : _SafeCls_1828
      {
         return _window.findChildByName("chest_contents") as _SafeCls_1828;
      }
      
      private function get lockInfoButton() : IRegionWindow
      {
         return _window.findChildByName("lock_info_button") as IRegionWindow;
      }
      
      private function get description() : ITextWindow
      {
         return _window.findChildByName("desc") as ITextWindow;
      }
      
      private function get lockInfoBubbleTexts() : IItemListWindow
      {
         return _SafeStr_5180.findChildByName("lock_info_bubble_texts") as IItemListWindow;
      }
      
      private function get settingsButton() : _SafeCls_2168
      {
         return _window.findChildByName("settings_button") as _SafeCls_2168;
      }
      
      private function get notificationSettingsButton() : _SafeCls_2168
      {
         return _window.findChildByName("notification_settings_button") as _SafeCls_2168;
      }
      
      private function get lockingOptions() : IItemListWindow
      {
         return _window.findChildByName("locking_options") as IItemListWindow;
      }
      
      private function get capacityOptions() : _SafeCls_1828
      {
         return _window.findChildByName("capacity_options") as _SafeCls_1828;
      }
      
      private function get capacityOverrideContainer() : IItemListWindow
      {
         return _window.findChildByName("capacity_override_container") as IItemListWindow;
      }
      
      private function get upgradeCapacityContainer() : IItemListWindow
      {
         return _window.findChildByName("upgrade_capacity_container") as IItemListWindow;
      }
      
      private function get itemCountText() : ITextWindow
      {
         return _window.findChildByName("item_count_text") as ITextWindow;
      }
      
      private function get itemCountTextBottom() : ITextWindow
      {
         return _window.findChildByName("item_count_text_bottom") as ITextWindow;
      }
      
      private function get header() : _SafeCls_1828
      {
         return _window.findChildByName("header") as _SafeCls_1828;
      }
      
      private function get footer() : _SafeCls_1828
      {
         return _window.findChildByName("footer") as _SafeCls_1828;
      }
      
      private function get lockChestCheckbox() : _SafeCls_1857
      {
         return _window.findChildByName("lock_chest_cbx") as _SafeCls_1857;
      }
      
      private function get autoLockChestCheckbox() : _SafeCls_1857
      {
         return _window.findChildByName("auto_lock_chest_cbx") as _SafeCls_1857;
      }
      
      private function get capacityInput() : ITextFieldWindow
      {
         return _window.findChildByName("capacity_input") as ITextFieldWindow;
      }
      
      private function get capacityInputBorder() : _SafeCls_2254
      {
         return _window.findChildByName("capacity_input_border") as _SafeCls_2254;
      }
      
      private function get maxCapacityText() : ITextWindow
      {
         return _window.findChildByName("max_capacity_txt") as ITextWindow;
      }
      
      private function get maxCapacityUpgradeButton() : IIconButtonWindow
      {
         return _window.findChildByName("upgrade_capacity_btn") as IIconButtonWindow;
      }
      
      private function get upgradeCapacityRegion() : IRegionWindow
      {
         return _window.findChildByName("upgrade_capacity_region") as IRegionWindow;
      }
      
      private function get withdrawAllButton() : _SafeCls_2013
      {
         return _window.findChildByName("withdraw_all_btn") as _SafeCls_2013;
      }
      
      private function get startDepositButton() : _SafeCls_2013
      {
         return _window.findChildByName("start_deposit_btn") as _SafeCls_2013;
      }
      
      private function get viewLogsButton() : _SafeCls_2013
      {
         return _window.findChildByName("view_logs_btn") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_3170 = "_-Lx"
 * @identifier _SafeCls_3366 = "_-I2Q"
 * @identifier _SafeCls_3430 = "_-D2P"
 * @identifier _SafeCls_3721 = "_-92n"
 * @identifier _SafeCls_3757 = "_-WS"
 * @identifier _SafeCls_3968 = "_-m1q"
 * @identifier _SafeCls_4300 = "_-31T"
 * @identifier _SafePkg_2407 = "_-9a"
 * @identifier _SafePkg_2417 = "_-I2R"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_4709 = "_-az"
 * @identifier _SafeStr_4933 = "_-f1u"
 * @identifier _SafeStr_4984 = "_-Ki"
 * @identifier _SafeStr_5180 = "_-qb"
 * @identifier _SafeStr_5323 = "_-X4"
 * @identifier _SafeStr_5932 = "_-21e"
 * @identifier _SafeStr_6895 = "_-w1b"
 * @identifier _SafeStr_7421 = "_-72I"
 * @identifier _SafeStr_8412 = "_-H2F"
 * @identifier _SafeStr_8717 = "_-BY"
 * @identifier _SafeStr_11110 = "_-n1l"
 * @identifier _SafeStr_11659 = "_-1R"
 * @identifier _SafeStr_11672 = "_-a1y"
 */
