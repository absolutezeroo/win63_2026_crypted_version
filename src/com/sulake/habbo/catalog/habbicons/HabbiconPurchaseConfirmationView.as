package com.sulake.habbo.catalog.habbicons
{
   import _SafePkg_1920._SafeCls_3291;
   import _SafePkg_1920._SafeCls_2626;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IIconWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.utils.WindowUtils;
   import com.sulake.habbo.catalog.purse._SafeCls_1938;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class HabbiconPurchaseConfirmationView implements _SafeCls_47
   {
      
      private static const DESKTOP_WINDOW_LAYER:uint = 1;
      
      private static const MODE_HABBICON:String = "habbicon";
      
      private static const MODE_SET:String = "set";
      
      private static const RETRY_ENABLE_DELAY_MS:int = 500;
      
      private var _SafeStr_4593:HabbiconController;
      
      private var _windowManager:_SafeCls_63;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4718:HabbiconEntryModel;
      
      private var _SafeStr_4833:HabbiconSetModel;
      
      private var _mode:String;
      
      private var _SafeStr_5093:Timer;
      
      private var _SafeStr_6547:Boolean;
      
      private var _disposed:Boolean;
      
      public function HabbiconPurchaseConfirmationView(param1:HabbiconController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _window = _windowManager.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("habbicon_purchase_confirmation_xml").content),1) as _SafeCls_1828;
         _window.enableLookupCache();
         productImage.disposesBitmap = true;
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         cancelButton.addEventListener("WME_CLICK",onWindowClose);
         confirmButton.addEventListener("WME_CLICK",onConfirmClicked);
      }
      
      public function initializeForHabbicon(param1:HabbiconEntryModel) : void
      {
         _mode = "habbicon";
         _SafeStr_4718 = param1;
         _SafeStr_4833 = null;
         setPending(false);
         updateHabbiconUI();
      }
      
      public function initializeForSet(param1:HabbiconSetModel) : void
      {
         _mode = "set";
         _SafeStr_4833 = param1;
         _SafeStr_4718 = null;
         setPending(false);
         updateSetUI();
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_window.parent == null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_window);
            }
         }
         _window.center();
         _window.activate();
      }
      
      public function purchaseFailed() : void
      {
         if(_SafeStr_5093 != null)
         {
            _SafeStr_5093.stop();
            _SafeStr_5093.removeEventListener("timerComplete",onRetryTimerComplete);
         }
         _SafeStr_5093 = new Timer(500,1);
         _SafeStr_5093.addEventListener("timerComplete",onRetryTimerComplete);
         _SafeStr_5093.start();
      }
      
      public function setPending(param1:Boolean) : void
      {
         _SafeStr_6547 = param1;
         WindowUtils.disableSection(confirmButton,_SafeStr_6547);
         WindowUtils.disableSection(cancelButton,_SafeStr_6547);
         WindowUtils.disableSection(closeButton,_SafeStr_6547);
      }
      
      private function updateHabbiconUI() : void
      {
         if(_SafeStr_4718 == null)
         {
            return;
         }
         productName.text = _SafeStr_4718.name;
         descriptionText.text = "${habbicon_purchase.confirm.habbicon.desc}";
         previewLabel.text = _SafeStr_4718.collectionTitle;
         receiveRow.visible = true;
         receiveText.text = getHabbiconProgressText(_SafeStr_4718);
         normalPriceRow.visible = false;
         discountRow.visible = false;
         priceLabel.text = "${catalog.purchase.confirmation.dialog.cost}";
         updatePrice(_SafeStr_4718.priceCredits,_SafeStr_4718.priceActivityPoints,_SafeStr_4718.activityPointType);
         showProductImage(createHabbiconBitmap(_SafeStr_4718.habbiconId));
      }
      
      private function updateSetUI() : void
      {
         var _loc1_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(_SafeStr_4833 == null)
         {
            return;
         }
         _loc1_ = getSetPurchaseCount(_SafeStr_4833);
         _loc4_ = getSetPrice(_SafeStr_4833);
         _loc2_ = getSetIndividualPrice(_SafeStr_4833);
         _loc3_ = _loc2_ - _loc4_;
         productName.text = _SafeStr_4833.title;
         descriptionText.text = _SafeStr_4593.localizationManager.getLocalizationWithParams("habbicon_purchase.confirm.set.desc","Buy the %set_name% set?","set_name",_SafeStr_4833.title);
         previewLabel.text = "${habbicon_purchase.confirm.set.preview}";
         receiveRow.visible = true;
         receiveText.text = _SafeStr_4593.localizationManager.getLocalizationWithParams(_loc1_ == 1 ? "habbicon_purchase.confirm.set.receive.one" : "habbicon_purchase.confirm.set.receive",_loc1_ == 1 ? "You\'ll receive 1 Habbicon" : "You\'ll receive %count% Habbicons","count",_loc1_);
         priceLabel.text = "${habbicon_purchase.confirm.set_price}";
         updatePrice(_SafeStr_4833.priceCredits,_SafeStr_4833.priceActivityPoints,_SafeStr_4833.activityPointType);
         normalPriceRow.visible = _loc2_ > _loc4_;
         normalPriceAmount.text = formatInlinePrice(_loc2_,getSetCurrencyType(_SafeStr_4833));
         discountRow.visible = _loc3_ > 0;
         discountAmount.text = formatInlinePrice(Math.max(0,_loc3_),getSetCurrencyType(_SafeStr_4833));
         showProductImage(createSetBitmap(_SafeStr_4833));
      }
      
      private function getHabbiconProgressText(param1:HabbiconEntryModel) : String
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_3291 = findCollection(param1.collectionId);
         var _loc2_:int = getCollectionTotal(_loc5_);
         if(_loc5_ == null || _loc2_ <= 0)
         {
            return _SafeStr_4593.localizationManager.getLocalizationWithParams("habbicon_purchase.confirm.habbicon.set","Set: %set_name%","set_name",param1.collectionTitle);
         }
         _loc3_ = getCollectionOwnedCount(_loc5_);
         _loc4_ = Math.min(_loc2_,_loc3_ + 1);
         return _SafeStr_4593.localizationManager.getLocalizationWithParams("habbicon_purchase.confirm.habbicon.progress","Progress after buy: %progress% / %total%","progress",_loc4_,"total",_loc2_);
      }
      
      private function updatePrice(param1:int, param2:int, param3:int) : void
      {
         priceAmount.text = formatPriceAmount(param1,param2);
         priceIcon.style = getPriceIconStyle(param1,param2,param3);
         priceIcon.fitToSize();
      }
      
      private function formatPriceAmount(param1:int, param2:int) : String
      {
         if(param1 > 0 && param2 > 0)
         {
            return param1 + "c + " + param2;
         }
         if(param1 > 0)
         {
            return param1.toString();
         }
         return Math.max(0,param2).toString();
      }
      
      private function formatInlinePrice(param1:int, param2:int) : String
      {
         if(param2 == 7)
         {
            return param1 + "c";
         }
         return param1.toString();
      }
      
      private function getPriceIconStyle(param1:int, param2:int, param3:int) : int
      {
         var _loc4_:int = param2 > 0 ? param3 : 7;
         return _SafeCls_1938.getIconStyleFor(_loc4_,_SafeStr_4593.configuration,true);
      }
      
      private function getSetCurrencyType(param1:HabbiconSetModel) : int
      {
         return param1.priceCredits > 0 ? 7 : param1.activityPointType;
      }
      
      private function getSetPrice(param1:HabbiconSetModel) : int
      {
         return param1.priceCredits > 0 ? param1.priceCredits : Math.max(0,param1.priceActivityPoints);
      }
      
      private function findCollection(param1:int) : _SafeCls_3291
      {
         var _loc2_:Vector.<_SafeCls_3291> = _SafeStr_4593.shopCollections;
         for each(var _loc3_ in _loc2_)
         {
            if(_loc3_ != null && _loc3_.collectionId == param1)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      private function getCollectionTotal(param1:_SafeCls_3291) : int
      {
         return param1 == null || param1.habbicons == null ? 0 : param1.habbicons.length;
      }
      
      private function getCollectionOwnedCount(param1:_SafeCls_3291) : int
      {
         var _loc2_:* = null;
         var _loc3_:int = 0;
         if(param1 == null || param1.habbicons == null)
         {
            return 0;
         }
         for each(_loc2_ in param1.habbicons)
         {
            if(_loc2_ != null && isOwnedState(_loc2_.state))
            {
               _loc3_++;
            }
         }
         return _loc3_;
      }
      
      private function isOwnedState(param1:int) : Boolean
      {
         return param1 == 2 || param1 == 3;
      }
      
      private function getSetPurchaseCount(param1:HabbiconSetModel) : int
      {
         var _loc3_:int = 0;
         for each(var _loc2_ in param1.habbicons)
         {
            if(isMissingForSetPurchase(_loc2_))
            {
               _loc3_++;
            }
         }
         return _loc3_;
      }
      
      private function getSetIndividualPrice(param1:HabbiconSetModel) : int
      {
         var _loc2_:int = 0;
         for each(var _loc3_ in param1.habbicons)
         {
            if(isMissingForSetPurchase(_loc3_))
            {
               _loc2_ += _loc3_.priceCredits > 0 ? _loc3_.priceCredits : Math.max(0,_loc3_.priceActivityPoints);
            }
         }
         return _loc2_;
      }
      
      private function isMissingForSetPurchase(param1:HabbiconEntryModel) : Boolean
      {
         return param1 != null && !param1.owned && !param1.favorite && !param1.claimable;
      }
      
      private function createHabbiconBitmap(param1:int) : BitmapData
      {
         var _loc2_:BitmapData = HabbiconAssetManager.getPreviewBitmap(param1,false);
         return _loc2_ != null ? _loc2_.clone() : new BitmapData(40,40,false,9408399);
      }
      
      private function createSetBitmap(param1:HabbiconSetModel) : BitmapData
      {
         if(param1._SafeStr_6778 != null)
         {
            return param1._SafeStr_6778.clone();
         }
         return new BitmapData(40,40,false,9408399);
      }
      
      private function showProductImage(param1:BitmapData) : void
      {
         clearProductImage();
         productImage.bitmap = param1;
         productImage.visible = param1 != null;
         productImage.invalidate();
      }
      
      private function clearProductImage() : void
      {
         if(productImage.bitmap != null)
         {
            productImage.bitmap = null;
            productImage.invalidate();
         }
      }
      
      private function onConfirmClicked(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6547)
         {
            return;
         }
         setPending(true);
         if(_mode == "set" && _SafeStr_4833 != null)
         {
            _SafeStr_4593.buyHabbiconCollection(_SafeStr_4833.collectionId);
         }
         else if(_mode == "habbicon" && _SafeStr_4718 != null)
         {
            _SafeStr_4593.buyHabbicon(_SafeStr_4718.habbiconId);
         }
         else
         {
            setPending(false);
         }
      }
      
      private function onRetryTimerComplete(param1:TimerEvent) : void
      {
         _SafeStr_5093.removeEventListener("timerComplete",onRetryTimerComplete);
         _SafeStr_5093 = null;
         setPending(false);
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK" || _SafeStr_6547)
         {
            return;
         }
         _SafeStr_4593.closeHabbiconPurchaseConfirmation();
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_5093 != null)
         {
            _SafeStr_5093.stop();
            _SafeStr_5093.removeEventListener("timerComplete",onRetryTimerComplete);
            _SafeStr_5093 = null;
         }
         closeButton.removeEventListener("WME_CLICK",onWindowClose);
         cancelButton.removeEventListener("WME_CLICK",onWindowClose);
         confirmButton.removeEventListener("WME_CLICK",onConfirmClicked);
         if(_window.parent != null)
         {
            _SafeCls_1828(_window.parent).removeChild(_window);
         }
         clearProductImage();
         _window.dispose();
         _window = null;
         _windowManager = null;
         _SafeStr_4593 = null;
         _SafeStr_4718 = null;
         _SafeStr_4833 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close");
      }
      
      private function get productImage() : _SafeCls_2133
      {
         return _window.findChildByName("product_image") as _SafeCls_2133;
      }
      
      private function get previewLabel() : ITextWindow
      {
         return _window.findChildByName("preview_label") as ITextWindow;
      }
      
      private function get productName() : ITextWindow
      {
         return _window.findChildByName("product_name") as ITextWindow;
      }
      
      private function get descriptionText() : ITextWindow
      {
         return _window.findChildByName("description_text") as ITextWindow;
      }
      
      private function get receiveRow() : _SafeCls_1728
      {
         return _window.findChildByName("receive_row");
      }
      
      private function get receiveText() : ITextWindow
      {
         return _window.findChildByName("receive_text") as ITextWindow;
      }
      
      private function get priceLabel() : ITextWindow
      {
         return _window.findChildByName("price_label") as ITextWindow;
      }
      
      private function get priceAmount() : ITextWindow
      {
         return _window.findChildByName("price_amount") as ITextWindow;
      }
      
      private function get priceIcon() : IIconWindow
      {
         return _window.findChildByName("price_icon") as IIconWindow;
      }
      
      private function get normalPriceRow() : _SafeCls_1728
      {
         return _window.findChildByName("normal_price_row");
      }
      
      private function get normalPriceAmount() : ITextWindow
      {
         return _window.findChildByName("normal_price_amount") as ITextWindow;
      }
      
      private function get discountRow() : _SafeCls_1728
      {
         return _window.findChildByName("discount_row");
      }
      
      private function get discountAmount() : ITextWindow
      {
         return _window.findChildByName("discount_amount") as ITextWindow;
      }
      
      private function get cancelButton() : _SafeCls_2013
      {
         return _window.findChildByName("cancel_button") as _SafeCls_2013;
      }
      
      private function get confirmButton() : _SafeCls_2013
      {
         return _window.findChildByName("confirm_button") as _SafeCls_2013;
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
 * @identifier _SafeCls_1938 = "_-O17"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2626 = "_-X1z"
 * @identifier _SafeCls_3291 = "_-G2X"
 * @identifier _SafePkg_1920 = "_-tm"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4718 = "_-1J"
 * @identifier _SafeStr_4833 = "_-Ep"
 * @identifier _SafeStr_5093 = "_-k15"
 * @identifier _SafeStr_6547 = "_-p1r"
 * @identifier _SafeStr_6778 = "_-p16"
 */
