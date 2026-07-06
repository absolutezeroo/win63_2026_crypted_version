package com.sulake.habbo.roomevents.wired_menu.tabs.tab_monitor
{
   import _SafePkg_3005._SafeCls_3004;
   import _SafePkg_3891._SafeCls_3890;
   import _SafePkg_2538.WiredRoomStatsData;
   import _SafePkg_2538._SafeCls_3269;
   import _SafePkg_2538._SafeCls_2891;
   import _SafePkg_2538._SafeCls_4476;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_3329;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_3423;
   import com.sulake.habbo.communication.messages.outgoing.userdefinedroomevents.wiredmenu._SafeCls_2630;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   import com.sulake.habbo.roomevents.wired_menu.roomlogs.WiredRoomLogsConfig;
   import com.sulake.habbo.roomevents.wired_menu.tabs.WiredMenuDefaultTab;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class WiredMenuMonitorTab extends WiredMenuDefaultTab implements _SafeCls_64
   {
      
      private static var POLL_MONITOR_MS:uint = 500;
      
      private static var CLEAR_LOGS_TIMEOUT:uint = 4000;
      
      private static var COLOR_RED:String = "ff5733";
      
      private static var COLOR_ORANGE:String = "BD7800";
      
      private static var COLOR_GREEN:String = "008000";
      
      private static var THRESHOLD_USAGE_1:Number = 0.3;
      
      private static var THRESHOLD_USAGE_2:Number = 0.7;
      
      private static var THRESHOLD_FURNI_1:Number = 0.6;
      
      private static var THRESHOLD_FURNI_2:Number = 0.85;
      
      private static var THRESHOLD_VARS_1:Number = 0.5;
      
      private static var THRESHOLD_VARS_2:Number = 0.8;
      
      public static var LOG_COLUMN_TYPE:String = "type";
      
      public static var _SafeStr_10255:String = "category";
      
      public static var _SafeStr_10089:String = "quantity";
      
      public static var LOG_COLUMN_LATEST:String = "latest";
      
      private var _SafeStr_6930:TableView;
      
      private var _SafeStr_8981:int = 0;
      
      private var _SafeStr_6073:WiredErrorInfoView = null;
      
      private var _SafeStr_9824:Number = 0;
      
      private var _SafeStr_6042:Vector.<_SafeCls_4476> = null;
      
      private var _SafeStr_4629:WiredRoomStatsData = null;
      
      public function WiredMenuMonitorTab(param1:WiredMenuController, param2:_SafeCls_1828)
      {
         super(param1,param2);
         createLogTable();
         addMessageEvent(new _SafeCls_3269(onRoomStatsEvent));
         addMessageEvent(new _SafeCls_2891(onErrorLogsEvent));
         clearButton.addEventListener("WME_CLICK",onClearButtonClicked);
         logOverviewButton.addEventListener("WME_CLICK",onLogOverviewButtonClicked);
         monitorImage2.addEventListener("WME_CLICK",onClickMonitor);
      }
      
      private static function colorize(param1:int, param2:int, param3:int, param4:Number, param5:Number) : String
      {
         var _loc6_:Number = (param1 - param2) / (param3 - param2);
         if(_loc6_ < param4)
         {
            return COLOR_GREEN;
         }
         if(_loc6_ < param5)
         {
            return COLOR_ORANGE;
         }
         return COLOR_RED;
      }
      
      private function createLogTable() : void
      {
         _SafeStr_6930 = new TableView(controller.windowManager,logTableContainer);
         var _loc1_:Array = [new TableColumn(LOG_COLUMN_TYPE,loc("wiredmenu.monitor.column.type"),0.33),new TableColumn(_SafeStr_10255,loc("wiredmenu.monitor.column.category"),0.22),new TableColumn(_SafeStr_10089,loc("wiredmenu.monitor.column.occurrences"),0.15),new TableColumn(LOG_COLUMN_LATEST,loc("wiredmenu.monitor.column.latest"),0.3)];
         _SafeStr_6930.initialize(Vector.<TableColumn>(_loc1_));
      }
      
      override public function startViewing() : void
      {
         super.startViewing();
         clearData();
         updateLoadingState();
         requestData();
      }
      
      override protected function isDataReady() : Boolean
      {
         return _SafeStr_6042 != null && _SafeStr_4629 != null;
      }
      
      private function clearData() : void
      {
         _SafeStr_6042 = null;
         _SafeStr_4629 = null;
      }
      
      private function requestData() : void
      {
         _SafeStr_8981 = getTimer();
         controller.send(new _SafeCls_3423());
         controller.send(new _SafeCls_2630());
      }
      
      private function onRoomStatsEvent(param1:_SafeCls_3269) : void
      {
         _SafeStr_4629 = param1.getParser().roomStats;
         if(isLoading)
         {
            updateLoadingState();
         }
         else
         {
            updateRoomStatsUI();
            updateImageUI();
         }
      }
      
      private function onErrorLogsEvent(param1:_SafeCls_2891) : void
      {
         _SafeStr_6042 = param1.getParser().errors;
         if(isLoading)
         {
            updateLoadingState();
         }
         else
         {
            updateErrorLogsUI();
            updateButtonsUI();
            updateImageUI();
         }
      }
      
      private function onClearButtonClicked(param1:WindowMouseEvent) : void
      {
         clearButton.disable();
         controller.send(new _SafeCls_3329());
         _SafeStr_9824 = getTimer();
         setTimeout(updateButtonsUI,CLEAR_LOGS_TIMEOUT + 500);
      }
      
      private function onLogOverviewButtonClicked(param1:WindowMouseEvent) : void
      {
         controller.roomLogListController.send(new _SafeCls_3890(1,WiredRoomLogsConfig.PAGE_SIZE,-1,-1,""));
      }
      
      override protected function initializeInterface() : void
      {
         updateRoomStatsUI();
         updateErrorLogsUI();
         updateButtonsUI();
         updateImageUI();
      }
      
      private function updateRoomStatsUI() : void
      {
         statWiredUsageHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.usage","","color",usageStatColor,"amount",_SafeStr_4629.executionCost.toFixed(0),"limit",_SafeStr_4629.executionCostCap.toFixed(0));
         statHeavyHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.is_heavy","","color",_SafeStr_4629.isHeavy ? COLOR_ORANGE : COLOR_GREEN,"bool",_SafeStr_4629.isHeavy ? localization.getLocalization("wiredmenu.bool.yes") : localization.getLocalization("wiredmenu.bool.no"));
         statFloorCountHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.floorfurni","","color",floorItemStatColor,"amount",_SafeStr_4629.floorItemCount,"limit",_SafeStr_4629.floorItemCap);
         statWallCountHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.wallfurni","","color",wallItemStatColor,"amount",_SafeStr_4629.wallItemCount,"limit",_SafeStr_4629.wallItemCap);
         statPermFurniVarsHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.perm_furni_vars","","color",varLimitColor(_SafeStr_4629.permanentFurniVariables,_SafeStr_4629.maxPermanentFurniVariables),"amount",_SafeStr_4629.permanentFurniVariables,"limit",_SafeStr_4629.maxPermanentFurniVariables);
         statPermUserVarsHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.perm_user_vars","","color",varLimitColor(_SafeStr_4629.permanentUserVariables,_SafeStr_4629.maxPermanentUserVariables),"amount",_SafeStr_4629.permanentUserVariables,"limit",_SafeStr_4629.maxPermanentUserVariables);
         statPermGlobalVarsHtml.caption = localization.getLocalizationWithParams("wiredmenu.monitor.statistics.perm_global_vars","","color",varLimitColor(_SafeStr_4629.permanentGlobalVariables,_SafeStr_4629.maxPermanentGlobalVariables),"amount",_SafeStr_4629.permanentGlobalVariables,"limit",_SafeStr_4629.maxPermanentGlobalVariables);
      }
      
      private function get usageStatColor() : String
      {
         return colorize(_SafeStr_4629.executionCost,0,_SafeStr_4629.executionCostCap,THRESHOLD_USAGE_1,THRESHOLD_USAGE_2);
      }
      
      private function get floorItemStatColor() : String
      {
         return colorize(_SafeStr_4629.floorItemCount,0,_SafeStr_4629.floorItemCap,THRESHOLD_FURNI_1,THRESHOLD_FURNI_2);
      }
      
      private function get wallItemStatColor() : String
      {
         return colorize(_SafeStr_4629.wallItemCount,0,_SafeStr_4629.wallItemCap,THRESHOLD_FURNI_1,THRESHOLD_FURNI_2);
      }
      
      private function varLimitColor(param1:int, param2:int) : String
      {
         return colorize(param1,0,param2,THRESHOLD_VARS_1,THRESHOLD_VARS_2);
      }
      
      private function updateErrorLogsUI() : void
      {
         var _loc1_:Vector.<ITableObject> = new Vector.<ITableObject>();
         for each(var _loc2_ in _SafeStr_6042)
         {
            _loc1_.push(new ErrorDataTableObject(this,_loc2_,localization));
         }
         _SafeStr_6930.setObjects(_loc1_);
      }
      
      private function updateImageUI() : void
      {
         var _loc1_:Boolean = isFrankPanicking;
         monitorImage1.visible = !_loc1_;
         monitorImage2.visible = _loc1_;
      }
      
      private function get isFrankPanicking() : Boolean
      {
         if(_SafeStr_4629.isHeavy)
         {
            return true;
         }
         if(usageStatColor != COLOR_GREEN || floorItemStatColor != COLOR_GREEN || wallItemStatColor != COLOR_GREEN)
         {
            return true;
         }
         return hasErrors;
      }
      
      internal function onErrorLinkClicked(param1:_SafeCls_4476) : void
      {
         if(_SafeStr_6073 == null)
         {
            _SafeStr_6073 = new WiredErrorInfoView(controller);
         }
         _SafeStr_6073.initialize(param1);
         _SafeStr_6073.show();
      }
      
      private function updateButtonsUI() : void
      {
         Util.disableSection(logOverviewButton,!controller.hasReadPermission);
         var _loc1_:Boolean = getTimer() < _SafeStr_9824 + CLEAR_LOGS_TIMEOUT;
         Util.disableSection(clearButton,!controller.hasWritePermission || _loc1_);
      }
      
      private function get hasErrors() : Boolean
      {
         for each(var _loc1_ in _SafeStr_6042)
         {
            if(_loc1_.throwCount > 0)
            {
               return true;
            }
         }
         return false;
      }
      
      override public function permissionsUpdated() : void
      {
         updateButtonsUI();
      }
      
      private function onClickMonitor(param1:WindowMouseEvent) : void
      {
         if(param1.localX < 14 || param1.localX > 61 || param1.localY < 45 || param1.localY > 107)
         {
            return;
         }
         controller.send(new _SafeCls_3004("wf15",(param1.window as IStaticBitmapWrapperWindow).assetUri));
      }
      
      public function update(param1:uint) : void
      {
         if(!isViewing)
         {
            return;
         }
         var _loc2_:int = getTimer();
         if(_SafeStr_8981 < _loc2_ - POLL_MONITOR_MS)
         {
            requestData();
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_SafeStr_6073 != null)
         {
            _SafeStr_6073.dispose();
            _SafeStr_6073 = null;
         }
         _SafeStr_6930.dispose();
         _SafeStr_6930 = null;
         _SafeStr_6042 = null;
         _SafeStr_4629 = null;
         super.dispose();
      }
      
      private function get statWiredUsageHtml() : _SafeCls_2117
      {
         return container.findChildByName("statistics_usage_html") as _SafeCls_2117;
      }
      
      private function get statHeavyHtml() : _SafeCls_2117
      {
         return container.findChildByName("statistics_heavy_html") as _SafeCls_2117;
      }
      
      private function get statFloorCountHtml() : _SafeCls_2117
      {
         return container.findChildByName("statistics_floorfurni_html") as _SafeCls_2117;
      }
      
      private function get statWallCountHtml() : _SafeCls_2117
      {
         return container.findChildByName("statistics_wallfurni_html") as _SafeCls_2117;
      }
      
      private function get statPermFurniVarsHtml() : _SafeCls_2117
      {
         return container.findChildByName("statistics_perm_vars_furni_html") as _SafeCls_2117;
      }
      
      private function get statPermUserVarsHtml() : _SafeCls_2117
      {
         return container.findChildByName("statistics_perm_vars_user_html") as _SafeCls_2117;
      }
      
      private function get statPermGlobalVarsHtml() : _SafeCls_2117
      {
         return container.findChildByName("statistics_perm_vars_global_html") as _SafeCls_2117;
      }
      
      private function get logTableContainer() : _SafeCls_1828
      {
         return container.findChildByName("log_table_container") as _SafeCls_1828;
      }
      
      private function get clearButton() : _SafeCls_2013
      {
         return container.findChildByName("clear_log_btn") as _SafeCls_2013;
      }
      
      private function get logOverviewButton() : _SafeCls_2013
      {
         return container.findChildByName("log_overview_btn") as _SafeCls_2013;
      }
      
      private function get monitorImage1() : IStaticBitmapWrapperWindow
      {
         return container.findChildByName("monitor_image_1") as IStaticBitmapWrapperWindow;
      }
      
      private function get monitorImage2() : IStaticBitmapWrapperWindow
      {
         return container.findChildByName("monitor_image_2") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafeCls_2630 = "_-ZD"
 * @identifier _SafeCls_2891 = "_-OT"
 * @identifier _SafeCls_3004 = "_-Q2A"
 * @identifier _SafeCls_3269 = "_-I2r"
 * @identifier _SafeCls_3329 = "_-722"
 * @identifier _SafeCls_3423 = "_-Iv"
 * @identifier _SafeCls_3890 = "_-P1c"
 * @identifier _SafeCls_4476 = "_-Qa"
 * @identifier _SafePkg_2538 = "_-q1V"
 * @identifier _SafePkg_3005 = "_-02s"
 * @identifier _SafePkg_3891 = "_-X1O"
 * @identifier _SafeStr_4629 = "_-T2k"
 * @identifier _SafeStr_6042 = "_-ye"
 * @identifier _SafeStr_6073 = "_-9d"
 * @identifier _SafeStr_6930 = "_-R2o"
 * @identifier _SafeStr_8981 = "_-G1A"
 * @identifier _SafeStr_9824 = "_-Q18"
 * @identifier _SafeStr_10089 = "_-EL"
 * @identifier _SafeStr_10255 = "_-86"
 */
