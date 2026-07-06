package com.sulake.habbo.ui.widget.crafting.renderer
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.ui.widget.crafting.CraftingWidget;
   import com.sulake.habbo.ui.widget.crafting.utils.CraftingFurnitureItem;
   
   public class CraftingMixerItemRenderer extends FurniThumbnailRendererBase
   {
      
      private var _SafeStr_6923:int;
      
      public function CraftingMixerItemRenderer(param1:CraftingFurnitureItem, param2:_SafeCls_1828, param3:CraftingWidget)
      {
         super(param1,param2,param3);
      }
      
      override protected function onTriggered() : void
      {
         if(!_SafeStr_4549 || _SafeStr_4549.craftingInProgress || _SafeStr_4549.inventoryDirty)
         {
            return;
         }
         if(_SafeStr_6923 == 0)
         {
            _SafeStr_4549.setInfoState(9,furnitureData);
            return;
         }
         if(_SafeStr_4549.inSecretRecipeMode)
         {
            _SafeStr_4549.mixerCtrl.removeListItem(this);
         }
      }
      
      public function returnItemToInventory() : void
      {
         if(_SafeStr_6923 != 0)
         {
            _SafeStr_4556.returnItemToInventory(_SafeStr_6923);
         }
         this.dispose();
      }
      
      override public function updateItemCount() : void
      {
         updateBitmapBlend(_SafeStr_6923 != 0);
      }
      
      public function get inventoryId() : int
      {
         return _SafeStr_6923;
      }
      
      public function set inventoryId(param1:int) : void
      {
         _SafeStr_6923 = param1;
         updateItemCount();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_4556 = "_-Y2w"
 * @identifier _SafeStr_6923 = "_-516"
 */
