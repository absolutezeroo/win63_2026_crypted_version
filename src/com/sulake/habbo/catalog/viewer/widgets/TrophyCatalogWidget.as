package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2168;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer.Offer;
   import com.sulake.habbo.catalog.viewer._SafeCls_3399;
   import com.sulake.habbo.catalog.viewer._SafeCls_1970;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetColourIndexEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetColoursEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetExtraPurchaseParameterEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.TextInputEvent;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.net.URLRequest;
   
   public class TrophyCatalogWidget extends CatalogWidget implements _SafeCls_2805, _SafeCls_1739
   {
      
      private static const gold:int = 16763904;
      
      private static const silver:int = 13421772;
      
      private static const bronze:int = 13395456;
      
      private var _SafeStr_4699:_SafeCls_2133;
      
      private var _trophyOffers:_SafeCls_481;
      
      private var _SafeStr_5016:int = 0;
      
      private var _SafeStr_5825:String = "g";
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_5454:_SafeCls_1728;
      
      public function TrophyCatalogWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      override public function dispose() : void
      {
         if(_trophyOffers != null)
         {
            _trophyOffers.dispose();
         }
         _trophyOffers = null;
         _catalog = null;
         _SafeStr_5454 = null;
         super.dispose();
      }
      
      override public function init() : Boolean
      {
         var _loc7_:String = null;
         var _loc6_:String = null;
         var _loc2_:_SafeCls_481 = null;
         var _loc3_:_SafeCls_1828 = null;
         if(!super.init())
         {
            return false;
         }
         _SafeStr_4699 = window.findChildByName("ctlg_teaserimg_1") as _SafeCls_2133;
         events.addEventListener("SELECT_PRODUCT",onSelectProduct);
         events.addEventListener("COLOUR_INDEX",onColourIndex);
         events.addEventListener("TEXT_INPUT",onTextInput);
         var _loc5_:_SafeCls_2168 = window.findChildByName("ctlg_nextmodel_button") as _SafeCls_2168;
         var _loc4_:_SafeCls_2168 = window.findChildByName("ctlg_prevmodel_button") as _SafeCls_2168;
         if(_loc5_ != null)
         {
            _loc5_.addEventListener("WME_CLICK",onClickNext);
         }
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onClickPrev);
         }
         _trophyOffers = new _SafeCls_481();
         var _loc1_:Offer = null;
         for each(_loc1_ in page.offers)
         {
            _loc7_ = getBaseNameFromProduct(_loc1_.localizationId);
            _loc6_ = getTrophyTypeFromProduct(_loc1_.localizationId);
            if(_trophyOffers.getValue(_loc7_) == null)
            {
               _trophyOffers.add(_loc7_,new _SafeCls_481());
            }
            _loc2_ = _trophyOffers.getValue(_loc7_) as _SafeCls_481;
            _loc2_.add(_loc6_,_loc1_);
         }
         if(page.offers.length == 1)
         {
            _loc5_.visible = _loc4_.visible = false;
            if(page.offers[0].product.isColorable == false)
            {
               if(_SafeCls_1828(window.parent))
               {
                  _loc3_ = _SafeCls_1828(window.parent).findChildByName("colourGridWidget") as _SafeCls_1828;
                  if(_loc3_)
                  {
                     _loc3_.visible = false;
                  }
               }
            }
         }
         events.addEventListener("WIDGETS_INITIALIZED",onWidgetsInitialized);
         return true;
      }
      
      private function onWidgetsInitialized(param1:CatalogWidgetEvent) : void
      {
         var _loc3_:Offer = null;
         var _loc4_:Array = [];
         _loc4_.push(16763904);
         _loc4_.push(13421772);
         _loc4_.push(13395456);
         var _loc2_:_SafeCls_481 = _trophyOffers.getWithIndex(_SafeStr_5016);
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.getValue(_SafeStr_5825);
            if(_loc3_ == null)
            {
               _loc3_ = _loc2_.getWithIndex(0);
            }
            if(_loc3_ != null)
            {
               events.dispatchEvent(new SelectProductEvent(_loc3_));
            }
         }
         events.dispatchEvent(new CatalogWidgetColoursEvent(_loc4_,"ctlg_clr_40x32_1","ctlg_clr_40x32_2","ctlg_clr_40x32_3"));
      }
      
      private function onSelectProduct(param1:SelectProductEvent) : void
      {
         var _loc5_:BitmapData = null;
         var _loc3_:_SafeCls_1970 = null;
         var _loc4_:_SafeCls_2163 = null;
         if(param1 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1800 = param1.offer;
         var _loc6_:_SafeCls_1908 = page.viewer.catalog.getProductData(_loc2_.localizationId);
         if(_SafeCls_3399.hasProductImage(_loc2_.localizationId))
         {
            setPreviewFromAsset(_SafeCls_3399.PRODUCT_IMAGES[_loc2_.localizationId]);
         }
         else
         {
            _loc3_ = _loc2_.product;
            _loc4_ = page.viewer.roomEngine.getFurnitureImage(_loc3_.productClassId,new Vector3d(2,0,0),64,this,0,_loc3_.extraParam);
            _loc2_.previewCallbackId = _loc4_.id;
            if(_loc4_ != null)
            {
               _loc5_ = _loc4_.data;
            }
            setPreviewImage(_loc5_,true);
         }
         _SafeStr_5454 = _catalog.utils.showPriceOnProduct(_loc2_,_window,_SafeStr_5454,_SafeStr_4699,0,false,0);
      }
      
      private function onColourIndex(param1:CatalogWidgetColourIndexEvent) : void
      {
         var _loc3_:Offer = null;
         if(param1.index == 0)
         {
            _SafeStr_5825 = "g";
         }
         if(param1.index == 1)
         {
            _SafeStr_5825 = "s";
         }
         if(param1.index == 2)
         {
            _SafeStr_5825 = "b";
         }
         var _loc2_:_SafeCls_481 = _trophyOffers.getWithIndex(_SafeStr_5016);
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.getValue(_SafeStr_5825);
            if(_loc3_ == null)
            {
               _loc3_ = _loc2_.getWithIndex(0);
            }
            if(_loc3_ != null)
            {
               events.dispatchEvent(new SelectProductEvent(_loc3_));
            }
         }
         _SafeStr_5454 = _catalog.utils.showPriceOnProduct(_loc3_,_window,_SafeStr_5454,_SafeStr_4699,0,false,0);
      }
      
      public function onTextInput(param1:TextInputEvent) : void
      {
         events.dispatchEvent(new SetExtraPurchaseParameterEvent(param1.text));
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(disposed || page == null || page.offers == null)
         {
            return;
         }
         for each(var _loc3_ in page.offers)
         {
            if(_loc3_.previewCallbackId == param1)
            {
               _loc3_.previewCallbackId = 0;
               setPreviewImage(param2,true);
               break;
            }
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function getBaseNameFromProduct(param1:String) : String
      {
         var _loc2_:String = getTrophyTypeFromProduct(param1);
         if(_loc2_.length > 0)
         {
            return param1.slice(0,param1.length - 1 - _loc2_.length);
         }
         return param1;
      }
      
      private function getTrophyTypeFromProduct(param1:String) : String
      {
         var _loc3_:int = param1.indexOf("prizetrophy_2011_");
         if(_loc3_ != -1)
         {
            return "";
         }
         var _loc2_:int = param1.lastIndexOf("_") + 1;
         if(_loc2_ <= 0)
         {
            return "";
         }
         var _loc4_:String = param1.substr(_loc2_);
         if(_loc4_.length > 1 || _loc4_ != "g" && _loc4_ != "s" && _loc4_ != "b")
         {
            return "";
         }
         return _loc4_;
      }
      
      private function onClickNext(param1:WindowMouseEvent) : void
      {
         var _loc3_:Offer = null;
         _SafeStr_5016 = _SafeStr_5016 + 1;
         if(_SafeStr_5016 >= _trophyOffers.length)
         {
            _SafeStr_5016 = 0;
         }
         var _loc2_:_SafeCls_481 = _trophyOffers.getWithIndex(_SafeStr_5016);
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.getValue(_SafeStr_5825);
            if(_loc3_ == null)
            {
               _loc3_ = _loc2_.getWithIndex(0);
            }
            if(_loc3_ != null)
            {
               events.dispatchEvent(new SelectProductEvent(_loc3_));
            }
         }
      }
      
      private function onClickPrev(param1:WindowMouseEvent) : void
      {
         var _loc3_:Offer = null;
         _SafeStr_5016 = _SafeStr_5016 - 1;
         if(_SafeStr_5016 < 0)
         {
            _SafeStr_5016 = _trophyOffers.length - 1;
         }
         var _loc2_:_SafeCls_481 = _trophyOffers.getWithIndex(_SafeStr_5016);
         if(_loc2_ != null)
         {
            _loc3_ = _loc2_.getValue(_SafeStr_5825);
            if(_loc3_ == null)
            {
               _loc3_ = _loc2_.getWithIndex(0);
            }
            if(_loc3_ != null)
            {
               events.dispatchEvent(new SelectProductEvent(_loc3_));
            }
         }
      }
      
      private function setPreviewImage(param1:BitmapData, param2:Boolean) : void
      {
         var _loc3_:Point = null;
         if(!window.disposed && _SafeStr_4699 != null)
         {
            if(param1 == null)
            {
               param1 = new BitmapData(1,1);
               param2 = true;
            }
            if(_SafeStr_4699.bitmap == null)
            {
               _SafeStr_4699.bitmap = new BitmapData(_SafeStr_4699.width,_SafeStr_4699.height,true,16777215);
            }
            _SafeStr_4699.bitmap.fillRect(_SafeStr_4699.bitmap.rect,16777215);
            _loc3_ = new Point((_SafeStr_4699.width - param1.width) / 2,(_SafeStr_4699.height - param1.height) / 2);
            _SafeStr_4699.bitmap.copyPixels(param1,param1.rect,_loc3_,null,null,true);
            _SafeStr_4699.invalidate();
         }
         if(param2 && param1 != null)
         {
            param1.dispose();
         }
      }
      
      private function setPreviewFromAsset(param1:String) : void
      {
         var _loc2_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName(param1) as BitmapDataAsset;
         if(_loc2_ == null)
         {
            retrievePreviewAsset(param1);
            return;
         }
         setPreviewImage(_loc2_.content as BitmapData,false);
      }
      
      private function retrievePreviewAsset(param1:String) : void
      {
         var _loc4_:String = page.viewer.catalog.imageGalleryHost + param1 + ".gif";
         _SafeCls_51.log("[TrophyCatalogWidget] Retrieve Product Preview Asset: " + _loc4_);
         var _loc2_:URLRequest = new URLRequest(_loc4_);
         var _loc3_:AssetLoaderStruct = page.viewer.catalog.assets.loadAssetFromFile(param1,_loc2_,"image/gif");
         _loc3_.addEventListener("AssetLoaderEventComplete",onPreviewImageReady);
      }
      
      private function onPreviewImageReady(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc2_ != null)
         {
            setPreviewFromAsset(_loc2_.assetName);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2168 = "_-C2x"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeCls_3399 = "_-RL"
 * @identifier _SafeStr_4699 = "_-g0"
 * @identifier _SafeStr_5016 = "_-R2l"
 * @identifier _SafeStr_5454 = "_-n9"
 * @identifier _SafeStr_5825 = "_-X2W"
 */
