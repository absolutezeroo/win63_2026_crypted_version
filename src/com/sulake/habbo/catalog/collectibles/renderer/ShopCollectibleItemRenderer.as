package com.sulake.habbo.catalog.collectibles.renderer
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.collectibles.CollectiblesController;
   import com.sulake.habbo.catalog.collectibles.renderer.model.BaseItemWrapper;
   import com.sulake.habbo.catalog.collectibles.tabs.ShopTab;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_2582;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_3898;
   
   public class ShopCollectibleItemRenderer extends AbstractCollectibleItemRenderer
   {
      
      protected var _SafeStr_9301:ShopTab;
      
      protected var _offer:_SafeCls_3898;
      
      public function ShopCollectibleItemRenderer(param1:CollectiblesController, param2:_SafeCls_3898, param3:_SafeCls_1828, param4:ShopTab)
      {
         _SafeStr_9301 = param4;
         _offer = param2;
         super(param1,new BaseItemWrapper(param2.productInfo),param3);
      }
      
      override protected function onClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_9301.selectItem(this);
      }
      
      override public function updateVisuals() : void
      {
         amountText.caption = _offer.emeraldPrice.toString();
      }
      
      public function get item() : _SafeCls_2582
      {
         return (renderableItem as BaseItemWrapper).baseItem;
      }
      
      public function get offer() : _SafeCls_3898
      {
         return _offer;
      }
      
      override protected function get borderOutline() : _SafeCls_2254
      {
         return container.findChildByName("border_outline") as _SafeCls_2254;
      }
      
      override protected function get borderBackground() : _SafeCls_2254
      {
         return container.findChildByName("border_background") as _SafeCls_2254;
      }
      
      override protected function get amountText() : ITextWindow
      {
         return container.findChildByName("number") as ITextWindow;
      }
      
      override protected function get amountTextBorder() : _SafeCls_2254
      {
         return container.findChildByName("text_border") as _SafeCls_2254;
      }
      
      private function get checkmarkIcon() : IStaticBitmapWrapperWindow
      {
         return container.findChildByName("checkmark_icon") as IStaticBitmapWrapperWindow;
      }
      
      override protected function get bitmapWindow() : _SafeCls_2133
      {
         return container.findChildByTag("BITMAP") as _SafeCls_2133;
      }
      
      override protected function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return container.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
      }
      
      override protected function get badgeImageWindow() : _SafeCls_2270
      {
         return container.findChildByName("badge_image_widget") as _SafeCls_2270;
      }
      
      override protected function get petImageWindow() : _SafeCls_2270
      {
         return container.findChildByName("pet_image_widget") as _SafeCls_2270;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2582 = "_-82s"
 * @identifier _SafeCls_3898 = "_-F18"
 * @identifier _SafeStr_9301 = "_-Gw"
 */
