package com.sulake.habbo.roomevents.wired_trading.chests.settings
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.roomevents.wired_trading.chests.WiredChestController;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class WiredChestWiredUpdateConfirmationView implements _SafeCls_47, _SafeCls_1739
   {
      
      private var _disposed:Boolean;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5527:ChestSettingsUI;
      
      private var _windowManager:_SafeCls_63;
      
      private var _chestId:int;
      
      private var _chestType:int;
      
      private var _chestItemType:int;
      
      private var _SafeStr_9541:Boolean;
      
      public function WiredChestWiredUpdateConfirmationView(param1:ChestSettingsUI)
      {
         super();
         _SafeStr_5527 = param1;
         _windowManager = param1.chestController.windowManager;
         _window = _windowManager.buildFromXML(XML(param1.chestController.assets.getAssetByName("chest_wired_upgrade_xml").content),1) as _SafeCls_1828;
         _window.enableLookupCache();
         closeButton.addEventListener("WME_CLICK",onWindowClose);
         cancelButton.addEventListener("WME_CLICK",onWindowClose);
         buyButton.addEventListener("WME_CLICK",onBuyClicked);
      }
      
      private function onBuyClicked(param1:WindowMouseEvent) : void
      {
         buyButton.disable();
         _SafeStr_5527.confirmUpgrade();
      }
      
      public function initialize(param1:int, param2:int, param3:int, param4:Boolean) : void
      {
         _chestId = param1;
         _chestType = param2;
         _chestItemType = param3;
         _SafeStr_9541 = param4;
         updateUI();
      }
      
      private function updateUI() : void
      {
         buyButton.enable();
         cancelButton.enable();
         var _loc1_:WiredChestController = _SafeStr_5527.chestController;
         var _loc3_:_SafeCls_2163 = _loc1_.roomEngine.getFurnitureImage(_chestItemType,new Vector3d(90,0,0),64,this);
         if(_loc3_.data)
         {
            showChestPreview(_loc3_.data);
         }
         var _loc2_:String = null;
         if(_SafeStr_9541)
         {
            _loc2_ = "wiredchests.upgrade.wired.error.reason.rookie_chest";
         }
         errorText.visible = _loc2_ != null;
         if(_loc2_ != null)
         {
            buyButton.disable();
            errorText.text = _loc1_.localization.getLocalizationWithParams("wiredchests.upgrade.wired.error","","reason",_loc1_.localization.getLocalization(_loc2_));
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
      
      public function hide() : void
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
         hide();
         _window.dispose();
         _window = null;
         _windowManager = null;
         _SafeStr_5527 = null;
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
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeStr_5527 = "_-iW"
 * @identifier _SafeStr_9541 = "_-m1S"
 */
