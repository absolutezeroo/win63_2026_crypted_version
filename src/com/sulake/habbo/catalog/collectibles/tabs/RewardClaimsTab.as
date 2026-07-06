package com.sulake.habbo.catalog.collectibles.tabs
{
   import _SafePkg_2127._SafeCls_3876;
   import _SafePkg_2127._SafeCls_2853;
   import _SafePkg_1741._SafeCls_3644;
   import _SafePkg_1741._SafeCls_2878;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.CollectiblesView;
   import com.sulake.habbo.catalog.collectibles.renderer.RewardCollectibleItemRenderer;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4402;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4048;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4483;
   import com.sulake.habbo.localization._SafeCls_85;
   import flash.events.TimerEvent;
   import flash.globalization.DateTimeFormatter;
   import flash.utils.Timer;
   
   public class RewardClaimsTab implements _SafeCls_64
   {
      
      private var _disposed:Boolean;
      
      private var _messageEvents:Vector.<IMessageEvent>;
      
      private var _SafeStr_5556:CollectiblesView;
      
      private var _SafeStr_4649:_SafeCls_1828;
      
      private var _SafeStr_4729:CollectiblesController;
      
      private var _SafeStr_5510:IItemListWindow;
      
      private var _listItems:Vector.<RewardCollectibleItemRenderer>;
      
      private var _SafeStr_7033:_SafeCls_1728;
      
      private var _SafeStr_7224:DateTimeFormatter;
      
      private var _SafeStr_5861:Boolean;
      
      private var _SafeStr_8248:Boolean;
      
      private var _SafeStr_7414:Array = [];
      
      private var _SafeStr_6605:Timer;
      
      private var _isRequestInProgress:Boolean = false;
      
      private var _loadingIcon:IStaticBitmapWrapperWindow;
      
      public function RewardClaimsTab(param1:CollectiblesView, param2:CollectiblesController)
      {
         super();
         _SafeStr_5556 = param1;
         _SafeStr_4729 = param2;
         _SafeStr_7224 = new DateTimeFormatter("i-default");
         _SafeStr_7224.setDateTimePattern("dd/MM/yyyy");
         _SafeStr_6605 = new Timer(600);
         _SafeStr_6605.addEventListener("timer",processNextRequest);
         _SafeStr_4649 = _SafeStr_5556.window.findChildByName("rewardsContainer") as _SafeCls_1828;
         _loadingIcon = IStaticBitmapWrapperWindow(_SafeStr_4649.findChildByName("loading_icon"));
         _SafeStr_5510 = IItemListWindow(_SafeStr_4649.findChildByName("itemlist"));
         _SafeStr_7033 = _SafeStr_5510.removeListItem(_SafeStr_5510.getListItemByName("item_template"));
         _listItems = new Vector.<RewardCollectibleItemRenderer>();
         setReady(false);
         addMessageEvents();
         updateClaimButtonState();
         param2.registerUpdateReceiver(this,1);
         claimButton.addEventListener("WME_CLICK",onClaimClicked);
      }
      
      private function addMessageEvents() : void
      {
         if(!_SafeStr_4729)
         {
            return;
         }
         _messageEvents = new Vector.<IMessageEvent>(0);
         _messageEvents.push(new _SafeCls_3876(onNftClaimsMessage));
         _messageEvents.push(new _SafeCls_2853(onNftClaimResultMessage));
         for each(var _loc1_ in _messageEvents)
         {
            _SafeStr_4729.addMessageEvent(_loc1_);
         }
      }
      
      private function requestRewardClaims(param1:Array) : void
      {
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < param1.length)
         {
            requestClaimsForWallet(param1[_loc2_]);
            _loc2_++;
         }
      }
      
      public function onWalletsAddressesUpdated(param1:Array) : void
      {
         requestRewardClaims(param1);
      }
      
      private function requestClaimsForWallet(param1:String) : void
      {
         _SafeStr_7414.push(param1);
         if(!_SafeStr_6605.running)
         {
            _SafeStr_6605.start();
         }
      }
      
      private function processNextRequest(param1:TimerEvent) : void
      {
         if(_isRequestInProgress || _SafeStr_7414.length == 0)
         {
            return;
         }
         var _loc2_:String = _SafeStr_7414.shift();
         _SafeStr_4729.send(new _SafeCls_3644(_loc2_));
         _isRequestInProgress = true;
      }
      
      private function updateClaimButtonState() : void
      {
         var _loc1_:Boolean = _SafeStr_5510 != null && _SafeStr_5510.numListItems > 0;
         var _loc2_:Boolean = !_SafeStr_8248 && !_isRequestInProgress;
         if(_loc1_ && _loc2_)
         {
            claimButton.enable();
         }
         else
         {
            claimButton.disable();
         }
      }
      
      private function onClaimClicked(param1:WindowMouseEvent) : void
      {
         claimButton.disable();
         _SafeStr_8248 = true;
         _SafeStr_4729.send(new _SafeCls_2878());
         setReady(false);
      }
      
      private function onNftClaimsMessage(param1:_SafeCls_3876) : void
      {
         var _loc3_:_SafeCls_4048 = param1.getParser();
         for each(var _loc2_ in _loc3_.nftClaims)
         {
            if(_loc2_.claimedAmount < _loc2_.claimLimit)
            {
               createRewardItem(_loc2_);
            }
         }
         _isRequestInProgress = false;
         if(_SafeStr_7414.length == 0)
         {
            _SafeStr_6605.stop();
            setReady(true);
            updateClaimButtonState();
         }
      }
      
      private function onNftClaimResultMessage(param1:_SafeCls_2853) : void
      {
         var _loc2_:_SafeCls_4402 = param1.getParser();
         _SafeStr_4729.notifications.addItem(_loc2_.success ? localization.getLocalization("collectibles.claiming.success") : localization.getLocalizationWithParams("collectibles.claiming.failed","","id",_loc2_.resultCode),"info","icon_curator_stamp_large_png");
         if(_loc2_.success)
         {
            clearItems();
         }
         _SafeStr_8248 = false;
         updateClaimButtonState();
         setReady(true);
      }
      
      private function createRewardItem(param1:_SafeCls_4483) : void
      {
         if(param1 == null)
         {
            return;
         }
         var _loc3_:_SafeCls_1828 = _SafeStr_7033.clone() as _SafeCls_1828;
         var _loc2_:RewardCollectibleItemRenderer = new RewardCollectibleItemRenderer(_SafeStr_4729,param1,_loc3_,this);
         _listItems.push(_loc2_);
         _SafeStr_5510.addListItem(_loc3_);
         _loc2_.updateVisuals();
         _loc2_.updateExpiresText(_SafeStr_7224.format(new Date(param1.validTo)));
      }
      
      private function setReady(param1:Boolean) : void
      {
         var _loc2_:Boolean = _SafeStr_5510 != null && _SafeStr_5510.numListItems > 0;
         loadedContainer.visible = param1 && _loc2_;
         noContentContainer.visible = param1 && !_loc2_;
         loadingContainer.visible = !param1;
         _SafeStr_5861 = param1;
      }
      
      private function get isReady() : Boolean
      {
         return _SafeStr_5861;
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
      
      private function clearItems() : void
      {
         if(_listItems)
         {
            for each(var _loc1_ in _listItems)
            {
               _loc1_.dispose();
            }
            _listItems.length = 0;
         }
         if(_SafeStr_5510)
         {
            _SafeStr_5510.destroyListItems();
         }
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         clearItems();
         _SafeStr_6605.removeEventListener("timer",processNextRequest);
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
      
      private function get noContentContainer() : _SafeCls_1828
      {
         return _SafeStr_4649.findChildByName("no_content_container") as _SafeCls_1828;
      }
      
      private function get claimButton() : _SafeCls_2013
      {
         return _SafeStr_4649.findChildByName("claim_button") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2853 = "_-s1e"
 * @identifier _SafeCls_2878 = "_-HY"
 * @identifier _SafeCls_3644 = "_-3"
 * @identifier _SafeCls_3876 = "_-S21"
 * @identifier _SafeCls_4048 = "_-L1H"
 * @identifier _SafeCls_4402 = "_-92J"
 * @identifier _SafeCls_4483 = "_-wl"
 * @identifier _SafePkg_1741 = "_-p1t"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4649 = "_-v1k"
 * @identifier _SafeStr_4729 = "_-ID"
 * @identifier _SafeStr_5510 = "_-C2H"
 * @identifier _SafeStr_5556 = "_-M2Z"
 * @identifier _SafeStr_5861 = "_-dX"
 * @identifier _SafeStr_6605 = "_-k1P"
 * @identifier _SafeStr_7033 = "_-C15"
 * @identifier _SafeStr_7224 = "_-ow"
 * @identifier _SafeStr_7248 = "_-r1d"
 * @identifier _SafeStr_7414 = "_-72C"
 * @identifier _SafeStr_8248 = "_-P28"
 */
