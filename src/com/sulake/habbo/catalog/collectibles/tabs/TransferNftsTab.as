package com.sulake.habbo.catalog.collectibles.tabs
{
   import _SafePkg_2127._SafeCls_2491;
   import _SafePkg_2127._SafeCls_3637;
   import _SafePkg_1741._SafeCls_3763;
   import _SafePkg_1741._SafeCls_2756;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4411;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4321;
   import com.sulake.habbo.localization._SafeCls_85;
   
   public class TransferNftsTab implements _SafeCls_64
   {
      
      private var _disposed:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_5556:CollectiblesView;
      
      private var _SafeStr_4649:_SafeCls_1828;
      
      private var _SafeStr_4729:CollectiblesController;
      
      private var _SafeStr_7760:Boolean;
      
      private var _waitingForAddresses:Boolean;
      
      private var _SafeStr_7284:int;
      
      private var _isTransferring:Boolean;
      
      private var _SafeStr_7644:Array;
      
      private var _loadingIcon:IStaticBitmapWrapperWindow;
      
      public function TransferNftsTab(param1:CollectiblesView, param2:CollectiblesController)
      {
         super();
         _SafeStr_5556 = param1;
         _SafeStr_4729 = param2;
         _SafeStr_4649 = _SafeStr_5556.window.findChildByName("transferContainer") as _SafeCls_1828;
         _loadingIcon = IStaticBitmapWrapperWindow(_SafeStr_4649.findChildByName("loading_icon"));
         addMessageEvents();
         initializeData();
         updateReadyState();
         updateTransferButtonState();
         param2.registerUpdateReceiver(this,1);
         transferButton.addEventListener("WME_CLICK",onTransferClicked);
         transferWalletSelection.addEventListener("WE_SELECTED",onSelectWallet);
      }
      
      private function onSelectWallet(param1:_SafeCls_1884) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = transferWalletSelection.selection;
         if(_loc3_ >= 0)
         {
            _loc2_ = transferWalletSelection.enumerateSelection()[_loc3_];
            if(_loc2_.length > 32)
            {
               transferWalletSelection.caption = _loc2_.substring(0,32) + "...";
            }
         }
         updateReadyState();
      }
      
      private function addMessageEvents() : void
      {
         if(!_SafeStr_4729)
         {
            return;
         }
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_3637(onNftTransferFeeMessage));
         _messageEvents.push(new _SafeCls_2491(onNftTransferResultMessage));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4729.addMessageEvent(_loc1_);
         }
      }
      
      private function onNftTransferFeeMessage(param1:_SafeCls_3637) : void
      {
         _SafeStr_7760 = false;
         var _loc2_:_SafeCls_4321 = param1.getParser();
         _SafeStr_7284 = _loc2_.transferFee;
         silverFeeText.text = String(_SafeStr_7284);
         silverFeeText.visible = _SafeStr_7284 > 0;
         silverIcon.visible = _SafeStr_7284 > 0;
         updateReadyState();
         updateTransferButtonState();
      }
      
      private function updateReadyState() : void
      {
         loadedContainer.visible = isReady;
         loadingContainer.visible = !isReady;
      }
      
      private function updateTransferButtonState() : void
      {
         var _loc1_:Boolean = _SafeStr_7284 <= _SafeStr_4729.catalog.getPurse().silverBalance;
         var _loc2_:Boolean = _SafeStr_5556.stardustWallet != null && _SafeStr_5556.stardustWallet != "";
         var _loc4_:Boolean = !_isTransferring;
         var _loc3_:Boolean = selectedWallet != null;
         if(_loc1_ && _loc2_ && _loc4_ && _loc3_)
         {
            transferButton.enable();
         }
         else
         {
            transferButton.disable();
         }
      }
      
      public function onSilverBalanceUpdated() : void
      {
         updateTransferButtonState();
      }
      
      private function onTransferClicked(param1:WindowMouseEvent) : void
      {
         transferButton.disable();
         var _loc2_:_SafeCls_1786 = _SafeStr_4729.windowManager.confirm("${collectibles.transfer}","${collectibles.transfer.confirm}",0,onTransferConfirm);
         _loc2_.titleBarColor = 2763306;
      }
      
      private function onTransferConfirm(param1:_SafeCls_1786, param2:_SafeCls_1884) : void
      {
         param1.dispose();
         if(param2.type == "WE_OK")
         {
            _isTransferring = true;
            _SafeStr_4729.send(new _SafeCls_2756(selectedWallet));
         }
         updateTransferButtonState();
      }
      
      private function onNftTransferResultMessage(param1:_SafeCls_2491) : void
      {
         var _loc2_:_SafeCls_4411 = param1.getParser();
         _SafeStr_4729.notifications.addItem(_loc2_.success ? localization.getLocalization("collectibles.transfer.success") : localization.getLocalizationWithParams("collectibles.transfer.error","","id",_loc2_.resultCode),"info","icon_curator_stamp_large_png");
         _isTransferring = false;
         updateTransferButtonState();
      }
      
      public function onWalletsAddressesUpdated(param1:Array) : void
      {
         initializeTransferWallets(param1);
      }
      
      private function initializeTransferWallets(param1:Array) : void
      {
         transferWalletSelection.populate(param1);
         _SafeStr_7644 = param1;
         if(param1.length == 0)
         {
            transferWalletSelection.color = 13421772;
            transferWalletSelection.disable();
         }
         else
         {
            transferWalletSelection.color = 16777215;
            transferWalletSelection.enable();
            transferWalletSelection.selection = 0;
         }
         _waitingForAddresses = false;
         updateReadyState();
         updateTransferButtonState();
      }
      
      private function get selectedWallet() : String
      {
         if(_SafeStr_7644 == null)
         {
            return null;
         }
         var _loc1_:int = transferWalletSelection.selection;
         if(_loc1_ < 0 || _loc1_ >= _SafeStr_7644.length)
         {
            return null;
         }
         return _SafeStr_7644[_loc1_];
      }
      
      private function initializeData() : void
      {
         _SafeStr_7760 = true;
         _SafeStr_4729.send(new _SafeCls_3763());
         var _loc1_:Array = _SafeStr_5556.walletAddresses;
         if(_loc1_)
         {
            initializeTransferWallets(_loc1_);
         }
         _waitingForAddresses = _loc1_ == null;
      }
      
      private function get isReady() : Boolean
      {
         return !_waitingForAddresses && !_SafeStr_7760;
      }
      
      private function get localization() : _SafeCls_85
      {
         return _SafeStr_4729.localizationManager;
      }
      
      private function removeMessageEvents() : void
      {
         if(!_SafeStr_4729 || !_messageEvents)
         {
            return;
         }
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4729.removeMessageEvent(_loc1_);
            _loc1_.dispose();
         }
         _messageEvents = null;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         removeMessageEvents();
         _SafeStr_4729.removeUpdateReceiver(this);
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:Number = NaN;
         if(!isReady)
         {
            _loc2_ = CollectionsTab._SafeStr_7248 * (param1 / 1000);
            _loadingIcon.rotation += _loc2_;
            _loadingIcon.rotation %= 360;
            _loadingIcon.invalidate();
         }
      }
      
      private function get loadingContainer() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("loading_contents") as _SafeCls_1828;
      }
      
      private function get loadedContainer() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("loaded_content") as _SafeCls_1828;
      }
      
      private function get silverFeeText() : ITextWindow
      {
         return _SafeStr_4649.findChildByName("transfer_fee_text") as ITextWindow;
      }
      
      private function get transferButton() : _SafeCls_2013
      {
         return _SafeStr_4649.findChildByName("transfer_button") as _SafeCls_2013;
      }
      
      private function get transferWalletSelection() : _SafeCls_2308
      {
         return _SafeStr_4649.findChildByName("transfer_wallet_selection") as _SafeCls_2308;
      }
      
      private function get silverIcon() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_4649.findChildByName("transfer_fee_icon") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_2491 = "_-F2M"
 * @identifier _SafeCls_2756 = "_-m1N"
 * @identifier _SafeCls_3637 = "_-Z1N"
 * @identifier _SafeCls_3763 = "_-Q1c"
 * @identifier _SafeCls_4321 = "_-gz"
 * @identifier _SafeCls_4411 = "_-D1l"
 * @identifier _SafePkg_1741 = "_-p1t"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4649 = "_-v1k"
 * @identifier _SafeStr_4729 = "_-ID"
 * @identifier _SafeStr_5556 = "_-M2Z"
 * @identifier _SafeStr_7248 = "_-r1d"
 * @identifier _SafeStr_7284 = "_-92v"
 * @identifier _SafeStr_7644 = "_-Yh"
 * @identifier _SafeStr_7760 = "_-d1L"
 */
