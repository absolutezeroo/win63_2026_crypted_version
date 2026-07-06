package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.enum.PivotPoint;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.theme._SafeCls_2733;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils._SafeCls_1989;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.utils.EffectPreviewer;
   import com.sulake.habbo.window.utils._SafeCls_4273;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class ProductImageWidget implements _SafeCls_2029, _SafeCls_1739
   {
      
      public static const TYPE:String = "product_image";
      
      private var _SafeStr_6491:Number;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_5597:EffectPreviewer;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_5954:IProductDisplayInfo;
      
      private var _SafeStr_6244:uint;
      
      private var _SafeStr_5600:Number = 1;
      
      private var _SafeStr_9633:int = -1;
      
      private var _SafeStr_9632:String = "";
      
      private var _SafeStr_5413:int = 0;
      
      public function ProductImageWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _SafeCls_1828(_windowManager.buildFromXML(XML(_windowManager.assets.getAssetByName("product_image_xml").content)));
         _SafeStr_5597 = new EffectPreviewer(effectImageWidget,param2.avatarRenderer);
         _SafeStr_4738.rootWindow = _SafeStr_4667;
         _SafeStr_4667.width = _SafeStr_4738.width;
         _SafeStr_4667.height = _SafeStr_4738.height;
         setPlaceholder();
      }
      
      public function set productInfo(param1:IProductDisplayInfo) : *
      {
         _SafeStr_5954 = param1;
         previewImage(param1);
      }
      
      public function get productInfo() : IProductDisplayInfo
      {
         return _SafeStr_5954;
      }
      
      public function get properties() : Array
      {
         var _loc2_:Array = [];
         if(_disposed)
         {
            return _loc2_;
         }
         var _loc1_:_SafeCls_2733 = _windowManager.getThemeManager().getPropertyDefaults(_SafeStr_4738.style);
         _loc2_.push(_loc1_._SafeStr_4547("pivot_point").withValue(PivotPoint.PIVOT_NAMES[_SafeStr_6244]));
         return _loc2_;
      }
      
      public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            var _loc3_:String = _loc2_.key;
            if("pivot_point" === _loc3_)
            {
               pivot = PivotPoint.pivotFromName(String(_loc2_.value));
            }
         }
      }
      
      public function get pivot() : uint
      {
         return _SafeStr_6244;
      }
      
      public function set pivot(param1:uint) : void
      {
         _SafeStr_6244 = param1;
         (productPreviewBitmap as _SafeCls_1989).pivotPoint = param1;
         (badgeImageWidget.widget as BadgeImageWidget).pivotPoint = param1;
         placeholderImage.pivotPoint = param1;
         refresh();
      }
      
      private function refresh() : void
      {
         if(_SafeStr_5954 != null)
         {
            previewImage(_SafeStr_5954);
         }
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function previewImage(param1:IProductDisplayInfo) : void
      {
         var _loc6_:String = null;
         var _loc3_:_SafeCls_2302 = null;
         _loc3_ = null;
         var _loc5_:int = 0;
         var _loc2_:_SafeCls_2163 = null;
         var _loc4_:BitmapData = null;
         if(param1 == null)
         {
            setUnknownImage();
            return;
         }
         if(handlePreviewImageEasterEgg(param1))
         {
            return;
         }
         switch(param1.productTypeId - -1)
         {
            case 0:
               setUnknownImage();
               break;
            case 1:
               _loc3_ = _windowManager.sessionDataManager.getWallItemData(parseInt(param1.itemTypeId));
               if(_loc3_ == null)
               {
                  clearPreviewer();
                  break;
               }
               _loc5_ = _SafeCls_4273.categoryMapping("I",_loc3_.id);
               if(_loc5_ == 1)
               {
                  imageResult = _windowManager.roomEngine.getWallItemImage(_loc3_.id,new Vector3d(90),64,this,0,param1.extraData);
                  break;
               }
               clearPreviewer();
               break;
            case 2:
               _loc3_ = _windowManager.sessionDataManager.getFloorItemData(parseInt(param1.itemTypeId));
               if(_loc3_ == null)
               {
                  clearPreviewer();
                  break;
               }
               imageResult = _windowManager.roomEngine.getFurnitureImage(_loc3_.id,new Vector3d(90,0,0),64,this);
               break;
            case 3:
               if(param1.itemTypeId == "")
               {
                  clearPreviewer();
                  break;
               }
               setEffectResult(_windowManager.sessionDataManager.figure,parseInt(param1.itemTypeId));
               break;
            case 5:
               badgeResult = param1.itemTypeId;
               break;
            case 10:
               _loc2_ = new _SafeCls_2163();
               _loc4_ = _SafeCls_4273.createChatItemPreview(_windowManager,parseInt(param1.itemTypeId));
               if(_loc4_ == null)
               {
                  clearPreviewer();
                  break;
               }
               _loc2_.data = _loc4_;
               imageResult = _loc2_;
               break;
            case 11:
               petResult = param1.petFigureString;
               break;
            case 12:
               avatarResult = _loc6_ = _windowManager.avatarRenderer.getFigureStringWithFigureIds(_windowManager.sessionDataManager.figure,_windowManager.sessionDataManager.gender,param1.figureSetIds);
               break;
            default:
               _SafeCls_51.log("[ProductImageWidget] Can not yet handle this type of product: ");
               clearPreviewer();
         }
      }
      
      private function handlePreviewImageEasterEgg(param1:IProductDisplayInfo) : Boolean
      {
         var _loc4_:String = null;
         var _loc2_:_SafeCls_2163 = null;
         var _loc3_:BitmapData = null;
         if(param1.productTypeId == _SafeStr_9633 && param1.itemTypeId == _SafeStr_9632)
         {
            _SafeStr_5413 += 1;
         }
         else
         {
            _SafeStr_5413 = 1;
         }
         _SafeStr_9633 = param1.productTypeId;
         _SafeStr_9632 = param1.itemTypeId;
         if(param1.productTypeId == 9)
         {
            _loc4_ = "";
            if(_SafeStr_5413 == 7)
            {
               _loc4_ = "Evil Frank";
            }
            if(_SafeStr_5413 == 10)
            {
               _loc4_ = "Bonne Blonde";
            }
            if(_SafeStr_5413 == 15)
            {
               _loc4_ = "Furni fairy";
            }
            if(_SafeStr_5413 == 22)
            {
               _loc4_ = "Wacky Wired";
            }
            if(_SafeStr_5413 == 35)
            {
               _loc4_ = "Quacky duck";
            }
            if(_SafeStr_5413 == 70)
            {
               _loc4_ = "Pixel poo";
            }
            if(_SafeStr_5413 == 100)
            {
               _loc4_ = "Bobba filtered";
            }
            if(_loc4_ != "")
            {
               _loc2_ = new _SafeCls_2163();
               _loc3_ = _SafeCls_4273.createChatItemPreview(_windowManager,parseInt(param1.itemTypeId),_loc4_);
               if(_loc3_ == null)
               {
                  return false;
               }
               _loc2_.data = _loc3_;
               imageResult = _loc2_;
               return true;
            }
         }
         return false;
      }
      
      public function clearPreviewer() : void
      {
         _SafeStr_6491 = -1;
         avatarImageWidget.visible = false;
         productPreviewBitmap.visible = false;
         badgeImageWidget.visible = false;
         placeholderImage.visible = false;
         petImageWidget.visible = false;
         _SafeStr_5597.visible = false;
         unknownImageWindow.visible = false;
      }
      
      private function set imageResult(param1:_SafeCls_2163) : void
      {
         clearPreviewer();
         if(param1 != null)
         {
            _SafeStr_6491 = param1.id;
            setPreviewImage(param1.data);
         }
      }
      
      private function centerWindow(param1:_SafeCls_2270) : void
      {
         param1.x = _SafeStr_4667.width / 2 - param1.width / 2;
         param1.y = _SafeStr_4667.height / 2 - param1.height / 2;
      }
      
      private function set avatarResult(param1:String) : void
      {
         clearPreviewer();
         avatarImageWidget.visible = true;
         var _loc2_:_SafeCls_2592 = avatarImageWidget.widget as _SafeCls_2592;
         _loc2_.figure = param1;
         centerWindow(avatarImageWidget);
      }
      
      private function set badgeResult(param1:String) : void
      {
         clearPreviewer();
         badgeImageWidget.visible = true;
         var _loc2_:_SafeCls_2654 = badgeImageWidget.widget as _SafeCls_2654;
         _loc2_.badgeId = param1;
      }
      
      private function set petResult(param1:String) : void
      {
         clearPreviewer();
         petImageWidget.visible = true;
         var _loc2_:_SafeCls_3710 = petImageWidget.widget as _SafeCls_3710;
         _loc2_.figure = param1;
      }
      
      private function setEffectResult(param1:String, param2:int) : void
      {
         clearPreviewer();
         centerWindow(effectImageWidget);
         effectImageWidget.y += 50;
         _SafeStr_5597.visible = true;
         _SafeStr_5597.update(param1,param2);
      }
      
      public function setUnknownImage() : void
      {
         clearPreviewer();
         unknownImageWindow.visible = true;
      }
      
      public function setPlaceholder() : void
      {
         clearPreviewer();
         placeholderImage.visible = true;
      }
      
      private function setPreviewImage(param1:BitmapData) : void
      {
         if(productPreviewBitmap == null)
         {
            return;
         }
         if(param1 == null)
         {
            productPreviewBitmap.visible = false;
            return;
         }
         productPreviewBitmap.bitmap = param1.clone();
         productPreviewBitmap.visible = true;
      }
      
      public function set unknownImageUri(param1:String) : void
      {
         unknownImageWindow.assetUri = param1;
      }
      
      public function set blend(param1:Number) : *
      {
         _SafeStr_5600 = param1;
         productPreviewBitmap.blend = blend;
         unknownImageWindow.blend = blend;
         badgeImageWidget.blend = blend;
         petImageWidget.blend = blend;
         (petImageWidget.widget as _SafeCls_3710).refresh();
         (badgeImageWidget.widget as _SafeCls_2654).refresh();
      }
      
      public function get blend() : Number
      {
         return _SafeStr_5600;
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         if(_SafeStr_6491 == param1 && productPreviewBitmap != null)
         {
            setPreviewImage(param2);
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(_SafeStr_5597 != null)
         {
            _SafeStr_5597.dispose();
            _SafeStr_5597 = null;
         }
         _SafeStr_6491 = -1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function get placeholderImage() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_4667.findChildByName("placeholder_image") as IStaticBitmapWrapperWindow;
      }
      
      private function get productPreviewBitmap() : _SafeCls_2133
      {
         return _SafeStr_4667.findChildByName("product_preview") as _SafeCls_2133;
      }
      
      private function get avatarImageWidget() : _SafeCls_2270
      {
         return _SafeStr_4667.findChildByName("avatar_image_widget") as _SafeCls_2270;
      }
      
      private function get badgeImageWidget() : _SafeCls_2270
      {
         return _SafeStr_4667.findChildByName("badge_image_widget") as _SafeCls_2270;
      }
      
      private function get petImageWidget() : _SafeCls_2270
      {
         return _SafeStr_4667.findChildByName("pet_image_widget") as _SafeCls_2270;
      }
      
      private function get effectImageWidget() : _SafeCls_2270
      {
         return _SafeStr_4667.findChildByName("effect_image_widget") as _SafeCls_2270;
      }
      
      private function get unknownImageWindow() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_4667.findChildByName("unknown_image") as IStaticBitmapWrapperWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1989 = "_-01T"
 * @identifier _SafeCls_2029 = "_-US"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2733 = "_-Mo"
 * @identifier _SafeCls_3710 = "_-M17"
 * @identifier _SafeCls_4273 = "_-K1S"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_5413 = "_-Y2I"
 * @identifier _SafeStr_5597 = "_-O2c"
 * @identifier _SafeStr_5600 = "_-D2X"
 * @identifier _SafeStr_5954 = "_-ig"
 * @identifier _SafeStr_6244 = "_-2Z"
 * @identifier _SafeStr_6491 = "_-T2v"
 * @identifier _SafeStr_9632 = "_-DK"
 * @identifier _SafeStr_9633 = "_-Km"
 */
