package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.TextInputEvent;
   
   public class TextInputCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private var _SafeStr_7412:ITextFieldWindow;
      
      public function TextInputCatalogWidget(param1:_SafeCls_1828)
      {
         super(param1);
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         _SafeStr_7412 = _window.findChildByName("input_text") as ITextFieldWindow;
         if(_SafeStr_7412 != null)
         {
            _SafeStr_7412.addEventListener("WKE_KEY_UP",onKey);
         }
         return true;
      }
      
      private function onKey(param1:WindowKeyboardEvent) : void
      {
         if(_SafeStr_7412 == null)
         {
            return;
         }
         events.dispatchEvent(new TextInputEvent(_SafeStr_7412.text));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_7412 = "_-Up"
 */
