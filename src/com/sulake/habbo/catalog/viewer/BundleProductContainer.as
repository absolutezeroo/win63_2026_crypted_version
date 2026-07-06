package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import flash.display.BitmapData;
   
   public class BundleProductContainer extends ProductContainer implements IItemGrid
   {
      
      private var _SafeStr_6788:BitmapData;
      
      public function BundleProductContainer(param1:_SafeCls_1800, param2:Vector.<_SafeCls_1970>, param3:HabboCatalog)
      {
         super(param1,param2,param3);
         var _loc4_:BitmapDataAsset = param3.assets.getAssetByName("ctlg_pic_deal_icon_narrow") as BitmapDataAsset;
         if(_loc4_ != null)
         {
            _SafeStr_6788 = _loc4_.content as BitmapData;
         }
         else
         {
            _SafeStr_6788 = new BitmapData(1,1,true,16777215);
         }
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_6788 = null;
         super.dispose();
      }
      
      override public function initProductIcon(param1:IRoomEngine, param2:IStuffData = null) : void
      {
         setIconImage(_SafeStr_6788.clone(),true);
      }
      
      public function populateItemGrid(param1:IItemGridWindow, param2:XML) : void
      {
         var _loc7_:_SafeCls_1828 = null;
         var _loc3_:_SafeCls_1728 = null;
         var _loc6_:BitmapData = null;
         var _loc4_:_SafeCls_1828 = catalog.windowManager.buildFromXML(param2) as _SafeCls_1828;
         for each(var _loc5_ in offer.productContainer.products)
         {
            if(_loc5_.productType != "b")
            {
               _loc7_ = _loc4_.clone() as _SafeCls_1828;
               _loc3_ = _loc7_.findChildByName("clubLevelIcon");
               if(_loc3_ != null)
               {
                  _loc3_.visible = false;
               }
               param1.addGridItem(_loc7_);
               _loc5_.view = _loc7_;
               _loc6_ = _loc5_.initIcon(this);
               if(_loc6_ != null)
               {
                  _loc6_.dispose();
               }
               _loc5_.grid = this;
            }
         }
      }
      
      public function setBundleCounter(param1:int) : void
      {
         var _loc2_:_SafeCls_1728 = _SafeStr_4550.findChildByName("bundleCounter") as ITextWindow;
         if(_loc2_ != null)
         {
            _loc2_.caption = param1.toString();
         }
      }
      
      public function select(param1:_SafeCls_2160, param2:Boolean) : void
      {
         _SafeCls_51.log("Product Bundle, select item: " + param1);
      }
      
      public function startDragAndDrop(param1:_SafeCls_2160) : Boolean
      {
         return false;
      }
      
      override public function set view(param1:_SafeCls_1828) : void
      {
         super.view = param1;
         setBundleCounter(999);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2160 = "_-M2t"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_6788 = "_-Bf"
 */
