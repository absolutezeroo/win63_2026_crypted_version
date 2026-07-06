package com.sulake.habbo.catalog.viewer
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer.widgets.BundleGridViewCatalogWidget;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.events.BadgeImageReadyEvent;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.session.product._SafeCls_1908;
   import flash.display.BitmapData;
   import flash.events.Event;
   
   public class Product extends ProductGridItem implements _SafeCls_1970, _SafeCls_1739
   {
      
      public static const EFFECT_CLASSID_NINJA_DISAPPEAR:int = 108;
      
      private var _SafeStr_4977:String;
      
      private var _SafeStr_7671:int;
      
      private var _SafeStr_5176:String;
      
      private var _SafeStr_7356:int;
      
      private var _SafeStr_6321:_SafeCls_1908;
      
      private var _SafeStr_5194:_SafeCls_2302;
      
      private var _SafeStr_9735:Boolean;
      
      private var _SafeStr_9023:int;
      
      private var _SafeStr_7907:int;
      
      private var _SafeStr_4945:_SafeCls_2754;
      
      public function Product(param1:String, param2:int, param3:String, param4:int, param5:_SafeCls_1908, param6:_SafeCls_2302, param7:HabboCatalog, param8:Boolean = false, param9:int = 0, param10:int = 0)
      {
         super(param7);
         _SafeStr_4977 = param1;
         _SafeStr_7671 = param2;
         _SafeStr_5176 = param3;
         _SafeStr_7356 = param4;
         _SafeStr_6321 = param5;
         _SafeStr_5194 = param6;
         _SafeStr_9735 = param8;
         _SafeStr_9023 = param9;
         _SafeStr_7907 = param10;
      }
      
      public static function stripAddonProducts(param1:Vector.<_SafeCls_1970>) : Vector.<_SafeCls_1970>
      {
         var _loc2_:* = null;
         if(param1.length == 1)
         {
            return param1;
         }
         var _loc3_:Vector.<_SafeCls_1970> = new Vector.<_SafeCls_1970>(0);
         for each(_loc2_ in param1)
         {
            if(_loc2_.productType != "b" && !(_loc2_.productType == "e" && _loc2_.productClassId == 108) && _loc2_.productType != "chat_style")
            {
               _loc3_.push(_loc2_);
            }
         }
         return _loc3_;
      }
      
      public function get productType() : String
      {
         return _SafeStr_4977;
      }
      
      public function get productClassId() : int
      {
         return _SafeStr_7671;
      }
      
      public function set extraParam(param1:String) : void
      {
         _SafeStr_5176 = param1;
      }
      
      public function get extraParam() : String
      {
         return _SafeStr_5176;
      }
      
      public function get productCount() : int
      {
         return _SafeStr_7356;
      }
      
      public function get productData() : _SafeCls_1908
      {
         return _SafeStr_6321;
      }
      
      public function get furnitureData() : _SafeCls_2302
      {
         return _SafeStr_5194;
      }
      
      public function get isUniqueLimitedItem() : Boolean
      {
         return _SafeStr_9735;
      }
      
      public function get uniqueLimitedItemSeriesSize() : int
      {
         return _SafeStr_9023;
      }
      
      public function get uniqueLimitedItemsLeft() : int
      {
         return _SafeStr_7907;
      }
      
      public function set uniqueLimitedItemsLeft(param1:int) : void
      {
         _SafeStr_7907 = param1;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_4977 = "";
         _SafeStr_7671 = 0;
         _SafeStr_5176 = "";
         _SafeStr_7356 = 0;
         _SafeStr_6321 = null;
         _SafeStr_5194 = null;
         if(catalog && catalog.sessionDataManager)
         {
            catalog.sessionDataManager.events.removeEventListener("BIRE_BADGE_IMAGE_READY",onBadgeImageReady);
         }
         HabbiconAssetManager.removeEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
         super.dispose();
      }
      
      public function initIcon(param1:_SafeCls_2754, param2:_SafeCls_1739 = null, param3:_SafeCls_67 = null, param4:_SafeCls_1800 = null, param5:_SafeCls_2133 = null, param6:IStuffData = null, param7:Function = null) : BitmapData
      {
         var _loc10_:IRoomEngine = null;
         var _loc8_:_SafeCls_2163 = null;
         var _loc11_:String = null;
         if(disposed)
         {
            return null;
         }
         var _loc9_:BitmapData = null;
         if(param2 == null)
         {
            param2 = this;
         }
         if(param1 is BundleGridViewCatalogWidget)
         {
            _loc10_ = (param1 as BundleGridViewCatalogWidget).offer.page.viewer.roomEngine;
         }
         else
         {
            _loc10_ = (param1 as ProductContainer).offer.page.viewer.roomEngine;
         }
         if(!_loc10_ || !catalog)
         {
            return null;
         }
         switch(_SafeStr_4977)
         {
            case "s":
               _loc8_ = _loc10_.getFurnitureIcon(productClassId,param2,null,param6);
               break;
            case "i":
               if(param4 && _SafeStr_5194)
               {
                  _loc11_ = "";
                  switch(_SafeStr_5194.className)
                  {
                     case "floor":
                        _loc11_ = ["th",_SafeStr_5194.className,param4.product.extraParam].join("_");
                        break;
                     case "wallpaper":
                        _loc11_ = ["th","wall",param4.product.extraParam].join("_");
                        break;
                     case "landscape":
                        _loc11_ = ["th",_SafeStr_5194.className,param4.product.extraParam.replace(".","_"),"001"].join("_");
                        break;
                     default:
                        _loc8_ = _loc10_.getWallItemIcon(productClassId,param2,_SafeStr_5176);
                  }
                  catalog.setImageFromAsset(param5,_loc11_,param7);
                  break;
               }
               _loc8_ = _loc10_.getWallItemIcon(productClassId,param2,_SafeStr_5176);
               break;
            case "e":
               _loc9_ = catalog.getPixelEffectIcon(productClassId);
               if(param2 == this)
               {
                  this.setIconImage(_loc9_,true);
               }
               break;
            case "h":
               _loc9_ = catalog.getSubscriptionProductIcon(productClassId);
               break;
            case "b":
               catalog.sessionDataManager.events.addEventListener("BIRE_BADGE_IMAGE_READY",onBadgeImageReady);
               _loc9_ = catalog.sessionDataManager.getBadgeImage(_SafeStr_5176);
               _SafeStr_4945 = param1;
               break;
            case "r":
               _loc9_ = renderAvatarImage(_SafeStr_5176,param3);
               setIconImage(_loc9_,false);
               break;
            case "chat_style":
               _loc9_ = catalog.freeFlowChat.chatStyleLibrary.getStyle(int(_SafeStr_5176)).selectorPreview.clone();
               break;
            case "habbicon":
               _loc9_ = getHabbiconPreviewBitmap();
               if(_loc9_ == null)
               {
                  HabbiconAssetManager.addEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
                  _loc9_ = new BitmapData(40,40,false,9408399);
               }
               if(param2 == this)
               {
                  this.setIconImage(_loc9_,true);
               }
               break;
            default:
               _SafeCls_51.log("[Product] Can not yet handle this type of product: " + productType);
         }
         if(_loc8_ != null)
         {
            _loc9_ = _loc8_.data;
            if(param2 == this)
            {
               this.setIconImage(_loc9_,true);
            }
         }
         return _loc9_;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(!disposed)
         {
            setIconImage(param2,true);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function onBadgeImageReady(param1:BadgeImageReadyEvent) : void
      {
         if(!disposed)
         {
            if(_SafeStr_4977 == "b" && param1.badgeId == _SafeStr_5176)
            {
               ProductGridItem(_SafeStr_4945).setIconImage(param1.badgeImage,false);
               if(catalog && catalog.sessionDataManager)
               {
                  catalog.sessionDataManager.events.removeEventListener("BIRE_BADGE_IMAGE_READY",onBadgeImageReady);
               }
            }
         }
      }
      
      private function onHabbiconAssetsLoaded(param1:Event) : void
      {
         if(disposed || _SafeStr_4977 != "habbicon")
         {
            return;
         }
         var _loc2_:BitmapData = getHabbiconPreviewBitmap();
         if(_loc2_ != null)
         {
            setIconImage(_loc2_,true);
            HabbiconAssetManager.removeEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
         }
      }
      
      private function getHabbiconPreviewBitmap() : BitmapData
      {
         var _loc1_:BitmapData = HabbiconAssetManager.getPreviewBitmap(int(_SafeStr_5176),false);
         return _loc1_ != null ? _loc1_.clone() : null;
      }
      
      public function get isColorable() : Boolean
      {
         if(_SafeStr_5194 && _SafeStr_5194.fullName)
         {
            return _SafeStr_5194.fullName.indexOf("*") != -1;
         }
         return false;
      }
      
      override public function set view(param1:_SafeCls_1828) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         var _loc3_:ITextWindow = null;
         if(!param1)
         {
            return;
         }
         super.view = param1;
         if(_SafeStr_7356 > 1)
         {
            _loc2_ = _SafeStr_4550.findChildByName("multiContainer");
            if(_loc2_)
            {
               _loc2_.visible = true;
            }
            _loc3_ = _SafeStr_4550.findChildByName("multiCounter") as ITextWindow;
            if(_loc3_)
            {
               _loc3_.text = "x" + productCount;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1908 = "_-J2a"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2754 = "_-1p"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4945 = "_-Kw"
 * @identifier _SafeStr_4977 = "_-3U"
 * @identifier _SafeStr_5176 = "_-oM"
 * @identifier _SafeStr_5194 = "_-pp"
 * @identifier _SafeStr_6321 = "_-AL"
 * @identifier _SafeStr_7356 = "_-K1N"
 * @identifier _SafeStr_7671 = "_-nf"
 * @identifier _SafeStr_7907 = "_-a2L"
 * @identifier _SafeStr_9023 = "_-L2T"
 * @identifier _SafeStr_9735 = "_-e1b"
 */
