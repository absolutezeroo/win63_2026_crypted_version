package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetColourIndexEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetColoursEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetMultiColoursEvent;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class ColourGridCatalogWidget extends CatalogWidget implements _SafeCls_2805
   {
      
      private var _colours:Array;
      
      private var _colourGrid:IItemGridWindow;
      
      private var _colourChooserLayout:XML;
      
      private var _SafeStr_5862:BitmapData;
      
      private var _SafeStr_6256:BitmapData;
      
      private var _colourChosen:BitmapData;
      
      private var _SafeStr_4790:_SafeCls_1828;
      
      private var _SafeStr_9956:String = "";
      
      private var _colourGridCache:Dictionary = new Dictionary();
      
      public function ColourGridCatalogWidget(param1:_SafeCls_1828)
      {
         super(param1);
      }
      
      override public function dispose() : void
      {
         if(!_colourGrid.disposed)
         {
            _colourGrid.destroyGridItems();
            _colourGrid.dispose();
         }
         _colourGrid = null;
         _colourChooserLayout = null;
         _SafeStr_4790 = null;
         events.removeEventListener("COLOUR_ARRAY",onAvailableColours);
         events.removeEventListener("MULTI_COLOUR_ARRAY",onAvailableMultiColours);
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("colourGridWidget");
         var _loc2_:Boolean = _window.tags.indexOf("FIXED") > -1;
         if(!_loc2_)
         {
            _window.getChildAt(0).width = _window.width;
            _window.getChildAt(0).height = _window.height;
         }
         _colourGrid = _window.findChildByName("colourGrid") as IItemGridWindow;
         _colourGrid.width = window.width - 6;
         _colourGrid.height = window.height - 6;
         var _loc1_:XmlAsset = page.viewer.catalog.assets.getAssetByName("color_chooser_cell") as XmlAsset;
         _colourChooserLayout = _loc1_.content as XML;
         events.addEventListener("COLOUR_ARRAY",onAvailableColours);
         events.addEventListener("MULTI_COLOUR_ARRAY",onAvailableMultiColours);
         return true;
      }
      
      private function onAvailableColours(param1:CatalogWidgetColoursEvent) : void
      {
         _colours = [];
         for each(var _loc4_ in param1.colours)
         {
            _colours.push([_loc4_]);
         }
         var _loc5_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName(param1.backgroundAssetName) as BitmapDataAsset;
         _SafeStr_5862 = _loc5_.content as BitmapData;
         var _loc3_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName(param1.colourAssetName) as BitmapDataAsset;
         _SafeStr_6256 = _loc3_.content as BitmapData;
         _SafeStr_9956 = param1.backgroundAssetName + "\t" + param1.colourAssetName;
         var _loc2_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName(param1.chosenColourAssetName) as BitmapDataAsset;
         _colourChosen = _loc2_.content as BitmapData;
         populateColourGrid();
         select(_colourGrid.getGridItemAt(param1.index) as _SafeCls_1828);
      }
      
      private function onAvailableMultiColours(param1:CatalogWidgetMultiColoursEvent) : void
      {
         _colours = [];
         for each(var _loc4_ in param1.colours)
         {
            _colours.push(_loc4_.slice());
         }
         var _loc5_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName(param1.backgroundAssetName) as BitmapDataAsset;
         _SafeStr_5862 = _loc5_.content as BitmapData;
         var _loc3_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName(param1.colourAssetName) as BitmapDataAsset;
         _SafeStr_6256 = _loc3_.content as BitmapData;
         var _loc2_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName(param1.chosenColourAssetName) as BitmapDataAsset;
         _colourChosen = _loc2_.content as BitmapData;
         populateColourGrid();
         select(_colourGrid.getGridItemAt(0) as _SafeCls_1828);
      }
      
      private function select(param1:_SafeCls_1828) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         _SafeCls_51.log("[ColourGridCatalogWidget] Select: " + param1);
         if(_SafeStr_4790 != null)
         {
            _loc2_ = _SafeStr_4790.getChildByName("chosen");
            if(_loc2_ != null)
            {
               _loc2_.visible = false;
            }
         }
         _SafeStr_4790 = param1;
         if(_SafeStr_4790 != null)
         {
            _loc2_ = _SafeStr_4790.getChildByName("chosen");
         }
         if(_loc2_ != null)
         {
            _loc2_.visible = true;
         }
      }
      
      private function populateColourGrid() : void
      {
         var _loc2_:int = 0;
         var _loc4_:Array = null;
         var _loc3_:_SafeCls_1828 = null;
         var _loc1_:_SafeCls_2133 = null;
         _SafeCls_51.log("[ColourGridCatalogWidget] Display colors: " + [_colours.length,_colourGrid.numGridItems]);
         _colourGrid.removeGridItems();
         _SafeStr_4790 = null;
         _loc2_ = 0;
         while(_loc2_ < _colours.length)
         {
            _loc4_ = _colours[_loc2_];
            if(_loc4_.length > 0)
            {
               _loc3_ = createColorContainer(_loc4_,_loc2_);
               _colourGrid.addGridItem(_loc3_);
               _loc1_ = _loc3_.findChildByTag("COLOR_CHOSEN") as _SafeCls_2133;
               if(_loc1_ != null)
               {
                  _loc1_.bitmap = new BitmapData(_colourChosen.width,_colourChosen.height,true,16777215);
                  _loc1_.bitmap.copyPixels(_colourChosen,_colourChosen.rect,new Point(0,0),null,null,true);
                  _loc1_.visible = false;
               }
            }
            _loc2_++;
         }
      }
      
      private function createColorContainer(param1:Array, param2:int) : _SafeCls_1828
      {
         var _loc10_:* = 0;
         var _loc4_:* = 0;
         var _loc3_:* = 0;
         var _loc7_:BitmapData = null;
         var _loc5_:BitmapData = null;
         var _loc11_:int = 0;
         var _loc8_:int = 0;
         var _loc13_:int = 0;
         var _loc12_:String = coloursCacheKey(param1,param2);
         var _loc6_:_SafeCls_1828 = _colourGridCache[_loc12_];
         if(_loc6_ != null)
         {
            return _loc6_;
         }
         _loc6_ = page.viewer.catalog.windowManager.buildFromXML(_colourChooserLayout) as _SafeCls_1828;
         _loc6_.addEventListener("WME_CLICK",onClick);
         _loc6_.background = true;
         _loc6_.color = 4294967295;
         _loc6_.width = _SafeStr_5862.width;
         _loc6_.height = _SafeStr_5862.height;
         var _loc9_:_SafeCls_2133 = _loc6_.findChildByTag("BG_BORDER") as _SafeCls_2133;
         if(_loc9_ != null)
         {
            _loc9_.bitmap = new BitmapData(_SafeStr_5862.width,_SafeStr_5862.height,true,0);
            _loc9_.bitmap.copyPixels(_SafeStr_5862,_SafeStr_5862.rect,new Point(0,0));
         }
         var _loc14_:_SafeCls_2133 = _loc6_.findChildByTag("COLOR_IMAGE") as _SafeCls_2133;
         if(_loc14_ != null)
         {
            _loc14_.bitmap = new BitmapData(_SafeStr_6256.width,_SafeStr_6256.height,true,0);
            _loc10_ = 255;
            _loc4_ = 255;
            _loc3_ = 255;
            _loc7_ = null;
            _loc5_ = null;
            _loc11_ = int(param1[0]);
            if(_loc11_ >= 0)
            {
               _loc10_ = uint(_loc11_ >> 16 & 0xFF);
               _loc4_ = uint(_loc11_ >> 8 & 0xFF);
               _loc3_ = uint(_loc11_ >> 0 & 0xFF);
            }
            _loc7_ = _SafeStr_6256.clone();
            _loc7_.colorTransform(_loc7_.rect,new ColorTransform(_loc10_ / 255,_loc4_ / 255,_loc3_ / 255));
            if(param1.length > 1)
            {
               _loc8_ = int(param1[1]);
               if(_loc8_ >= 0)
               {
                  _loc10_ = uint(_loc8_ >> 16 & 0xFF);
                  _loc4_ = uint(_loc8_ >> 8 & 0xFF);
                  _loc3_ = uint(_loc8_ >> 0 & 0xFF);
               }
               _loc5_ = _SafeStr_6256.clone();
               _loc5_.colorTransform(_loc5_.rect,new ColorTransform(_loc10_ / 255,_loc4_ / 255,_loc3_ / 255));
            }
            _loc14_.bitmap.copyPixels(_loc7_,_loc7_.rect,new Point(0,0));
            _loc7_.dispose();
            if(_loc5_ != null)
            {
               _loc13_ = _loc5_.width / 2;
               _loc14_.bitmap.copyPixels(_loc5_,new Rectangle(_loc13_,0,_loc5_.width - _loc13_,_loc5_.height),new Point(_loc5_.width / 2,0));
               _loc5_.dispose();
            }
         }
         _colourGridCache[_loc12_] = _loc6_;
         return _loc6_;
      }
      
      private function coloursCacheKey(param1:Array, param2:int) : String
      {
         var _loc4_:String = _SafeStr_9956;
         _loc4_ = _loc4_ + "\t";
         _loc4_ = _loc4_ + param2;
         for each(var _loc3_ in param1)
         {
            _loc4_ += "\t";
            _loc4_ = _loc4_ + _loc3_;
         }
         return _loc4_;
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         select(param1.target as _SafeCls_1828);
         var _loc2_:int = _colourGrid.getGridItemIndex(param1.target as _SafeCls_1728);
         events.dispatchEvent(new CatalogWidgetColourIndexEvent(_loc2_));
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeStr_4790 = "_-r1V"
 * @identifier _SafeStr_5862 = "_-u1R"
 * @identifier _SafeStr_6256 = "_-V1R"
 * @identifier _SafeStr_9956 = "_-eX"
 */
