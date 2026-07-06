package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.window.widgets.ILimitedItemGridOverlayWidget;
   import flash.display.BitmapData;
   
   public class SingleProductContainer extends ProductContainer
   {
      
      public function SingleProductContainer(param1:_SafeCls_1800, param2:Vector.<_SafeCls_1970>, param3:HabboCatalog)
      {
         super(param1,param2,param3);
      }
      
      override public function initProductIcon(param1:IRoomEngine, param2:IStuffData = null) : void
      {
         var _loc3_:_SafeCls_1970 = firstProduct;
         var _loc4_:BitmapData = _loc3_.initIcon(this,this,this,offer as _SafeCls_1800,targetIcon,param2,onPreviewImageReady);
         this.setIconImage(_loc4_,true);
      }
      
      public function enableLimitedItemLayout() : void
      {
         _SafeStr_4550.findChildByName("unique_item_background_bitmap").visible = true;
         var _loc1_:_SafeCls_2270 = _SafeCls_2270(_SafeStr_4550.findChildByName("unique_item_overlay_container"));
         var _loc2_:ILimitedItemGridOverlayWidget = ILimitedItemGridOverlayWidget(_loc1_.widget);
         _loc1_.visible = true;
         _loc2_.serialNumber = firstProduct.uniqueLimitedItemSeriesSize;
         _loc2_.animated = true;
         if(firstProduct.uniqueLimitedItemsLeft == 0)
         {
            _SafeStr_4550.findChildByName("unique_item_sold_out_bitmap").visible = true;
         }
         else
         {
            _SafeStr_4550.findChildByName("unique_item_sold_out_bitmap").visible = false;
         }
      }
      
      private function onPreviewImageReady(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = null;
         if(!disposed && offer.page.viewer.catalog != null)
         {
            _loc2_ = param1.target as AssetLoaderStruct;
            if(_loc2_ != null)
            {
               catalog.setImageFromAsset(targetIcon,_loc2_.assetName,null);
            }
         }
      }
      
      override public function set view(param1:_SafeCls_1828) : void
      {
         super.view = param1;
         if(offer.product.isUniqueLimitedItem)
         {
            (offer.productContainer as SingleProductContainer).enableLimitedItemLayout();
         }
      }
      
      override protected function get useWideView() : Boolean
      {
         return offer.isSingleChatStyle;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeStr_4550 = "_-X1r"
 */
