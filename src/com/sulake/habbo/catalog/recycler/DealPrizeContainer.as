package com.sulake.habbo.catalog.recycler
{
   import _SafePkg_2005.PrizeMessageSubProduct;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class DealPrizeContainer extends PrizeContainer
   {
      
      private var _SafeStr_8474:Array;
      
      private var _SafeStr_8702:Array;
      
      private var _catalog:HabboCatalog;
      
      private var _gridItemLayout:XML;
      
      private var _SafeStr_6788:BitmapData;
      
      public function DealPrizeContainer(param1:Array, param2:int, param3:HabboCatalog)
      {
         var _loc6_:int = 0;
         var _loc4_:PrizeMessageSubProduct = null;
         var _loc7_:_SafeCls_2302 = null;
         _SafeStr_8702 = [];
         _catalog = param3;
         _SafeStr_8474 = param1;
         while(_loc6_ < param1.length)
         {
            _loc4_ = param1[_loc6_];
            _loc7_ = param3.getFurnitureData(_loc4_.productItemTypeId,_loc4_.productItemType);
            _SafeStr_8702.push(_loc7_);
            _loc6_++;
         }
         var _loc8_:XmlAsset = param3.assets.getAssetByName("gridItem") as XmlAsset;
         _gridItemLayout = _loc8_.content as XML;
         var _loc5_:BitmapDataAsset = param3.assets.getAssetByName("ctlg_pic_deal_icon_narrow") as BitmapDataAsset;
         _SafeStr_6788 = BitmapData(_loc5_.content);
         super("deal",-1,null,param2,param3);
      }
      
      override public function setIcon(param1:IRoomEngine) : void
      {
         var _loc2_:_SafeCls_2133 = _SafeCls_2133(view.findChildByName("image"));
         _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height,true,0);
         _loc2_.bitmap.copyPixels(_SafeStr_6788,_SafeStr_6788.rect,new Point((_loc2_.width - _SafeStr_6788.width) / 2,(_loc2_.height - _SafeStr_6788.height) / 2));
         ITextWindow(view.findChildByName("bundleCounter")).text = _SafeStr_8474.length.toString();
      }
      
      override public function get title() : String
      {
         return "";
      }
      
      public function get subProducts() : Array
      {
         return _SafeStr_8474;
      }
      
      public function get furnitureDatas() : Array
      {
         return _SafeStr_8702;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafePkg_2005 = "_-M2P"
 * @identifier _SafeStr_6788 = "_-Bf"
 * @identifier _SafeStr_8474 = "_-Y2m"
 * @identifier _SafeStr_8702 = "_-4n"
 */
