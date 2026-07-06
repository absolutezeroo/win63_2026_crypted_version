package com.sulake.habbo.roomevents.wired_menu.tabs.tab_chests
{
   import _SafePkg_2407._SafeCls_2406;
   import _SafePkg_3177._SafeCls_3439;
   import _SafePkg_2417._SafeCls_3599;
   import _SafePkg_2640.WiredTransactionInfo;
   import _SafePkg_2640._SafeCls_3374;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuDefaultTab;
   import com.sulake.habbo.roomevents.wired_trading.transactions.overview.TransactionConfig;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   import flash.utils.getTimer;
   
   public class WiredMenuChestsTab extends WiredMenuDefaultTab implements _SafeCls_64
   {
      
      private static var POLL_PREVIEW_MS:uint = 20000;
      
      private static var _SafeStr_10365:uint = 500;
      
      public static var LOG_COLUMN_TYPE:String = "type";
      
      public static var LOG_COLUMN_USERNAME:String = "username";
      
      public static var LOG_COLUMN_WITHDRAWS:String = "withdraws";
      
      public static var _SafeStr_9661:String = "deposits";
      
      public static var TRANSACTIONS_PREVIEW_AMOUNT:int = 10;
      
      public static var TRANSACTIONS_FIRST_PAGE:int = 1;
      
      private var _SafeStr_6336:TableView;
      
      private var _SafeStr_9274:int = 0;
      
      private var _SafeStr_6416:Boolean = false;
      
      private var _SafeStr_8981:int = 0;
      
      private var _SafeStr_5983:Vector.<WiredTransactionInfo> = null;
      
      public function WiredMenuChestsTab(param1:WiredMenuController, param2:_SafeCls_1828)
      {
         super(param1,param2);
         createTransactionTable();
         addMessageEvent(new _SafeCls_3439(onLogListResults));
         lockYourChestsButton.addEventListener("WME_CLICK",onLockChestsClick);
         unlockYourChestsButton.addEventListener("WME_CLICK",onUnlockChestsClick);
         lockAllChestsButton.addEventListener("WME_CLICK",onLockAllChestsClick);
         viewInDetailButton.addEventListener("WME_CLICK",onViewInDetailClick);
      }
      
      private function onLogListResults(param1:_SafeCls_3439) : void
      {
         var _loc2_:_SafeCls_3374 = param1.getParser().logs;
         if(_loc2_.amount == TRANSACTIONS_PREVIEW_AMOUNT && _loc2_.currentPage == TRANSACTIONS_FIRST_PAGE && _loc2_.logListType == _SafeCls_3374._SafeStr_10358)
         {
            _SafeStr_5983 = _loc2_.logs;
            if(isLoading)
            {
               updateLoadingState();
            }
            else
            {
               updateTransactionLogsUI();
            }
         }
      }
      
      private function createTransactionTable() : void
      {
         _SafeStr_6336 = new TableView(controller.windowManager,transactionsTableViewContainer);
         var _loc1_:Array = [new TableColumn(LOG_COLUMN_TYPE,loc("wiredmenu.chests.room_logs.column.type"),0.28),new TableColumn(LOG_COLUMN_USERNAME,loc("wiredmenu.chests.room_logs.column.username"),0.24),new TableColumn(LOG_COLUMN_WITHDRAWS,loc("wiredmenu.chests.room_logs.column.withdraws"),0.24),new TableColumn(_SafeStr_9661,loc("wiredmenu.chests.room_logs.column.deposits"),0.24)];
         _SafeStr_6336.initialize(Vector.<TableColumn>(_loc1_));
      }
      
      override public function startViewing() : void
      {
         super.startViewing();
         clearData();
         updateLoadingState();
         requestData();
      }
      
      private function clearData() : void
      {
         _SafeStr_5983 = null;
      }
      
      override protected function isDataReady() : Boolean
      {
         return _SafeStr_5983 != null;
      }
      
      override protected function initializeInterface() : void
      {
         updateTransactionLogsUI();
         updateButtonsUI();
      }
      
      override public function permissionsUpdated() : void
      {
         updateButtonsUI();
      }
      
      private function updateButtonsUI() : void
      {
         Util.disableSection(lockYourChestsButton,!controller.hasWritePermission || _SafeStr_6416);
         Util.disableSection(unlockYourChestsButton,!controller.hasWritePermission || _SafeStr_6416);
         Util.disableSection(lockAllChestsButton,!controller.isRoomOwnerOrStaff() || _SafeStr_6416);
      }
      
      private function updateTransactionLogsUI() : void
      {
         Util.disableSection(transactionsTableViewContainer,_SafeStr_5983.length == 0);
         var _loc1_:Vector.<ITableObject> = new Vector.<ITableObject>();
         for each(var _loc2_ in _SafeStr_5983)
         {
            _loc1_.push(new TransactionPreviewTableObject(this,_loc2_));
         }
         _SafeStr_6336.setObjects(_loc1_);
      }
      
      private function requestData() : void
      {
         _SafeStr_8981 = getTimer();
         controller.send(new _SafeCls_2406(TRANSACTIONS_PREVIEW_AMOUNT,TRANSACTIONS_FIRST_PAGE));
      }
      
      private function onLockChestsClick(param1:WindowMouseEvent) : void
      {
         controller.send(new _SafeCls_3599(true,false));
         startLockTimeout();
      }
      
      private function onUnlockChestsClick(param1:WindowMouseEvent) : void
      {
         controller.send(new _SafeCls_3599(false,false));
         startLockTimeout();
      }
      
      private function onLockAllChestsClick(param1:WindowMouseEvent) : void
      {
         controller.roomEvents.windowManager.confirm("${wiredmenu.chests.chest_control.lock_all.warning.title}","${wiredmenu.chests.chest_control.lock_all.warning.desc}",0,onConfirmLockAllChest);
      }
      
      private function onConfirmLockAllChest(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            controller.send(new _SafeCls_3599(true,true));
            startLockTimeout();
         }
      }
      
      private function startLockTimeout() : void
      {
         _SafeStr_6416 = true;
         _SafeStr_9274 = getTimer();
         if(!isLoading)
         {
            updateButtonsUI();
         }
      }
      
      private function onViewInDetailClick(param1:WindowMouseEvent) : void
      {
         controller.send(new _SafeCls_2406(TransactionConfig.PAGE_SIZE,1));
      }
      
      public function update(param1:uint) : void
      {
         if(!isViewing)
         {
            return;
         }
         var _loc2_:int = getTimer();
         if(_SafeStr_8981 < _loc2_ - POLL_PREVIEW_MS)
         {
            requestData();
         }
         if(!isLoading && _SafeStr_6416 && _SafeStr_9274 < _loc2_ - _SafeStr_10365)
         {
            _SafeStr_6416 = false;
            updateButtonsUI();
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_6336.dispose();
         _SafeStr_6336 = null;
         _SafeStr_5983 = null;
         super.dispose();
      }
      
      private function get lockYourChestsButton() : _SafeCls_2013
      {
         return container.findChildByName("lock_own_button") as _SafeCls_2013;
      }
      
      private function get unlockYourChestsButton() : _SafeCls_2013
      {
         return container.findChildByName("unlock_own_button") as _SafeCls_2013;
      }
      
      private function get lockAllChestsButton() : _SafeCls_2013
      {
         return container.findChildByName("lock_all_button") as _SafeCls_2013;
      }
      
      private function get transactionsTableViewContainer() : _SafeCls_1828
      {
         return container.findChildByName("logs_table_container") as _SafeCls_1828;
      }
      
      private function get viewInDetailButton() : _SafeCls_2013
      {
         return container.findChildByName("view_in_detail_button") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2406 = "_-Ud"
 * @identifier _SafeCls_3374 = "_-c1v"
 * @identifier _SafeCls_3439 = "_-Ge"
 * @identifier _SafeCls_3599 = "_-62q"
 * @identifier _SafePkg_2407 = "_-9a"
 * @identifier _SafePkg_2417 = "_-I2R"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafePkg_3177 = "_-EO"
 * @identifier _SafeStr_5983 = "_-l1J"
 * @identifier _SafeStr_6336 = "_-223"
 * @identifier _SafeStr_6416 = "_-cH"
 * @identifier _SafeStr_8981 = "_-G1A"
 * @identifier _SafeStr_9274 = "_-f1Q"
 * @identifier _SafeStr_9661 = "_-mv"
 * @identifier _SafeStr_10358 = "_-12m"
 * @identifier _SafeStr_10365 = "_-N21"
 */
