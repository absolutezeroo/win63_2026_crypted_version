package com.sulake.habbo.roomevents.wired_trading.transactions.overview
{
   import _SafePkg_2407._SafeCls_3170;
   import _SafePkg_2407._SafeCls_2406;
   import _SafePkg_2640.WiredTransactionInfo;
   import _SafePkg_2640._SafeCls_3374;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.utils.LoadingIcon;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.utils.tableview.ITableObject;
   import com.sulake.habbo.window.utils.tableview.TableColumn;
   import com.sulake.habbo.window.utils.tableview.TableView;
   import flash.utils.getTimer;
   
   public class WiredTransactionLogsView implements _SafeCls_47
   {
      
      public static const LOG_COLUMN_TYPE:String = "type";
      
      public static const LOG_COLUMN_TIMESTAMP:String = "timestamp";
      
      public static const LOG_COLUMN_USERNAME:String = "username";
      
      public static const LOG_COLUMN_WITHDRAWS:String = "withdraws";
      
      public static const _SafeStr_9661:String = "deposits";
      
      public static const _SafeStr_11183:String = "chests";
      
      public static const LOG_COLUMN_DETAILS:String = "details";
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      public static const REQUEST_SAME_PAGE_TIMEOUT:uint = 2000;
      
      public static const REQUEST_PAGE_RATELIMIT:uint = 280;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4593:WiredTransactionLogsController;
      
      private var _windowManager:_SafeCls_63;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_6336:TableView;
      
      private var _SafeStr_6941:int = -1;
      
      private var _SafeStr_8573:int = 0;
      
      private var _loadingIcon:LoadingIcon;
      
      public function WiredTransactionLogsView(param1:WiredTransactionLogsController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _window = _windowManager.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("transaction_overview_xml").content),1) as _SafeCls_2110;
         _loadingIcon = new LoadingIcon();
         pageNumberInput.restrict = "0-9";
         createTransactionTable();
         firstPageButton.addEventListener("WME_CLICK",onFirstPageClick);
         previousPageButton.addEventListener("WME_CLICK",onPreviousPageClick);
         nextPageButton.addEventListener("WME_CLICK",onNextPageClick);
         lastPageButton.addEventListener("WME_CLICK",onLastPageClick);
         refreshButton.addEventListener("WME_CLICK",onRefreshClick);
         pageNumberInput.addEventListener("WKE_KEY_DOWN",onPageInputDown);
         pageNumberInput.addEventListener("WME_CLICK_AWAY",onPageInputClickAway);
         closeButton.addEventListener("WME_CLICK",onClose);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
      }
      
      private function createTransactionTable() : void
      {
         _SafeStr_6336 = new TableView(_windowManager,tableView,true,true);
         var _loc1_:Array = [new TableColumn("type",loc("wiredchests.logs.col.type"),0.17),new TableColumn("timestamp",loc("wiredchests.logs.col.timestamp"),0.15),new TableColumn("username",loc("wiredchests.logs.col.username"),0.14),new TableColumn("withdraws",loc("wiredchests.logs.col.withdraws"),0.14),new TableColumn("deposits",loc("wiredchests.logs.col.deposits"),0.14),new TableColumn("chests",loc("wiredchests.logs.col.chests"),0.12),new TableColumn("details",loc("wiredchests.logs.col.details"),0.14)];
         _SafeStr_6336.initialize(Vector.<TableColumn>(_loc1_),true,true);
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
         }
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(!isShowing())
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
               _window.center();
            }
         }
      }
      
      public function isShowing() : Boolean
      {
         return _window.parent != null;
      }
      
      public function displayNewPage() : void
      {
         var _loc5_:String = null;
         var _loc6_:String = null;
         if(_SafeStr_4593.logs == null)
         {
            return;
         }
         _loadingIcon.setVisible(loadingIconWindow,false);
         var _loc7_:_SafeCls_3374 = _SafeStr_4593.logs;
         if(_loc7_.currentPage == _SafeStr_6941)
         {
            _SafeStr_6941 = -1;
         }
         listTypeValueText.text = loc("wiredchests.logs.type." + _loc7_.logListType);
         if(_loc7_.logListType == _SafeCls_3374._SafeStr_10179)
         {
            idKeyText.text = loc("wiredchests.logs.chest_id");
         }
         else
         {
            idKeyText.text = loc("wiredchests.logs.room_id");
         }
         idValueText.text = _loc7_.logListId + "";
         var _loc3_:int = calculateLastPage();
         Util.disableSection(firstPageButton,_loc7_.currentPage <= 1);
         Util.disableSection(previousPageButton,_loc7_.currentPage <= 1);
         Util.disableSection(nextPageButton,_loc7_.currentPage >= _loc3_);
         Util.disableSection(lastPageButton,_loc7_.currentPage >= _loc3_);
         var _loc4_:String = loc("wiredchests.logs.bottom_text");
         var _loc1_:Array = _loc4_.split("%page%");
         if(_loc1_.length == 2)
         {
            _loc5_ = _loc1_[0];
            _loc6_ = _loc1_[1];
            pageTextStart.text = _loc5_.replace("%transaction_count%",_loc7_.totalLogs);
            pageTextEnd.text = _loc6_.replace("%page_count%",_loc3_);
            pageNumberInput.text = _loc7_.currentPage + "";
         }
         var _loc2_:Vector.<ITableObject> = new Vector.<ITableObject>();
         for each(var _loc8_ in _loc7_.logs)
         {
            _loc2_.push(new TransactionTableObject(_SafeStr_4593,_loc8_));
         }
         _SafeStr_6336.setObjects(_loc2_);
         _SafeStr_6336.scrollToTop();
         _window.activate();
      }
      
      private function calculateLastPage() : int
      {
         if(_SafeStr_4593.logs == null)
         {
            return 1;
         }
         return Math.max(_SafeStr_4593.logs.totalLogs - 1,0) / TransactionConfig.PAGE_SIZE + 1;
      }
      
      private function onLastPageClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4593.logs == null)
         {
            return;
         }
         requestPage(calculateLastPage());
      }
      
      private function onNextPageClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4593.logs == null)
         {
            return;
         }
         requestPage(_SafeStr_4593.logs.currentPage + 1);
      }
      
      private function onPreviousPageClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4593.logs == null)
         {
            return;
         }
         requestPage(_SafeStr_4593.logs.currentPage - 1);
      }
      
      private function onFirstPageClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4593.logs == null)
         {
            return;
         }
         requestPage(1);
      }
      
      private function onRefreshClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4593.logs == null)
         {
            return;
         }
         requestPage(_SafeStr_4593.logs.currentPage);
      }
      
      private function onPageInputClickAway(param1:WindowMouseEvent) : void
      {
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
         var _loc1_:int = calculateLastPage();
         if(_loc2_ < 1)
         {
            _loc2_ = 1;
            pageNumberInput.text = String(_loc2_);
         }
         else if(_loc2_ > _loc1_)
         {
            _loc2_ = _loc1_;
            pageNumberInput.text = String(_loc2_);
         }
         if(_SafeStr_4593.logs == null)
         {
            return;
         }
         if(_loc2_ != _SafeStr_4593.logs.currentPage)
         {
            requestPage(_loc2_);
         }
      }
      
      private function requestPage(param1:int) : void
      {
         var _loc2_:int = getTimer();
         if(_SafeStr_8573 > _loc2_ - 280)
         {
            return;
         }
         if(param1 == _SafeStr_6941 && _SafeStr_8573 > _loc2_ - 2000)
         {
            return;
         }
         _SafeStr_6941 = param1;
         _SafeStr_8573 = _loc2_;
         if(_SafeStr_4593.logs.logListType == _SafeCls_3374._SafeStr_10179)
         {
            _SafeStr_4593.send(new _SafeCls_3170(_SafeStr_4593.logs.logListId,TransactionConfig.PAGE_SIZE,param1));
         }
         else
         {
            _SafeStr_4593.send(new _SafeCls_2406(TransactionConfig.PAGE_SIZE,param1));
         }
         _loadingIcon.setVisible(loadingIconWindow,true);
      }
      
      public function loc(param1:String) : String
      {
         return _SafeStr_4593.localizationManager.getLocalization(param1,param1);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _loadingIcon.dispose();
         _loadingIcon = null;
         _SafeStr_6336.dispose();
         _SafeStr_6336 = null;
         _window.dispose();
         _window = null;
         _SafeStr_4593 = null;
         _windowManager = null;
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
      
      private function get listTypeValueText() : ITextWindow
      {
         return _window.findChildByName("list_type_value") as ITextWindow;
      }
      
      private function get idKeyText() : ITextWindow
      {
         return _window.findChildByName("id_key") as ITextWindow;
      }
      
      private function get idValueText() : ITextWindow
      {
         return _window.findChildByName("id_value") as ITextWindow;
      }
      
      private function get refreshButton() : _SafeCls_2013
      {
         return _window.findChildByName("refresh_btn") as _SafeCls_2013;
      }
      
      private function get loadingIconWindow() : IIconWindow
      {
         return _window.findChildByName("searching_icon") as IIconWindow;
      }
      
      private function get tableView() : _SafeCls_1828
      {
         return _window.findChildByName("table_view") as _SafeCls_1828;
      }
      
      private function get firstPageButton() : _SafeCls_2168
      {
         return _window.findChildByName("first_page_btn") as _SafeCls_2168;
      }
      
      private function get previousPageButton() : _SafeCls_2168
      {
         return _window.findChildByName("prev_page_btn") as _SafeCls_2168;
      }
      
      private function get nextPageButton() : _SafeCls_2168
      {
         return _window.findChildByName("next_page_btn") as _SafeCls_2168;
      }
      
      private function get lastPageButton() : _SafeCls_2168
      {
         return _window.findChildByName("last_page_btn") as _SafeCls_2168;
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
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeCls_2406 = "_-Ud"
 * @identifier _SafeCls_3170 = "_-Lx"
 * @identifier _SafeCls_3374 = "_-c1v"
 * @identifier _SafePkg_2407 = "_-9a"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_6336 = "_-223"
 * @identifier _SafeStr_6941 = "_-t3"
 * @identifier _SafeStr_8573 = "_-X1m"
 * @identifier _SafeStr_9661 = "_-mv"
 * @identifier _SafeStr_10179 = "_-CH"
 * @identifier _SafeStr_11183 = "_-b6"
 */
