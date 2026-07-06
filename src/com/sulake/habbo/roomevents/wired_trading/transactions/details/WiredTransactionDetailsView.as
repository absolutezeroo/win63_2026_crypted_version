package com.sulake.habbo.roomevents.wired_trading.transactions.details
{
   import _SafePkg_2640.WiredTransactionDetails;
   import _SafePkg_2640.WiredTransactionInfo;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_3721;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.wired_trading.chests.WiredChestWrapperView;
   import com.sulake.habbo.roomevents.wired_trading.transactions.details.furni_overview.TransactionOverviewView;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class WiredTransactionDetailsView implements _SafeCls_47
   {
      
      private static const PROPERTY_TRANSACTION_TYPE:String = "transaction_type";
      
      private static const PROPERTY_TIMESTAMP:String = "timestamp";
      
      private static const PROPERTY_ROOM_ID:String = "room_id";
      
      private static const PROPERTY_CHEST_IDS:String = "chest_ids";
      
      private static const PROPERTY_USERNAME:String = "username";
      
      private static const PROPERTY_FURNI_TRANSACTIONS:String = "furni_transactions";
      
      private static const PROPERTY_EXTRA:String = "extra";
      
      public static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4593:WiredTransactionDetailsController;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_6592:TransactionOverviewView;
      
      private var _SafeStr_6710:TransactionOverviewView;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_5300:_SafeCls_3721;
      
      public function WiredTransactionDetailsView(param1:WiredTransactionDetailsController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _window = _windowManager.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("transaction_details_xml").content),1) as _SafeCls_2110;
         closeButton.addEventListener("WME_CLICK",onClose);
         extraInfoButton.addEventListener("WME_CLICK",onExtraButtonClick);
         _SafeStr_6592 = new TransactionOverviewView(param1,withdrawalsContainer);
         _SafeStr_6710 = new TransactionOverviewView(param1,depositsContainer);
         _SafeStr_5300 = _window.findChildByName("extra_info_bubble") as _SafeCls_3721;
         _window.desktop.addChild(_SafeStr_5300);
         _SafeStr_5300.visible = false;
         _SafeStr_5300.addEventListener("WE_DEACTIVATED",onExtraInfoBubbleDeactivates);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         hide();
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
            clear();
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
      
      public function clear() : void
      {
         _SafeStr_5300.visible = false;
         _SafeStr_6592.clear();
         _SafeStr_6710.clear();
      }
      
      public function isShowing() : Boolean
      {
         return _window.parent != null;
      }
      
      public function updateUI() : void
      {
         if(_SafeStr_4593.details == null)
         {
            return;
         }
         var _loc1_:WiredTransactionDetails = _SafeStr_4593.details;
         var _loc2_:WiredTransactionInfo = _loc1_.transactionInfo;
         getValueWindow("transaction_type").text = loc("wired_transactions.type." + _loc2_.transactionType);
         getValueWindow("timestamp").text = _loc2_.readableTimestamp;
         getValueWindow("room_id").text = String(_loc2_.flatId);
         getValueWindow("chest_ids").text = _loc1_.chestIds.join(", ");
         getValueWindow("username").text = _loc2_.userName;
         getValueWindow("extra").text = _loc2_.transactionDefinitionInfo == "" ? "-" : _loc2_.transactionDefinitionInfo;
         _SafeStr_6592.itemsInitialize(_loc2_.withdrawCoinsCount,_loc1_.withdrawnFurnis,_loc2_.withdrawFurniCount,_loc1_.isIncompleteData);
         _SafeStr_6710.itemsInitialize(_loc2_.depositCoinsCount,_loc1_.depositedFurnis,_loc2_.depositFurniCount,_loc1_.isIncompleteData);
         _SafeStr_5300.visible = false;
         _window.activate();
      }
      
      public function loc(param1:String) : String
      {
         return _SafeStr_4593.localizationManager.getLocalization(param1,param1);
      }
      
      private function onExtraInfoBubbleDeactivates(param1:_SafeCls_1884) : void
      {
         _SafeStr_5300.visible = false;
      }
      
      private function onExtraButtonClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_5300.visible = true;
         WiredChestWrapperView.relocateBubbleFocus(_SafeStr_5300,extraInfoButton);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_5300.dispose();
         _SafeStr_5300 = null;
         _SafeStr_6592.dispose();
         _SafeStr_6710.dispose();
         _SafeStr_6592 = null;
         _SafeStr_6710 = null;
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
      
      private function getPairWindow(param1:String) : IItemListWindow
      {
         return _window.findChildByName(param1 + "_pair") as IItemListWindow;
      }
      
      private function getKeyWindow(param1:String) : ITextWindow
      {
         return getPairWindow(param1).getListItemAt(0) as ITextWindow;
      }
      
      private function getValueWindow(param1:String) : ITextWindow
      {
         return getPairWindow(param1).getListItemAt(1) as ITextWindow;
      }
      
      private function getIconWindow(param1:String) : IIconWindow
      {
         return getPairWindow(param1).getListItemAt(2) as IIconWindow;
      }
      
      private function get withdrawalsContainer() : _SafeCls_1828
      {
         return _window.findChildByName("withdrawals_container") as _SafeCls_1828;
      }
      
      private function get depositsContainer() : _SafeCls_1828
      {
         return _window.findChildByName("deposits_container") as _SafeCls_1828;
      }
      
      private function get extraInfoButton() : IRegionWindow
      {
         return _window.findChildByName("extra_info_button") as IRegionWindow;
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
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3721 = "_-92n"
 * @identifier _SafePkg_2640 = "_-k1f"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_5300 = "_-aa"
 * @identifier _SafeStr_6592 = "_-nq"
 * @identifier _SafeStr_6710 = "_-B2H"
 */
