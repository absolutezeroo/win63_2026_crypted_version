package com.sulake.habbo.catalog.collectibles
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.catalog.collectibles.renderer.model.BaseItemWrapper;
   import com.sulake.habbo.catalog.collectibles.util._SafeCls_2814;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets._SafeCls_2029;
   
   public class CollectiblesRewardBoxView implements _SafeCls_47, _SafeCls_64
   {
      
      public static var BG_STAR_ROTATE_SPEED:Number = 20;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_4593:CollectiblesController;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_6510:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_7886:Array = [];
      
      public function CollectiblesRewardBoxView(param1:CollectiblesController, param2:_SafeCls_63)
      {
         super();
         _SafeStr_4593 = param1;
         _windowManager = param2;
         _window = param2.buildFromXML(XML(_SafeStr_4593.assets.getAssetByName("collectible_reward_xml").content),2) as _SafeCls_1828;
         _SafeStr_6510 = rotatingStar;
         _SafeStr_4593.registerUpdateReceiver(this,1);
         if(closeButton != null)
         {
            closeButton.addEventListener("WME_CLICK",onWindowCloseRequested);
         }
         if(okButton != null)
         {
            okButton.addEventListener("WME_CLICK",onWindowCloseRequested);
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_4593.removeUpdateReceiver(this);
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return false;
      }
      
      private function onWindowCloseRequested(param1:_SafeCls_1884) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         showNextRewardOrClose();
      }
      
      private function hideWindow() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(_windowManager != null && _window != null && _window.parent != null)
         {
            _loc1_ = _windowManager.getDesktop(2);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_window);
            }
         }
      }
      
      public function showReward(param1:BaseItemWrapper, param2:Boolean) : void
      {
         var _loc3_:_SafeCls_1829 = null;
         if(param1.baseItem == null)
         {
            return;
         }
         _SafeStr_7886.push(param1);
         if(_windowManager != null && _window != null && _window.parent == null)
         {
            _loc3_ = _windowManager.getDesktop(2);
            if(_loc3_ != null)
            {
               _loc3_.addChild(_window);
            }
            showNextRewardOrClose();
         }
         else if(param2)
         {
            showNextRewardOrClose();
         }
      }
      
      private function showNextRewardOrClose() : void
      {
         var _loc1_:BaseItemWrapper = null;
         if(_SafeStr_7886.length > 0)
         {
            _loc1_ = _SafeStr_7886.shift();
            populateRewardItem(_loc1_);
         }
         else
         {
            hideWindow();
         }
      }
      
      private function populateRewardItem(param1:BaseItemWrapper) : void
      {
         productImage.productInfo = param1;
         setWindowColors(param1.baseItem.rarity);
         productNameText.caption = _SafeStr_4593.getProductName(param1);
         rarityText.text = param1.baseItem.rarity.toUpperCase();
      }
      
      private function setWindowColors(param1:String) : void
      {
         var _loc2_:uint = _SafeCls_2814.getRarityColor(param1);
         _window.color = _loc2_;
         background.color = _loc2_;
      }
      
      private function get background() : _SafeCls_1728
      {
         return _window.findChildByName("background") as _SafeCls_1728;
      }
      
      private function get productImage() : _SafeCls_2029
      {
         var _loc1_:_SafeCls_2270 = _window.findChildByName("product_image") as _SafeCls_2270;
         return _loc1_.widget as _SafeCls_2029;
      }
      
      private function get productNameText() : ITextWindow
      {
         return _window.findChildByName("product_name") as ITextWindow;
      }
      
      private function get closeButton() : _SafeCls_1728
      {
         return _window.findChildByName("header_button_close") as _SafeCls_1728;
      }
      
      private function get okButton() : _SafeCls_2013
      {
         return _window.findChildByName("ok_button") as _SafeCls_2013;
      }
      
      private function get rotatingStar() : IStaticBitmapWrapperWindow
      {
         return _window.findChildByName("rotating_star") as IStaticBitmapWrapperWindow;
      }
      
      private function get rarityText() : ITextWindow
      {
         return _window.findChildByName("rarity_text") as ITextWindow;
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:Number = BG_STAR_ROTATE_SPEED * (param1 / 1000);
         _SafeStr_6510.rotation += _loc2_;
         _SafeStr_6510.rotation %= 360;
         _SafeStr_6510.invalidate();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2029 = "_-US"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2814 = "_-jI"
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_6510 = "_-qH"
 * @identifier _SafeStr_7886 = "_-d1J"
 */
