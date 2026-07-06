package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   
   public class SimplePriceCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_5454:_SafeCls_1728;
      
      public function SimplePriceCatalogWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         return true;
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         _SafeStr_5454 = _catalog.utils.showPriceOnProduct(param1.offer,_window as _SafeCls_1828,_SafeStr_5454,_window.findChildByName("fake_productimage"),0,true,0);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_5454 = "_-n9"
 */
