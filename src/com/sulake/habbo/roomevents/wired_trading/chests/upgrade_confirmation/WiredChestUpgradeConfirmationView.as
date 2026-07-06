package com.sulake.habbo.roomevents.wired_trading.chests.upgrade_confirmation
{
   import _SafePkg_2417._SafeCls_3807;
   import _SafePkg_2478._SafeCls_3245;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2308;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.purse._SafeCls_2006;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_trading.chests.WiredChestController;
   import com.sulake.habbo.roomevents.wired_trading.chests._SafeCls_4300;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class WiredChestUpgradeConfirmationView implements _SafeCls_47, _SafeCls_1739
   {
      
      private var _disposed:Boolean;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4593:WiredChestController;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_8590:_SafeCls_3245;
      
      private var _chestId:int;
      
      private var _chestType:int;
      
      private var _chestItemType:int;
      
      private var _SafeStr_7301:int;
      
      public function WiredChestUpgradeConfirmationView(param1:WiredChestController)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param1.windowManager;
         _window = _windowManager.buildFromXML(XML(param1.assets.getAssetByName("chest_upgrade_xml").content),1) as _SafeCls_1828;
         _window.enableLookupCache();
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         cancelButton.addEventListener("WME_CLICK",onWindowClose);
         buyButton.addEventListener("WME_CLICK",onBuyClicked);
         amountSelection.addEventListener("WE_SELECTED",onAmountSelected);
         _SafeStr_8590 = new _SafeCls_3245(onUpgradeChestResult);
         param1.addMessageEvent(_SafeStr_8590);
      }
      
      private function onUpgradeChestResult(param1:_SafeCls_3245) : void
      {
         var _loc2_:String = null;
         var _loc4_:String = null;
         var _loc3_:int = param1.getParser().resultCode;
         if(_loc3_ == 0)
         {
            _SafeStr_4593.roomEvents.notifications.addItem("${wiredchests.upgrade.result.success}","info");
         }
         else
         {
            _loc2_ = _SafeStr_4593.localization.getLocalization("wiredchests.upgrade.result.error." + _loc3_);
            _loc4_ = _SafeStr_4593.localization.getLocalizationWithParams("wiredchests.upgrade.result.error","","reason",_loc2_);
            _SafeStr_4593.roomEvents.notifications.addItem(_loc4_,"info");
         }
         hide();
      }
      
      private function onBuyClicked(param1:WindowMouseEvent) : void
      {
         buyButton.disable();
         _SafeStr_4593.send(new _SafeCls_3807(_chestId,amountSelection.selection + 1));
      }
      
      public function initialize(param1:int, param2:int, param3:int, param4:int) : void
      {
         _chestId = param1;
         _chestType = param2;
         _chestItemType = param3;
         _SafeStr_7301 = param4;
         initializeDropMenu();
         updateUI();
      }
      
      private function initializeDropMenu() : void
      {
         var _loc6_:String = _chestType == _SafeCls_4300.TYPE_COIN ? "coins" : "furni";
         var _loc3_:int = _SafeStr_4593.getInteger("wired." + _loc6_ + "_chest.max_upgrades",0);
         var _loc4_:Vector.<String> = new Vector.<String>();
         _loc4_.push("1");
         var _loc1_:int = 2;
         var _loc2_:int = _SafeStr_7301 + 2;
         while(_loc2_ <= _loc3_)
         {
            _loc4_.push(String(_loc1_));
            _loc1_ += 1;
            _loc2_ += 1;
         }
         amountSelection.populateWithVector(_loc4_);
         amountSelection.selection = 0;
         var _loc5_:Boolean = _SafeStr_7301 >= _loc3_;
         Util.disableSection(amountSelection,_loc5_);
      }
      
      private function onAmountSelected(param1:_SafeCls_1884) : void
      {
         updateUI();
      }
      
      private function updateUI() : void
      {
         var _loc7_:int = amountSelection.selection + 1;
         buyButton.enable();
         cancelButton.enable();
         var _loc11_:_SafeCls_2163 = _SafeStr_4593.roomEngine.getFurnitureImage(_chestItemType,new Vector3d(90,0,0),64,this);
         if(_loc11_.data)
         {
            showChestPreview(_loc11_.data);
         }
         var _loc8_:String = null;
         var _loc5_:String = _chestType == _SafeCls_4300.TYPE_COIN ? "coins" : "furni";
         var _loc4_:int = _SafeStr_4593.getInteger("wired." + _loc5_ + "_chest.initial_capacity",0);
         var _loc13_:int = _SafeStr_4593.getInteger("wired." + _loc5_ + "_chest.upgrade_capacity",0);
         var _loc3_:int = _SafeStr_4593.getInteger("wired." + _loc5_ + "_chest.max_upgrades",0);
         var _loc9_:int = _SafeStr_4593.getInteger("wired.chests.upgrade_cost_credits",999);
         var _loc6_:int = _SafeStr_4593.getInteger("wired.chests.upgrade_cost_diamonds",999);
         var _loc12_:Boolean = _SafeStr_7301 >= _loc3_;
         var _loc15_:_SafeCls_2006 = _SafeStr_4593.catalog.getPurse();
         var _loc14_:Boolean = _loc15_.credits < _loc9_ * _loc7_ || _loc15_.getActivityPointsForType(5) < _loc6_ * _loc7_;
         if(_loc12_)
         {
            _loc8_ = "wiredchests.upgrade.error.reason.at_capacity";
         }
         else if(_loc14_)
         {
            _loc8_ = "wiredchests.upgrade.error.reason.not_enough_currency";
         }
         var _loc10_:int = _loc4_ + _SafeStr_7301 * _loc13_;
         var _loc1_:int = _loc13_ * _loc7_;
         var _loc2_:int = _loc10_ + _loc1_;
         productNameText.text = _SafeStr_4593.localization.getLocalizationWithParams("wiredchests.upgrade.capacity.extra","","purchase_capacity",_loc1_);
         currentCapacityText.text = _SafeStr_4593.localization.getLocalizationWithParams("wiredchests.upgrade.capacity.current","","current_capacity",_loc10_);
         newCapacity.text = _SafeStr_4593.localization.getLocalizationWithParams("wiredchests.upgrade.capacity.new","","new_capacity",_loc2_);
         priceCreditsText.text = String(_loc9_ * _loc7_);
         priceDiamondsText.text = String(_loc6_ * _loc7_);
         priceCreditsText.visible = _loc9_ != 0;
         priceDiamondsText.visible = _loc6_ != 0;
         pricePlusText.visible = _loc9_ != 0 && _loc6_ != 0;
         errorText.visible = _loc8_ != null;
         if(_loc8_ != null)
         {
            buyButton.disable();
            errorText.text = _SafeStr_4593.localization.getLocalizationWithParams("wiredchests.upgrade.error","","reason",_SafeStr_4593.localization.getLocalization(_loc8_));
         }
      }
      
      private function showChestPreview(param1:BitmapData) : void
      {
         productImage.bitmap = param1;
      }
      
      public function show() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_windowManager != null && _window != null && _window.parent == null)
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
      
      private function hide() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      private function onWindowClose(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hide();
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         showChestPreview(param2);
      }
      
      public function imageFailed(param1:int) : void
      {
         showChestPreview(null);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(!_SafeStr_4593.disposed)
         {
            _SafeStr_4593.removeMessageEvent(_SafeStr_8590);
         }
         hide();
         _window.dispose();
         _window = null;
         _windowManager = null;
         _SafeStr_4593 = null;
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
      
      public function get productImage() : _SafeCls_2133
      {
         return _window.findChildByName("product_image") as _SafeCls_2133;
      }
      
      public function get productNameText() : ITextWindow
      {
         return _window.findChildByName("product_name") as ITextWindow;
      }
      
      public function get currentCapacityText() : ITextWindow
      {
         return _window.findChildByName("current_capacity") as ITextWindow;
      }
      
      public function get newCapacity() : ITextWindow
      {
         return _window.findChildByName("new_capacity") as ITextWindow;
      }
      
      public function get amountSelection() : _SafeCls_2308
      {
         return _window.findChildByName("amount_selection_dropmenu") as _SafeCls_2308;
      }
      
      public function get priceCreditsText() : ITextWindow
      {
         return _window.findChildByName("price_credits") as ITextWindow;
      }
      
      public function get pricePlusText() : ITextWindow
      {
         return _window.findChildByName("plus") as ITextWindow;
      }
      
      public function get priceDiamondsText() : ITextWindow
      {
         return _window.findChildByName("price_diamonds") as ITextWindow;
      }
      
      public function get errorText() : ITextWindow
      {
         return _window.findChildByName("error_text") as ITextWindow;
      }
      
      public function get cancelButton() : _SafeCls_2013
      {
         return _window.findChildByName("cancel_button") as _SafeCls_2013;
      }
      
      public function get buyButton() : _SafeCls_2013
      {
         return _window.findChildByName("buy_button") as _SafeCls_2013;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2006 = "_-G6"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2308 = "_-Q1V"
 * @identifier _SafeCls_3245 = "_-o2"
 * @identifier _SafeCls_3807 = "_-cD"
 * @identifier _SafeCls_4300 = "_-31T"
 * @identifier _SafePkg_2417 = "_-I2R"
 * @identifier _SafePkg_2478 = "_-V1N"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_7301 = "_-i1i"
 * @identifier _SafeStr_8590 = "_-x"
 */
