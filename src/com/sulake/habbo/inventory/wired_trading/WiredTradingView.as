package com.sulake.habbo.inventory.wired_trading
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.inventory.IInventoryView;
   import com.sulake.habbo.inventory.ItemPopupCtrl;
   import com.sulake.habbo.inventory.Util;
   import com.sulake.habbo.inventory.trading.TradingView;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.sound._SafeCls_95;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class WiredTradingView implements IInventoryView
   {
      
      private var _SafeStr_4570:WiredTradingModel;
      
      private var _windowManager:_SafeCls_63;
      
      private var _localization:_SafeCls_85;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _SafeStr_6090:ItemPopupCtrl;
      
      private var _soundManager:_SafeCls_95;
      
      private var _SafeStr_4902:Timer;
      
      private var _SafeStr_5313:Timer;
      
      private var _window:_SafeCls_1828;
      
      private var _disposed:Boolean = false;
      
      public function WiredTradingView(param1:WiredTradingModel, param2:_SafeCls_63, param3:_SafeCls_76, param4:IRoomEngine, param5:_SafeCls_85, param6:_SafeCls_95)
      {
         super();
         _SafeStr_4570 = param1;
         _windowManager = param2;
         _localization = param5;
         _SafeStr_5517 = param3;
         _roomEngine = param4;
         _soundManager = param6;
         var _loc7_:_SafeCls_1828 = _windowManager.buildFromXML(XmlAsset(_SafeStr_5517.getAssetByName("item_popup_xml")).content as XML) as _SafeCls_1828;
         _loc7_.visible = false;
         _SafeStr_6090 = new ItemPopupCtrl(_loc7_,_SafeStr_5517,_windowManager,_SafeStr_4570.inventory);
         createWindow();
      }
      
      private function createWindow() : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc4_:* = 0;
         var _loc3_:IItemGridWindow = null;
         var _loc1_:XML = XmlAsset(_SafeStr_5517.getAssetByName("inventory_trading_wired_xml")).content as XML;
         var _loc5_:_SafeCls_1828 = _windowManager.buildFromXML(_loc1_) as _SafeCls_1828;
         _loc3_ = _loc5_.findChildByTag("OWN_USER_GRID") as IItemGridWindow;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.numGridItems)
         {
            _loc2_ = _loc3_.getGridItemAt(_loc4_);
            _loc2_.id = _loc4_;
            _loc2_.procedure = ownThumbEventProc;
            _loc2_.addEventListener("WME_OVER",ownThumbEventProc);
            _loc2_.addEventListener("WME_OUT",ownThumbEventProc);
            _loc4_++;
         }
         _loc3_ = _loc5_.findChildByTag("OTHER_USER_GRID") as IItemGridWindow;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.numGridItems)
         {
            _loc2_ = _loc3_.getGridItemAt(_loc4_);
            _loc2_.id = _loc4_;
            _loc2_.procedure = othersThumbEventProc;
            _loc2_.addEventListener("WME_OVER",othersThumbEventProc);
            _loc2_.addEventListener("WME_OUT",othersThumbEventProc);
            _loc4_++;
         }
         _window = _loc5_;
         acceptButton.addEventListener("WME_CLICK",onAcceptClick);
         cancelButton.addEventListener("WME_CLICK",onCancelClick);
         secondsLeftText.visible = false;
      }
      
      private function onCancelClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_4570.requestCancelTrading();
      }
      
      private function onAcceptClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4570.state == 1)
         {
            if(_SafeStr_4570.requestAccept())
            {
               startConfirmCountdown();
            }
         }
         else if(_SafeStr_4570.state == 3)
         {
            _SafeStr_4570.requestConfirm();
         }
      }
      
      public function updateAllUI() : void
      {
         updateUI();
         updateItemList(false);
         updateItemList(true);
         updateStateUI();
         updateOfferInfoUI();
      }
      
      public function updateUI() : void
      {
         Util.disableButton(acceptButton,!_SafeStr_4570.canAccept);
         var _loc1_:Boolean = _SafeStr_4570.isPayment();
         tradeTypeSplitter.assetUri = _loc1_ ? "inventory_trading_trading_arrow_icon" : "inventory_trading_trading_split_icon";
         if(_loc1_)
         {
            paymentLayoutImage.assetUri = "wired_chests_images_" + _SafeStr_4570.paymentLayoutType + "_payments";
         }
         wiredOfferings.visible = !_loc1_;
         wiredPaymentPlaceholder.visible = _loc1_;
      }
      
      public function tradeStateUpdated() : void
      {
         updateStateUI();
      }
      
      private function updateStateUI() : void
      {
         var _loc1_:String = _SafeStr_4570.tradeTypeLocalization.toLowerCase();
         if(_SafeStr_4570.state == 1 || _SafeStr_4570.state == 0)
         {
            lockIcon.assetUri = "inventory_trading_trading_unlocked_icon";
         }
         else
         {
            lockIcon.assetUri = "inventory_trading_trading_locked_icon";
         }
         if(_SafeStr_4570.state == 1)
         {
            infoText.text = _localization.getLocalizationWithParams("inventory.wired_trading.note.add_items","","type",_loc1_);
            acceptButton.caption = _localization.getLocalization("inventory.trading.accept");
         }
         else if(_SafeStr_4570.state == 2)
         {
            infoText.text = _localization.getLocalization("inventory.wired_trading.note.countdown");
            acceptButton.caption = "${inventory.trading.countdown}";
            acceptButton.disable();
         }
         else if(_SafeStr_4570.state == 3 || _SafeStr_4570.state == 4)
         {
            infoText.text = _localization.getLocalizationWithParams("inventory.wired_trading.note.verify","","type",_loc1_);
            acceptButton.caption = _localization.getLocalization("inventory.trading.confirm");
            if(_SafeStr_4570.state == 4)
            {
               acceptButton.disable();
            }
            else
            {
               acceptButton.enable();
            }
         }
      }
      
      private function updateSecondsLeftUI() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         var _loc3_:int = _SafeStr_4570.secondsLeft;
         if(_loc3_ >= 0 && _loc3_ < 120)
         {
            secondsLeftText.visible = true;
            _loc2_ = _loc3_ / 60;
            _loc1_ = _loc3_ - _loc2_ * 60;
            secondsLeftText.text = _localization.getLocalizationWithParams("inventory.wired_trading.seconds_left","","seconds",_loc1_ < 10 ? "0" + _loc1_ : _loc1_,"minutes",_loc2_);
         }
         else
         {
            secondsLeftText.visible = false;
         }
      }
      
      public function startConfirmCountdown() : void
      {
         if(_SafeStr_4902 == null)
         {
            _SafeStr_4902 = new Timer(1000,3);
            _SafeStr_4902.addEventListener("timer",timerEventHandler);
         }
         _SafeStr_4902.reset();
         _SafeStr_4902.repeatCount = 3;
         _SafeStr_4902.start();
         _windowManager.registerLocalizationParameter("inventory.trading.countdown","counter","3");
      }
      
      private function timerEventHandler(param1:TimerEvent) : void
      {
         _windowManager.registerLocalizationParameter("inventory.trading.countdown","counter",String(3 - _SafeStr_4902.currentCount));
         if(_SafeStr_4902.currentCount == 3)
         {
            _SafeStr_4570.confirmCountdownReady();
            _SafeStr_4902.reset();
            acceptButton.enable();
         }
      }
      
      public function startSecondsLeftTimer() : void
      {
         if(_SafeStr_5313 == null)
         {
            _SafeStr_5313 = new Timer(1000);
            _SafeStr_5313.addEventListener("timer",onSecondsLeftTimer);
         }
         _SafeStr_5313.reset();
         _SafeStr_5313.start();
         updateSecondsLeftUI();
      }
      
      public function stopSecondsLeftTimer() : void
      {
         if(_SafeStr_5313)
         {
            _SafeStr_5313.stop();
         }
      }
      
      private function onSecondsLeftTimer(param1:TimerEvent) : void
      {
         updateSecondsLeftUI();
         if(_SafeStr_4570.secondsLeft <= 0)
         {
            stopSecondsLeftTimer();
         }
      }
      
      public function updateItemList(param1:Boolean) : void
      {
         var _loc3_:_SafeCls_481 = param1 ? _SafeStr_4570.ownUserItems : _SafeStr_4570.wiredItems;
         var _loc2_:IItemGridWindow = param1 ? yourItemGrid : wiredItemGrid;
         TradingView.updateItemsGrid(_loc2_,_loc3_);
         updateOfferInfoUI();
      }
      
      public function updateOfferInfoUI() : void
      {
         yourItemCountText.text = _localization.getLocalizationWithParams("inventory.trading.info.itemcount","","value",_SafeStr_4570.ownUserNumItems);
         wiredItemCountText.text = _localization.getLocalizationWithParams("inventory.trading.info.itemcount","","value",_SafeStr_4570.wiredNumItems);
         yourCreditCountText.text = _localization.getLocalizationWithParams("inventory.trading.info.creditvalue","","value",_SafeStr_4570.ownUserNumCredits);
         wiredCreditCountText.text = _localization.getLocalizationWithParams("inventory.trading.info.creditvalue","","value",_SafeStr_4570.wiredNumCredits);
      }
      
      private function ownThumbEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         TradingView.thumbEventProc(param1,param2,true,_SafeStr_4570,_SafeStr_4570.ownUserItems,null,_SafeStr_4570.wiredItems,null,_SafeStr_6090,_localization);
      }
      
      private function othersThumbEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         TradingView.thumbEventProc(param1,param2,false,_SafeStr_4570,_SafeStr_4570.ownUserItems,null,_SafeStr_4570.wiredItems,null,_SafeStr_6090,_localization);
      }
      
      public function alertTradeCancelled(param1:int) : void
      {
         if(param1 == WiredTradingModel._SafeStr_10342)
         {
            return;
         }
         var _loc3_:String = _localization.getLocalization("wired_transactions.notification.fail.popup.title");
         var _loc2_:String = _localization.getLocalizationWithParams("wired_transactions.notification.fail","","reason",_localization.getLocalization("wired_transactions.notification.fail." + param1));
         _windowManager.alert(_loc3_,_loc2_,0,null);
      }
      
      public function getWindowContainer() : _SafeCls_1828
      {
         return _window;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_4902)
         {
            _SafeStr_4902.removeEventListener("timer",timerEventHandler);
            _SafeStr_4902.stop();
            _SafeStr_4902 = null;
         }
         if(_SafeStr_5313)
         {
            _SafeStr_5313.removeEventListener("timer",onSecondsLeftTimer);
            _SafeStr_5313.stop();
            _SafeStr_5313 = null;
         }
         _window.dispose();
         _window = null;
         _SafeStr_4570 = null;
         _windowManager = null;
         _localization = null;
         _roomEngine = null;
         _SafeStr_5517 = null;
         _soundManager = null;
         _SafeStr_6090.dispose();
         _SafeStr_6090 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get infoText() : ITextWindow
      {
         return _window.findChildByName("info_text") as ITextWindow;
      }
      
      public function get tradeTypeSplitter() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("trade_type_splitter") as IStaticBitmapWrapperWindow;
      }
      
      public function get lockIcon() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("lock_0") as IStaticBitmapWrapperWindow;
      }
      
      public function get acceptButton() : _SafeCls_2013
      {
         return _window.findChildByName("button_accept") as _SafeCls_2013;
      }
      
      public function get cancelButton() : _SafeCls_2013
      {
         return _window.findChildByName("button_cancel") as _SafeCls_2013;
      }
      
      public function get requirementsButton() : IRegionWindow
      {
         return _window.findChildByName("requirements_button") as IRegionWindow;
      }
      
      public function get yourItemGrid() : IItemGridWindow
      {
         return _window.findChildByName("item_grid_0") as IItemGridWindow;
      }
      
      public function yourItemGridBorder(param1:int) : _SafeCls_2254
      {
         return yourItemGrid.getChildByID(param1) as _SafeCls_2254;
      }
      
      public function get yourItemCountText() : ITextWindow
      {
         return _window.findChildByName("content_text_1_a") as ITextWindow;
      }
      
      public function get yourCreditCountText() : ITextWindow
      {
         return _window.findChildByName("content_text_1_b") as ITextWindow;
      }
      
      public function get wiredOfferings() : _SafeCls_1828
      {
         return _window.findChildByName("offers_1") as _SafeCls_1828;
      }
      
      public function get wiredPaymentPlaceholder() : _SafeCls_1828
      {
         return _window.findChildByName("offers_1_payment_placeholder") as _SafeCls_1828;
      }
      
      public function get paymentLayoutImage() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("payment_layout_image") as IStaticBitmapWrapperWindow;
      }
      
      public function get wiredItemGrid() : IItemGridWindow
      {
         return _window.findChildByName("item_grid_1") as IItemGridWindow;
      }
      
      public function wiredItemGridBorder(param1:int) : _SafeCls_2254
      {
         return wiredItemGrid.getChildByID(param1) as _SafeCls_2254;
      }
      
      public function get wiredItemCountText() : ITextWindow
      {
         return _window.findChildByName("content_text_2_a") as ITextWindow;
      }
      
      public function get wiredCreditCountText() : ITextWindow
      {
         return _window.findChildByName("content_text_2_b") as ITextWindow;
      }
      
      public function get secondsLeftText() : ITextWindow
      {
         return _window.findChildByName("seconds_left_text") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_95 = "_-MK"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_5313 = "_-ld"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_6090 = "_-Q2n"
 * @identifier _SafeStr_10342 = "_-bm"
 */
