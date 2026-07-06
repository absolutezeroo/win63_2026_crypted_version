package com.sulake.habbo.ui.widget.crafting.renderer
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import com.sulake.habbo.ui.widget.crafting.utils.CraftingFurnitureItem;
   
   public class CraftingRecipeItemRenderer extends FurniThumbnailRendererBase
   {
      
      public function CraftingRecipeItemRenderer(param1:CraftingFurnitureItem, param2:_SafeCls_1828, param3:CraftingWidget)
      {
         super(param1,param2,param3);
         hideItemCount();
      }
      
      override protected function onTriggered() : void
      {
         if(!_SafeStr_4549 || !content || _SafeStr_4549.craftingInProgress)
         {
            return;
         }
         _SafeStr_4549.showCraftableProduct(content);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4549 = "_-1m"
 */
