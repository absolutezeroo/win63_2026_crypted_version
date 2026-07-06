package com.sulake.habbo.ui.widget.crafting.controller
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   
   public class CraftingGridControllerBase
   {
      
      protected var _SafeStr_4549:CraftingWidget;
      
      public function CraftingGridControllerBase(param1:CraftingWidget)
      {
         super();
         _SafeStr_4549 = param1;
      }
      
      public function dispose() : void
      {
         _SafeStr_4549 = null;
      }
      
      public function get mainWindow() : _SafeCls_1828
      {
         return _SafeStr_4549.window;
      }
      
      public function getItemTemplate() : _SafeCls_1828
      {
         return _SafeStr_4549.itemTemplate;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4549 = "_-1m"
 */
