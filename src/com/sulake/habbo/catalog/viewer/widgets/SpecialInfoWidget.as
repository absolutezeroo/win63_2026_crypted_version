package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   
   public class SpecialInfoWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      public function SpecialInfoWidget(param1:_SafeCls_1828)
      {
         super(param1);
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("specialInfoWidget");
         _window.findChildByName("ctlg_special_txt").caption = "";
         events.addEventListener("SELECT_PRODUCT",onPreviewProduct);
         return true;
      }
      
      private function onPreviewProduct(param1:SelectProductEvent) : void
      {
         if(param1 == null)
         {
            return;
         }
         _window.visible = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2805 = "_-U0"
 */
