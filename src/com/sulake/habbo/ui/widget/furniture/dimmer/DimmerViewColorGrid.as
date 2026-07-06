package com.sulake.habbo.ui.widget.furniture.dimmer
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   
   public class DimmerViewColorGrid
   {
      
      private var _SafeStr_5509:IItemGridWindow;
      
      private var _SafeStr_4550:DimmerView;
      
      private var _colorCellXML:XML;
      
      private var _colorCellFrame:BitmapData;
      
      private var _SafeStr_6888:BitmapData;
      
      private var _SafeStr_6296:BitmapData;
      
      private var _SafeStr_4790:_SafeCls_1828;
      
      public function DimmerViewColorGrid(param1:DimmerView, param2:IItemGridWindow, param3:_SafeCls_63, param4:_SafeCls_76)
      {
         super();
         _SafeStr_4550 = param1;
         _SafeStr_5509 = param2;
         storeAssets(param4);
         populate(param3);
      }
      
      public function dispose() : void
      {
         _SafeStr_4550 = null;
         _SafeStr_5509 = null;
         _colorCellXML = null;
         _colorCellFrame = null;
         _SafeStr_6888 = null;
         _SafeStr_6296 = null;
      }
      
      public function setSelectedColorIndex(param1:int) : void
      {
         if(_SafeStr_5509 == null)
         {
            return;
         }
         if(param1 < 0 || param1 >= _SafeStr_5509.numGridItems)
         {
            return;
         }
         select(_SafeStr_5509.getGridItemAt(param1) as _SafeCls_1828);
      }
      
      private function populate(param1:_SafeCls_63) : void
      {
         if(_SafeStr_4550 == null || _SafeStr_5509 == null)
         {
            return;
         }
         populateColourGrid(param1);
      }
      
      private function select(param1:_SafeCls_1828) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         if(_SafeStr_4790 != null)
         {
            _loc2_ = _SafeStr_4790.getChildByName("chosen");
            if(_loc2_ != null)
            {
               _loc2_.visible = false;
            }
         }
         _SafeStr_4790 = param1;
         _loc2_ = _SafeStr_4790.getChildByName("chosen");
         if(_loc2_ != null)
         {
            _loc2_.visible = true;
         }
      }
      
      private function populateColourGrid(param1:_SafeCls_63) : void
      {
         var _loc4_:_SafeCls_1828 = null;
         var _loc8_:_SafeCls_2133 = null;
         var _loc14_:_SafeCls_2133 = null;
         var _loc11_:* = 0;
         var _loc3_:* = 0;
         var _loc2_:* = 0;
         var _loc7_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc5_:Number = NaN;
         var _loc13_:ColorTransform = null;
         var _loc6_:BitmapData = null;
         var _loc9_:_SafeCls_2133 = null;
         _SafeStr_5509.destroyGridItems();
         _SafeStr_4790 = null;
         for each(var _loc10_ in colors)
         {
            _loc4_ = param1.buildFromXML(_colorCellXML) as _SafeCls_1828;
            _loc4_.addEventListener("WME_CLICK",onClick);
            _loc4_.background = true;
            _loc4_.color = 4294967295;
            _loc4_.width = _colorCellFrame.width;
            _loc4_.height = _colorCellFrame.height;
            _SafeStr_5509.addGridItem(_loc4_);
            _loc8_ = _loc4_.findChildByTag("BG_BORDER") as _SafeCls_2133;
            if(_loc8_ != null)
            {
               _loc8_.bitmap = new BitmapData(_colorCellFrame.width,_colorCellFrame.height,true,0);
               _loc8_.bitmap.copyPixels(_colorCellFrame,_colorCellFrame.rect,new Point(0,0));
            }
            _loc14_ = _loc4_.findChildByTag("COLOR_IMAGE") as _SafeCls_2133;
            if(_loc14_ != null)
            {
               _loc14_.bitmap = new BitmapData(_SafeStr_6888.width,_SafeStr_6888.height,true,0);
               _loc11_ = uint(_loc10_ >> 16 & 0xFF);
               _loc3_ = uint(_loc10_ >> 8 & 0xFF);
               _loc2_ = uint(_loc10_ >> 0 & 0xFF);
               _loc7_ = _loc11_ / 255 * 1;
               _loc12_ = _loc3_ / 255 * 1;
               _loc5_ = _loc2_ / 255 * 1;
               _loc13_ = new ColorTransform(_loc7_,_loc12_,_loc5_);
               _loc6_ = _SafeStr_6888.clone();
               _loc6_.colorTransform(_loc6_.rect,_loc13_);
               _loc14_.bitmap.copyPixels(_loc6_,_loc6_.rect,new Point(0,0));
            }
            _loc9_ = _loc4_.findChildByTag("COLOR_CHOSEN") as _SafeCls_2133;
            if(_loc9_ != null)
            {
               _loc9_.bitmap = new BitmapData(_SafeStr_6296.width,_SafeStr_6296.height,true,16777215);
               _loc9_.bitmap.copyPixels(_SafeStr_6296,_SafeStr_6296.rect,new Point(0,0),null,null,true);
               _loc9_.visible = false;
            }
         }
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:int = _SafeStr_5509.getGridItemIndex(param1.target as _SafeCls_1728);
         setSelectedColorIndex(_loc2_);
         _SafeStr_4550.selectedColorIndex = _loc2_;
      }
      
      private function storeAssets(param1:_SafeCls_76) : void
      {
         var _loc2_:XmlAsset = null;
         var _loc3_:BitmapDataAsset = null;
         if(param1 == null)
         {
            return;
         }
         _loc2_ = XmlAsset(param1.getAssetByName("dimmer_color_chooser_cell"));
         _colorCellXML = XML(_loc2_.content);
         _loc3_ = BitmapDataAsset(param1.getAssetByName("dimmer_color_frame"));
         _colorCellFrame = BitmapData(_loc3_.content);
         _loc3_ = BitmapDataAsset(param1.getAssetByName("dimmer_color_button"));
         _SafeStr_6888 = BitmapData(_loc3_.content);
         _loc3_ = BitmapDataAsset(param1.getAssetByName("dimmer_color_selected"));
         _SafeStr_6296 = BitmapData(_loc3_.content);
      }
      
      private function get colors() : Array
      {
         if(_SafeStr_4550 == null)
         {
            return [];
         }
         return _SafeStr_4550.colors;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4790 = "_-r1V"
 * @identifier _SafeStr_5509 = "_-DC"
 * @identifier _SafeStr_6296 = "_-U1E"
 * @identifier _SafeStr_6888 = "_-F2z"
 */
