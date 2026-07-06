package com.sulake.habbo.catalog.viewer.widgets
{
   import com.sulake.core.assets.AssetLoaderStruct;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_1729;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.avatar.animation.ISpriteDataContainer;
   import com.sulake.habbo.avatar.animation._SafeCls_3138;
   import com.sulake.habbo.avatar.animation._SafeCls_2715;
   import com.sulake.habbo.avatar.enum._SafeCls_2652;
   import com.sulake.habbo.catalog.HabboCatalog;
   import com.sulake.habbo.catalog._SafeCls_1800;
   import com.sulake.habbo.catalog.viewer.BundleProductContainer;
   import com.sulake.habbo.catalog.viewer.ProductDisplayWrapper;
   import com.sulake.habbo.catalog.viewer._SafeCls_3399;
   import com.sulake.habbo.catalog.viewer._SafeCls_1970;
   import com.sulake.habbo.catalog.viewer._SafeCls_2035;
   import com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay.ExtraInfoItemData;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetBundleDisplayExtraInfoEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetRoomChangedEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.CatalogWidgetSpinnerEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SelectProductEvent;
   import com.sulake.habbo.catalog.viewer.widgets.events.SetRoomPreviewerStuffDataEvent;
   import com.sulake.habbo.habbicons.assets.HabbiconAssetManager;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.room.preview.RoomPreviewer;
   import com.sulake.habbo.session.furniture._SafeCls_2302;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets._SafeCls_2029;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLRequest;
   
   public class ProductViewCatalogWidget extends CatalogWidget implements _SafeCls_2805, _SafeCls_1739, _SafeCls_2035
   {
      
      private static const WALL_PAPER:int = 2;
      
      private static const _SafeStr_11079:int = 3;
      
      private static const LANDSCAPE:int = 4;
      
      private static const PREVIEW_AVATAR_DEFAULT_BODY_DIRECTION:int = 2;
      
      private static const PREVIEW_AVATAR_DEFAULT_HEAD_DIRECTION:int = 3;
      
      private static const _SafeStr_10704:int = 8;
      
      private static const PREVIEW_MODE_NONE:int = 0;
      
      private static const PREVIEW_MODE_AVATAR:int = 1;
      
      private static const PREVIEW_MODE_FLOOR_FURNITURE:int = 2;
      
      private static const PREVIEW_MODE_WALL_ITEM:int = 3;
      
      private static const PREVIEW_ACTION_STAND:int = 0;
      
      private static const PREVIEW_ACTION_WALK:int = 1;
      
      private static const PREVIEW_ACTION_DANCE:int = 2;
      
      private static const PREVIEW_ACTION_SIT:int = 3;
      
      private static const PREVIEW_ACTION_LAY:int = 4;
      
      private static const PREVIEW_ACTION_WAVE:int = 5;
      
      private static const PREVIEW_ACTION_COUNT:int = 6;
      
      private static const PREVIEW_ZOOM_NORMAL:int = 1;
      
      private static const PREVIEW_ZOOM_IN:int = 2;
      
      private static const PREVIEW_ZOOM_IN_CAMERA_OFFSET_Y:int = 41;
      
      private static const PREVIEW_ZOOM_MOVE_SPEED_DENOMINATOR:Number = 9;
      
      private static const PREVIEW_ZOOM_SPEED_SLOW:Number = 0.12;
      
      private static const PREVIEW_SIT_OFFSETS:Vector3d = new Vector3d(2,2,0.55);
      
      private static const PREVIEW_LAY_OFFSETS:Vector3d = new Vector3d(1,1,0.8);
      
      private var _SafeStr_8324:BitmapData;
      
      private var _productName:_SafeCls_1728;
      
      private var _SafeStr_6902:_SafeCls_1728;
      
      private var _SafeStr_7011:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_7274:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_4699:_SafeCls_2133;
      
      private var _SafeStr_4783:_SafeCls_1828;
      
      private var _SafeStr_5856:_SafeCls_1728;
      
      private var _SafeStr_5720:_SafeCls_1728;
      
      private var _SafeStr_5681:_SafeCls_1728;
      
      private var _SafeStr_5730:_SafeCls_1728;
      
      private var _SafeStr_5535:_SafeCls_2270;
      
      private var _SafeStr_8268:_SafeCls_2029;
      
      private var _SafeStr_4705:_SafeCls_1729;
      
      private var _SafeStr_4721:Sprite;
      
      private var _roomCanvasDisplayObject:DisplayObject;
      
      private var _SafeStr_8388:Point;
      
      private var _bundleGrid:IItemGridWindow;
      
      protected var _gridItemLayout:XML;
      
      private var _effectSprites:Array;
      
      private var _overrideStuffData:IStuffData;
      
      private var _SafeStr_5782:SelectProductEvent = null;
      
      private var _catalog:HabboCatalog;
      
      private var _SafeStr_5454:_SafeCls_1728;
      
      private var _SafeStr_8095:Boolean = true;
      
      private var _SafeStr_9256:Boolean = false;
      
      private var _SafeStr_8199:Boolean = true;
      
      private var _offer:_SafeCls_1800;
      
      private var _SafeStr_6858:Boolean;
      
      private var _previewMode:int = 0;
      
      private var _SafeStr_7085:Boolean;
      
      private var _SafeStr_5249:int = 2;
      
      private var _SafeStr_6949:int = 3;
      
      private var _SafeStr_6071:int = 0;
      
      private var _SafeStr_6164:int = 1;
      
      private var _previewZoomAnimationProgress:Number = 0;
      
      private var _previewZoomAnimationTargetProgress:Number = 0;
      
      private var _SafeStr_6041:Number = 0;
      
      private var _SafeStr_5669:Number = 0;
      
      private var _SafeStr_5553:Boolean = false;
      
      public function ProductViewCatalogWidget(param1:_SafeCls_1828, param2:HabboCatalog)
      {
         super(param1);
         _catalog = param2;
      }
      
      private static function ninjaEffectBundled(param1:SelectProductEvent) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_1970 = null;
         var _loc4_:Boolean = false;
         if(param1.offer.productContainer.products.length == 2)
         {
            _loc3_ = 0;
            while(_loc3_ < 2)
            {
               _loc2_ = param1.offer.productContainer.products[_loc3_];
               if(_loc2_.productType == "e" && _loc2_.productClassId == 108)
               {
                  _loc4_ = true;
               }
               _loc3_++;
            }
         }
         return _loc4_;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            events.removeEventListener("SELECT_PRODUCT",onPreviewProduct);
            events.removeEventListener("CWE_ROOM_CHANGED",onRoomChanged);
            events.removeEventListener("CWE_SET_PREVIEWER_STUFFDATA",onStuffDataSet);
            events.removeEventListener("CWSE_VALUE_CHANGED",onSpinnerEvent);
            events.removeEventListener("TOTAL_PRICE_WIDGET_INITIALIZED",onTotalPriceWidgetInitialized);
            HabbiconAssetManager.removeEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
            if(_SafeStr_5856 != null)
            {
               _SafeStr_5856.removeEventListener("WME_CLICK",onRotateAvatarLeft);
               _SafeStr_5856 = null;
            }
            if(_SafeStr_5720 != null)
            {
               _SafeStr_5720.removeEventListener("WME_CLICK",onRotateAvatarRight);
               _SafeStr_5720 = null;
            }
            if(_SafeStr_5681 != null)
            {
               _SafeStr_5681.removeEventListener("WME_CLICK",onTogglePreviewMagic);
               _SafeStr_5681 = null;
            }
            if(_SafeStr_5730 != null)
            {
               _SafeStr_5730.removeEventListener("WME_CLICK",onTogglePreviewZoom);
               _SafeStr_5730 = null;
            }
            setFloorFurnitureRotationAvailabilityMonitorEnabled(false);
            stopPreviewZoomAnimation();
            _catalog = null;
            _SafeStr_5454 = null;
            super.dispose();
            _SafeStr_8324 = null;
            _SafeStr_4783 = null;
            _SafeStr_4721 = null;
            _roomCanvasDisplayObject = null;
            _SafeStr_5535 = null;
            _SafeStr_8268 = null;
         }
      }
      
      override public function init() : Boolean
      {
         if(!super.init())
         {
            return false;
         }
         attachWidgetView("productViewWidget");
         if(!_isEmbedded)
         {
            _window.getChildAt(0).width = _window.width;
            _window.getChildAt(0).height = _window.height;
         }
         if(_window.tags.indexOf("2X") > -1)
         {
         }
         _SafeStr_8199 = _window.tags.indexOf("NO_ROOM_CANVAS") == -1;
         _SafeStr_5454 = null;
         _productName = _window.findChildByName("ctlg_product_name");
         _productName.caption = "";
         _SafeStr_6902 = _window.findChildByName("ctlg_description");
         _SafeStr_6902.caption = "";
         _SafeStr_7011 = _window.findChildByName("tradeable_icon") as IStaticBitmapWrapperWindow;
         if(_SafeStr_7011 != null)
         {
            _SafeStr_7011.visible = false;
         }
         _SafeStr_7274 = _window.findChildByName("recyclable_icon") as IStaticBitmapWrapperWindow;
         if(_SafeStr_7274 != null)
         {
            _SafeStr_7274.visible = false;
         }
         (_productName as ITextWindow).textColor = 0;
         (_SafeStr_6902 as ITextWindow).textColor = 0;
         _SafeStr_4699 = _window.findChildByName("ctlg_teaserimg_1") as _SafeCls_2133;
         _SafeStr_4783 = _window.findChildByName("room_canvas_container") as _SafeCls_1828;
         if(_SafeStr_4783 != null)
         {
            _SafeStr_4783.visible = false;
            _SafeStr_4705 = _SafeStr_4783.findChildByName("room_canvas") as _SafeCls_1729;
            if(_SafeStr_4705 != null && _catalog.roomPreviewer != null)
            {
               _SafeStr_4783.procedure = roomCanvasContainerProcedure;
               refreshRoomCanvasBinding(true);
            }
            else
            {
               _SafeStr_4783 = null;
               _SafeStr_4705 = null;
            }
         }
         _SafeStr_5856 = _window.findChildByName("rotate_avatar_left");
         if(_SafeStr_5856 != null)
         {
            _SafeStr_5856.visible = false;
            _SafeStr_5856.addEventListener("WME_CLICK",onRotateAvatarLeft);
         }
         _SafeStr_5720 = _window.findChildByName("rotate_avatar_right");
         if(_SafeStr_5720 != null)
         {
            _SafeStr_5720.visible = false;
            _SafeStr_5720.addEventListener("WME_CLICK",onRotateAvatarRight);
         }
         _SafeStr_5681 = _window.findChildByName("toggle_preview_magic");
         if(_SafeStr_5681 != null)
         {
            _SafeStr_5681.visible = false;
            _SafeStr_5681.addEventListener("WME_CLICK",onTogglePreviewMagic);
         }
         _SafeStr_5730 = _window.findChildByName("toggle_preview_zoom");
         if(_SafeStr_5730 != null)
         {
            _SafeStr_5730.visible = false;
            _SafeStr_5730.addEventListener("WME_CLICK",onTogglePreviewZoom);
         }
         _SafeStr_5535 = _window.findChildByName("product_image_widget") as _SafeCls_2270;
         if(_SafeStr_5535 != null)
         {
            _SafeStr_8268 = _SafeStr_5535.widget as _SafeCls_2029;
            _SafeStr_5535.visible = false;
         }
         _SafeStr_8388 = new Point(_SafeStr_4699.x,_SafeStr_4699.y);
         _bundleGrid = _window.findChildByName("bundleGrid") as IItemGridWindow;
         if(_bundleGrid == null)
         {
            _SafeCls_51.log("[Product View Catalog Widget] Bundle Grid not initialized!");
         }
         var _loc2_:XmlAsset = page.viewer.catalog.assets.getAssetByName("gridItem") as XmlAsset;
         _gridItemLayout = _loc2_.content as XML;
         var _loc1_:BitmapDataAsset = page.viewer.catalog.assets.getAssetByName("ctlg_dyndeal_background") as BitmapDataAsset;
         _SafeStr_8324 = _loc1_.content as BitmapData;
         events.addEventListener("SELECT_PRODUCT",onPreviewProduct);
         events.addEventListener("CWE_ROOM_CHANGED",onRoomChanged);
         events.addEventListener("CWE_SET_PREVIEWER_STUFFDATA",onStuffDataSet);
         events.addEventListener("CWSE_VALUE_CHANGED",onSpinnerEvent);
         events.addEventListener("TOTAL_PRICE_WIDGET_INITIALIZED",onTotalPriceWidgetInitialized);
         return true;
      }
      
      private function refreshRoomCanvasBinding(param1:Boolean = false) : void
      {
         if(_SafeStr_4705 == null)
         {
            return;
         }
         var _loc3_:RoomPreviewer = _catalog.roomPreviewer;
         if(_loc3_ == null)
         {
            return;
         }
         _loc3_.disableUpdate = false;
         if(param1)
         {
            _loc3_.reset(false);
         }
         var _loc2_:DisplayObject = _loc3_.getRoomCanvas(_SafeStr_4705.width,_SafeStr_4705.height);
         if(_loc2_ != null)
         {
            bindRoomCanvasDisplayObject(_loc2_);
            applyRoomCanvasZoom();
         }
      }
      
      private function bindRoomCanvasDisplayObject(param1:DisplayObject) : void
      {
         if(_SafeStr_4705 == null || param1 == null)
         {
            return;
         }
         if(_SafeStr_4721 == null)
         {
            _SafeStr_4721 = new Sprite();
            _SafeStr_4721.mouseEnabled = false;
            _SafeStr_4721.mouseChildren = false;
            _SafeStr_4705.setDisplayObject(_SafeStr_4721);
            if(_previewZoomAnimationProgress != _previewZoomAnimationTargetProgress)
            {
               startPreviewZoomAnimation();
            }
            setFloorFurnitureRotationAvailabilityMonitorEnabled(_previewMode == 2);
         }
         _SafeStr_4721.scrollRect = new Rectangle(0,0,_SafeStr_4705.width,_SafeStr_4705.height);
         if(_roomCanvasDisplayObject != param1 || param1.parent != _SafeStr_4721)
         {
            if(_roomCanvasDisplayObject != null && _roomCanvasDisplayObject.parent == _SafeStr_4721)
            {
               _SafeStr_4721.removeChild(_roomCanvasDisplayObject);
            }
            if(param1.parent != null)
            {
               param1.parent.removeChild(param1);
            }
            _SafeStr_4721.addChild(param1);
            _roomCanvasDisplayObject = param1;
         }
      }
      
      private function onRoomChanged(param1:CatalogWidgetRoomChangedEvent) : void
      {
         refreshRoomCanvasBinding();
         if(_SafeStr_5782 != null)
         {
            onPreviewProduct(_SafeStr_5782);
         }
      }
      
      private function onRotateAvatarLeft(param1:WindowMouseEvent) : void
      {
         rotateCurrentPreview(1);
         param1.stopPropagation();
      }
      
      private function onRotateAvatarRight(param1:WindowMouseEvent) : void
      {
         rotateCurrentPreview(-1);
         param1.stopPropagation();
      }
      
      private function onTogglePreviewMagic(param1:WindowMouseEvent) : void
      {
         cyclePreviewAvatarAction();
         param1.stopPropagation();
      }
      
      private function onTogglePreviewZoom(param1:WindowMouseEvent) : void
      {
         togglePreviewZoom();
         param1.stopPropagation();
      }
      
      private function roomCanvasContainerProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         switch(param1.type)
         {
            case "WME_CLICK":
               if(_catalog.roomPreviewer != null)
               {
                  _catalog.roomPreviewer.changeRoomObjectState();
               }
               break;
            case "WME_UP":
            case "WME_OVER":
               _SafeStr_6858 = false;
               break;
            case "WME_DOWN":
               _SafeStr_6858 = true;
               break;
            case "WME_OUT":
               if(_SafeStr_6858)
               {
                  if(_catalog.isDraggable(_offer))
                  {
                     _catalog.requestSelectedItemToMover(this,_offer);
                  }
               }
               _SafeStr_6858 = false;
         }
      }
      
      private function onPreviewProduct(param1:SelectProductEvent) : void
      {
         var _loc30_:String = null;
         var _loc35_:BitmapData = null;
         var _loc29_:Point = null;
         var _loc4_:RoomPreviewer = null;
         var _loc2_:BundleProductContainer = null;
         var _loc26_:_SafeCls_1970 = null;
         var _loc8_:_SafeCls_2163 = null;
         var _loc21_:_SafeCls_2302 = null;
         var _loc17_:* = undefined;
         var _loc25_:Array = null;
         var _loc31_:String = null;
         var _loc24_:String = null;
         var _loc10_:String = null;
         var _loc23_:String = null;
         var _loc3_:String = null;
         var _loc36_:String = null;
         var _loc14_:_SafeCls_2302 = null;
         var _loc34_:_SafeCls_1793 = null;
         var _loc27_:String = null;
         var _loc15_:_SafeCls_63 = null;
         var _loc5_:_SafeCls_1828 = null;
         var _loc20_:* = 0;
         var _loc18_:BitmapData = null;
         var _loc9_:HabboCatalog = null;
         var _loc32_:_SafeCls_1793 = null;
         var _loc6_:Point = null;
         var _loc7_:_SafeCls_3138 = null;
         var _loc28_:_SafeCls_2715 = null;
         var _loc33_:int = 0;
         var _loc11_:Point = null;
         var _loc13_:int = 0;
         var _loc12_:Boolean = false;
         if(param1 == null)
         {
            return;
         }
         _SafeStr_5782 = param1;
         removeEffectSprites();
         var _loc16_:_SafeCls_1800;
         _offer = _loc16_ = param1.offer;
         if(_bundleGrid != null)
         {
            _bundleGrid.visible = false;
            _bundleGrid.destroyGridItems();
         }
         _productName.caption = _loc16_.localizationName;
         _SafeStr_6902.caption = _loc16_.localizationDescription;
         updateAvailabilityIndicators(_loc16_);
         if(_catalog.multiplePurchaseEnabled && _loc16_.bundlePurchaseAllowed && _SafeStr_9256)
         {
            setSpinnerToBundleRuleset();
            setBundleInfoWidgetToOffer(_loc16_);
            _SafeStr_8095 = false;
         }
         else
         {
            events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_HIDE"));
            events.dispatchEvent(new CatalogWidgetBundleDisplayExtraInfoEvent("CWPPEIE_HIDE"));
            _SafeStr_8095 = true;
         }
         if(_SafeStr_8095)
         {
            _SafeStr_5454 = _catalog.utils.showPriceOnProduct(_loc16_,_window,_SafeStr_5454,_SafeStr_4699,-6,false,6,page.acceptSeasonCurrencyAsCredits,page.acceptSeasonCurrencyAsCredits);
         }
         else if(_SafeStr_5454 != null)
         {
            _window.removeChild(_SafeStr_5454);
            _SafeStr_5454.dispose();
            _SafeStr_5454 = null;
         }
         if(_loc16_.badgeCode != null && _loc16_.badgeCode != "")
         {
            _catalog.utils.showExtraOnProduct(4,_loc16_.badgeCode,_window,6,44,false,false);
         }
         else if(_loc16_.extraChatStyleCode && _loc16_.extraChatStyleCode != "")
         {
            _catalog.utils.showExtraOnProduct(9,_loc16_.extraChatStyleCode,_window,6,44,false,false);
         }
         else if(ninjaEffectBundled(param1))
         {
            _catalog.utils.showAssetImageAsBadgeOnProduct("catalogue_effects_ninja",_window,6,44,true,false);
         }
         else
         {
            _catalog.utils.hideExtraFromProduct(_window);
         }
         if(_SafeStr_5535 != null)
         {
            _SafeStr_5535.visible = false;
         }
         if(_SafeCls_3399.hasProductImage(_loc16_.localizationId))
         {
            setPreviewFromAsset(_SafeCls_3399.PRODUCT_IMAGES[_loc16_.localizationId]);
            if(_SafeStr_4783 != null)
            {
               _SafeStr_4783.visible = false;
            }
         }
         else
         {
            _loc29_ = new Point(0,0);
            _loc4_ = _catalog.roomPreviewer;
            switch(_loc16_.pricingModel)
            {
               case "pricing_model_bundle":
                  _loc35_ = _SafeStr_8324.clone();
                  if(_bundleGrid != null)
                  {
                     _bundleGrid.visible = true;
                     _loc2_ = _loc16_.productContainer as BundleProductContainer;
                     _loc2_.populateItemGrid(_bundleGrid,_gridItemLayout);
                     _bundleGrid.scrollV = 0;
                  }
                  if(_SafeStr_4783 != null)
                  {
                     _SafeStr_4783.visible = false;
                  }
                  break;
               case "pricing_model_single":
               case "pricing_model_multi":
               case "pricing_model_furniture":
                  _loc26_ = _loc16_.product;
                  if(_SafeStr_4783 != null && _SafeStr_8199)
                  {
                     if(_loc26_.productType == "s" || _loc26_.productType == "i" || _loc26_.productType == "e")
                     {
                        _SafeStr_4783.visible = true;
                     }
                     else
                     {
                        _SafeStr_4783.visible = false;
                     }
                  }
                  if(_loc4_ != null && _SafeStr_4705 != null)
                  {
                     _loc4_.addViewOffset.y = _loc26_.isUniqueLimitedItem ? -15 : 0;
                     _loc4_.disableUpdate = false;
                  }
                  switch(_loc26_.productType)
                  {
                     case "s":
                        if(_loc4_ != null && _SafeStr_4705 != null)
                        {
                           if(!(_loc26_ == null || _loc26_.furnitureData == null))
                           {
                              if(_loc26_.furnitureData.category == 23)
                              {
                                 _loc21_ = _catalog.sessionDataManager.getFloorItemData(_loc26_.furnitureData.id);
                                 _loc17_ = new Vector.<int>(0);
                                 _loc25_ = _loc21_.customParams.split(",");
                                 for each(var _loc22_ in _loc25_)
                                 {
                                    if((page.viewer.catalog as HabboCatalog).avatarRenderManager.isValidFigureSetForGender(parseInt(_loc22_),(page.viewer.catalog as HabboCatalog).sessionDataManager.gender))
                                    {
                                       _loc17_.push(parseInt(_loc22_));
                                    }
                                 }
                                 _loc30_ = (page.viewer.catalog as HabboCatalog).avatarRenderManager.getFigureStringWithFigureIds((page.viewer.catalog as HabboCatalog).sessionDataManager.figure,(page.viewer.catalog as HabboCatalog).sessionDataManager.gender,_loc17_);
                                 _loc4_.addAvatarIntoRoom(_loc30_);
                                 applyPreviewAvatarDirection(_loc4_);
                                 applyPreviewAvatarAction(_loc4_);
                                 _loc13_ = 1;
                                 break;
                              }
                              _loc4_.addFurnitureIntoRoom(_loc26_.productClassId,new Vector3d(90,0,0),_overrideStuffData);
                              _loc13_ = 2;
                              _loc12_ = _loc4_.canRotatePreviewFurniture();
                           }
                           break;
                        }
                        _loc8_ = page.viewer.roomEngine.getFurnitureImage(_loc26_.productClassId,new Vector3d(90,0,0),64,this,0,_loc26_.extraParam,-1,-1,_overrideStuffData);
                        _loc16_.previewCallbackId = _loc8_.id;
                        break;
                     case "i":
                        if(_loc26_.furnitureData.category == 2 || _loc26_.furnitureData.category == 3 || _loc26_.furnitureData.category == 4)
                        {
                           _loc31_ = _catalog.roomEngine.getRoomStringValue(_catalog.roomEngine.activeRoomId,"room_wall_type");
                           _loc24_ = _catalog.roomEngine.getRoomStringValue(_catalog.roomEngine.activeRoomId,"room_floor_type");
                           _loc10_ = _catalog.roomEngine.getRoomStringValue(_catalog.roomEngine.activeRoomId,"room_landscape_type");
                           _loc31_ = _loc31_ && _loc31_.length > 0 ? _loc31_ : "101";
                           _loc24_ = _loc24_ && _loc24_.length > 0 ? _loc24_ : "101";
                           _loc10_ = _loc10_ && _loc10_.length > 0 ? _loc10_ : "1.1";
                           _loc4_.updateRoomWallsAndFloorVisibility(true,true);
                           _loc23_ = _loc26_.furnitureData.category == 3 ? _loc26_.extraParam : _loc24_;
                           _loc3_ = _loc26_.furnitureData.category == 2 ? _loc26_.extraParam : _loc31_;
                           _loc36_ = _loc26_.furnitureData.category == 4 ? _loc26_.extraParam : _loc10_;
                           _loc4_.updateObjectRoom(_loc23_,_loc3_,_loc36_);
                           if(_loc26_.furnitureData.category == 4)
                           {
                              _loc14_ = _catalog.getFurnitureDataByName("ads_twi_windw","i");
                              _loc4_.addWallItemIntoRoom(_loc14_.id,new Vector3d(90,0,0),_loc14_.customParams);
                           }
                           break;
                        }
                        if(_loc4_ != null && _SafeStr_4705 != null)
                        {
                           _loc4_.addWallItemIntoRoom(_loc26_.productClassId,new Vector3d(90,0,0),_loc26_.extraParam);
                           _loc13_ = _loc4_.canRotatePreviewWallItem() ? 3 : 0;
                           break;
                        }
                        _loc8_ = page.viewer.roomEngine.getWallItemImage(_loc26_.productClassId,new Vector3d(90,0,0),64,this,0,_loc26_.extraParam);
                        _loc16_.previewCallbackId = _loc8_.id;
                        break;
                     case "r":
                        _loc34_ = _catalog.avatarRenderManager.createAvatarImage(_loc26_.extraParam,"h",null);
                        _loc34_.appendAction("gest","sml");
                        _loc34_.setDirection("full",4);
                        _loc34_.setDirection("head",3);
                        _loc35_ = _loc34_.getCroppedImage("full");
                        break;
                     case "e":
                        if(_loc4_ != null && _SafeStr_4705 != null)
                        {
                           _loc27_ = (page.viewer.catalog as HabboCatalog).sessionDataManager.figure;
                           _loc4_.addAvatarIntoRoom(_loc27_,_loc26_.productClassId);
                           applyPreviewAvatarDirection(_loc4_);
                           applyPreviewAvatarAction(_loc4_);
                           _loc13_ = 1;
                           break;
                        }
                        _loc15_ = page.viewer.catalog.windowManager;
                        _loc5_ = _window.findChildByName("pixelsBackground") as _SafeCls_1828;
                        _loc20_ = 4291611852;
                        if(_loc5_ != null)
                        {
                           _loc5_.visible = true;
                           _loc20_ = uint(_loc5_.color);
                        }
                        _loc35_ = new BitmapData(_SafeStr_4699.width,_SafeStr_4699.height,false,_loc20_);
                        _loc18_ = null;
                        _loc9_ = page.viewer.catalog as HabboCatalog;
                        if(_loc9_.avatarRenderManager != null)
                        {
                           _loc30_ = _loc9_.sessionDataManager.figure;
                           _loc32_ = _loc9_.avatarRenderManager.createAvatarImage(_loc30_,"h");
                           if(_loc32_ != null)
                           {
                              _loc32_.setDirection("head",3);
                              _loc32_.initActionAppends();
                              _loc32_.appendAction("gest","sml");
                              _loc32_.appendAction("fx",_loc26_.productClassId);
                              _loc32_.endActionAppends();
                              _loc32_.updateAnimationByFrames(1);
                              _loc32_.updateAnimationByFrames(1);
                              _loc18_ = _loc32_.getImage("full",true);
                              _loc6_ = new Point(0,0);
                              if(_loc18_ != null)
                              {
                                 _loc7_ = _loc32_.avatarSpriteData;
                                 if(_loc7_ != null)
                                 {
                                 }
                                 _loc6_.x = (_loc35_.width - _loc18_.width) / 2;
                                 _loc6_.y = (_loc35_.height - _loc18_.height) / 2;
                                 for each(var _loc19_ in _loc32_.getSprites())
                                 {
                                    if(_loc19_.id == "avatar")
                                    {
                                       _loc28_ = _loc32_.getLayerData(_loc19_);
                                       _loc29_.x = _loc28_.dx;
                                       _loc29_.y = _loc28_.dy;
                                    }
                                 }
                              }
                              _loc33_ = 64;
                              _loc11_ = new Point((_loc18_.width - _loc33_) / 2,_loc18_.height - _loc33_ / 4);
                              addEffectSprites(_loc35_,_loc32_,_loc29_,_loc6_.add(_loc11_),false);
                              _loc35_.copyPixels(_loc18_,_loc18_.rect,_loc6_,null,null,true);
                              addEffectSprites(_loc35_,_loc32_,_loc29_,_loc6_.add(_loc11_));
                           }
                        }
                        if(_loc32_)
                        {
                           _loc32_.dispose();
                        }
                        break;
                     default:
                        if(ProductDisplayWrapper.isSupported(_loc26_.productType) && _SafeStr_5535 != null)
                        {
                           _SafeStr_5535.visible = true;
                           _SafeStr_8268.productInfo = new ProductDisplayWrapper(_loc26_);
                           break;
                        }
                        _SafeCls_51.log("[Product View Catalog Widget] Unknown Product Type: " + _loc26_.productType);
                        break;
                     case "habbicon":
                        _loc35_ = getHabbiconPreviewBitmap(_loc26_.extraParam);
                        if(_loc35_ == null)
                        {
                           HabbiconAssetManager.addEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
                           _loc35_ = new BitmapData(40,40,false,9408399);
                        }
                        break;
                     case "h":
                  }
                  if(_loc8_ != null)
                  {
                     _loc35_ = _loc8_.data;
                  }
                  break;
               default:
                  _SafeCls_51.log("[Product View Catalog Widget] Unknown pricing model" + _loc16_.pricingModel);
            }
            setPreviewImage(_loc35_,true,_loc29_);
         }
         setPreviewMode(_loc13_,_loc12_);
         if(_SafeStr_8199 && _loc4_ && _SafeStr_4705 && _SafeStr_4783 && _SafeStr_4705.visible && _SafeStr_4783.visible)
         {
            (_productName as ITextWindow).textColor = 4294967295;
            (_SafeStr_6902 as ITextWindow).textColor = 4294967295;
         }
         else
         {
            (_productName as ITextWindow).textColor = 4278190080;
            (_SafeStr_6902 as ITextWindow).textColor = 4278190080;
         }
         _window.invalidate();
      }
      
      private function rotateCurrentPreview(param1:int) : void
      {
         var _loc2_:RoomPreviewer = _catalog != null ? _catalog.roomPreviewer : null;
         if(_loc2_ == null)
         {
            return;
         }
         switch(_previewMode - 1)
         {
            case 0:
               rotatePreviewAvatar(param1,_loc2_);
               break;
            case 1:
               _loc2_.rotatePreviewFurniture(param1 > 0);
               break;
            case 2:
               _loc2_.rotatePreviewWallItem();
         }
      }
      
      private function rotatePreviewAvatar(param1:int, param2:RoomPreviewer) : void
      {
         if(_previewMode != 1 || param2 == null)
         {
            return;
         }
         if(_SafeStr_6071 == 3 && isDiagonalAvatarDirection(_SafeStr_5249 + param1))
         {
            param1 *= 2;
         }
         else if(_SafeStr_6071 == 4 && !isValidLayingDirection(_SafeStr_5249 + param1))
         {
            if(_SafeStr_5249 == 0)
            {
               param1 = 2;
            }
            else
            {
               param1 = -_SafeStr_5249;
            }
         }
         _SafeStr_5249 = normalizeAvatarDirection(_SafeStr_5249 + param1);
         _SafeStr_6949 = _SafeStr_5249;
         applyPreviewAvatarDirection(param2);
      }
      
      private function cyclePreviewAvatarAction() : void
      {
         var _loc1_:RoomPreviewer = _catalog != null ? _catalog.roomPreviewer : null;
         if(_previewMode != 1 || _loc1_ == null)
         {
            return;
         }
         _SafeStr_6071 = getNextPreviewAvatarAction(_SafeStr_6071);
         applyPreviewAvatarAction(_loc1_);
      }
      
      private function togglePreviewZoom() : void
      {
         if(_previewMode != 1)
         {
            return;
         }
         _SafeStr_6164 = _SafeStr_6164 == 1 ? 2 : 1;
         animatePreviewZoomToSelection();
         updatePreviewControls();
      }
      
      private function applyPreviewAvatarDirection(param1:RoomPreviewer) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.updateAvatarDirectionAndLocation(_SafeStr_5249,_SafeStr_6949,getPreviewAvatarLocation());
         param1.updatePreviewRoomView(true);
         param1.updateRoomEngine();
      }
      
      private function setPreviewMode(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:int = param1;
         if(!_SafeStr_8199 || _SafeStr_4783 == null || !_SafeStr_4783.visible)
         {
            _loc3_ = 0;
         }
         if(_previewMode == 1 && _loc3_ != 1)
         {
            resetPreviewAvatarDirection();
            resetPreviewAvatarAction();
            resetPreviewZoom();
            setPreviewZoomAnimationTarget(0,true);
         }
         if(_previewMode != 1 && _loc3_ == 1)
         {
            _SafeStr_6164 = 2;
            setPreviewZoomAnimationTarget(1,true);
         }
         _previewMode = _loc3_;
         _SafeStr_7085 = _previewMode == 2 && param2;
         setFloorFurnitureRotationAvailabilityMonitorEnabled(_previewMode == 2);
         if(_previewMode == 1 && _previewZoomAnimationProgress != _previewZoomAnimationTargetProgress)
         {
            animatePreviewZoomToSelection();
         }
         updatePreviewControls();
      }
      
      private function setFloorFurnitureRotationAvailabilityMonitorEnabled(param1:Boolean) : void
      {
         if(_SafeStr_4721 == null)
         {
            return;
         }
         if(param1)
         {
            if(!_SafeStr_4721.hasEventListener("enterFrame"))
            {
               _SafeStr_4721.addEventListener("enterFrame",onFloorFurnitureRotationAvailabilityFrame);
            }
         }
         else
         {
            _SafeStr_4721.removeEventListener("enterFrame",onFloorFurnitureRotationAvailabilityFrame);
         }
      }
      
      private function onFloorFurnitureRotationAvailabilityFrame(param1:Event) : void
      {
         var _loc2_:RoomPreviewer = _catalog != null ? _catalog.roomPreviewer : null;
         if(_previewMode != 2 || _loc2_ == null)
         {
            setFloorFurnitureRotationAvailabilityMonitorEnabled(false);
            return;
         }
         var _loc3_:Boolean = _loc2_.canRotatePreviewFurniture();
         if(_SafeStr_7085 != _loc3_)
         {
            _SafeStr_7085 = _loc3_;
            updatePreviewControls();
         }
      }
      
      private function updatePreviewControls() : void
      {
         var _loc3_:Boolean = _previewMode == 1;
         var _loc1_:Boolean = _previewMode != 0;
         var _loc2_:Boolean = _loc1_ && (_previewMode != 2 || _SafeStr_7085);
         setPreviewButtonState(_SafeStr_5856,_loc1_,_loc2_);
         setPreviewButtonState(_SafeStr_5720,_loc1_,_loc2_);
         setPreviewButtonState(_SafeStr_5681,_loc3_,_loc3_);
         setPreviewButtonState(_SafeStr_5730,_loc3_,_loc3_);
      }
      
      private function setPreviewButtonState(param1:_SafeCls_1728, param2:Boolean, param3:Boolean) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.visible = param2;
         if(param3)
         {
            param1.enable();
         }
         else
         {
            param1.disable();
         }
      }
      
      private function resetPreviewAvatarDirection() : void
      {
         _SafeStr_5249 = 2;
         _SafeStr_6949 = 3;
      }
      
      private function resetPreviewAvatarAction() : void
      {
         _SafeStr_6071 = 0;
      }
      
      private function getPreviewAvatarLocation() : Vector3d
      {
         switch(_SafeStr_6071 - 3)
         {
            case 0:
               return PREVIEW_SIT_OFFSETS;
            case 1:
               return PREVIEW_LAY_OFFSETS;
            default:
               return null;
         }
      }
      
      private function applyPreviewAvatarAction(param1:RoomPreviewer) : void
      {
         if(param1 == null)
         {
            return;
         }
         param1.updateObjectUserAction("figure_dance",0);
         param1.updateObjectUserAction("figure_expression",0);
         switch(_SafeStr_6071)
         {
            case 1:
               param1.updateUserPosture("mv");
               break;
            case 2:
               param1.updateUserPosture("std");
               param1.updateObjectUserAction("figure_dance",1);
               break;
            case 3:
               param1.updateUserPosture("sit");
               break;
            case 4:
               param1.updateUserPosture("lay");
               break;
            case 5:
               param1.updateUserPosture("std");
               param1.updateObjectUserAction("figure_expression",_SafeCls_2652.getExpressionId("wave"));
               break;
            default:
               param1.updateUserPosture("std");
         }
         param1.updateAvatarDirectionAndLocation(_SafeStr_5249,_SafeStr_6949,getPreviewAvatarLocation());
         param1.updatePreviewRoomView(true);
         param1.updateRoomEngine();
      }
      
      private function getNextPreviewAvatarAction(param1:int) : int
      {
         var _loc2_:int = param1;
         do
         {
            _loc2_ = (_loc2_ + 1) % 6;
         }
         while(isPreviewAvatarActionSkippedForDirection(_loc2_,_SafeStr_5249));
         return _loc2_;
      }
      
      private function isPreviewAvatarActionSkippedForDirection(param1:int, param2:int) : Boolean
      {
         return param1 == 3 && isDiagonalAvatarDirection(param2) || param1 == 4 && !isValidLayingDirection(param2);
      }
      
      private function resetPreviewZoom() : void
      {
         _SafeStr_6164 = 1;
      }
      
      private function animatePreviewZoomToSelection() : void
      {
         setPreviewZoomAnimationTarget(_SafeStr_6164 == 2 ? 1 : 0);
      }
      
      private function setPreviewZoomAnimationTarget(param1:Number, param2:Boolean = false) : void
      {
         param1 = Math.max(0,Math.min(1,param1));
         _previewZoomAnimationTargetProgress = param1;
         if(param2)
         {
            stopPreviewZoomAnimation();
            _previewZoomAnimationProgress = param1;
            _SafeStr_6041 = 0;
            _SafeStr_5669 = 0;
            _SafeStr_5553 = false;
            applyRoomCanvasZoom();
            return;
         }
         var _loc3_:Number = Math.abs(_previewZoomAnimationTargetProgress - _previewZoomAnimationProgress);
         if(_loc3_ <= 0)
         {
            stopPreviewZoomAnimation();
            _previewZoomAnimationProgress = _previewZoomAnimationTargetProgress;
            _SafeStr_5669 = 0;
            _SafeStr_5553 = false;
            applyRoomCanvasZoom();
            return;
         }
         _SafeStr_6041 = _loc3_;
         _SafeStr_5553 = true;
         startPreviewZoomAnimation();
      }
      
      private function startPreviewZoomAnimation() : void
      {
         if(_SafeStr_4721 == null || _SafeStr_4721.hasEventListener("enterFrame"))
         {
            return;
         }
         _SafeStr_4721.addEventListener("enterFrame",onPreviewZoomAnimationFrame);
      }
      
      private function stopPreviewZoomAnimation() : void
      {
         if(_SafeStr_4721 != null && _SafeStr_4721.hasEventListener("enterFrame"))
         {
            _SafeStr_4721.removeEventListener("enterFrame",onPreviewZoomAnimationFrame);
         }
      }
      
      private function onPreviewZoomAnimationFrame(param1:Event) : void
      {
         var _loc4_:Number = _previewZoomAnimationTargetProgress - _previewZoomAnimationProgress;
         var _loc2_:Number = Math.abs(_loc4_);
         if(_loc2_ <= 0.12)
         {
            _previewZoomAnimationProgress = _previewZoomAnimationTargetProgress;
            _SafeStr_5669 = 0;
            _SafeStr_5553 = false;
            stopPreviewZoomAnimation();
            applyRoomCanvasZoom();
            return;
         }
         if(_loc2_ > _SafeStr_6041)
         {
            _SafeStr_6041 = _loc2_;
         }
         var _loc5_:Number = Math.sin(3.141592653589793 * _loc2_ / _SafeStr_6041);
         var _loc3_:Number = _SafeStr_6041 / 9;
         var _loc7_:Number = 0.06 + (_loc3_ - 0.06) * _loc5_;
         if(_SafeStr_5553)
         {
            if(_loc7_ < _SafeStr_5669)
            {
               _loc7_ = _SafeStr_5669;
               if(_loc7_ > _loc2_)
               {
                  _loc7_ = _loc2_;
               }
            }
            else
            {
               _SafeStr_5553 = false;
            }
         }
         _SafeStr_5669 = _loc7_;
         var _temp_8:* = §§findproperty(_previewZoomAnimationProgress);
         _previewZoomAnimationProgress += _loc4_ > 0 ? _loc7_ : -_loc7_;
         applyRoomCanvasZoom();
      }
      
      private function applyRoomCanvasZoom() : void
      {
         if(_SafeStr_4705 == null || _roomCanvasDisplayObject == null)
         {
            return;
         }
         if(_SafeStr_4721 != null)
         {
            _SafeStr_4721.scrollRect = new Rectangle(0,0,_SafeStr_4705.width,_SafeStr_4705.height);
         }
         var _loc1_:Number = 1 + (2 - 1) * _previewZoomAnimationProgress;
         var _loc2_:Number = 41 * _previewZoomAnimationProgress;
         _roomCanvasDisplayObject.scaleX = _loc1_;
         _roomCanvasDisplayObject.scaleY = _loc1_;
         _roomCanvasDisplayObject.x = -(_SafeStr_4705.width * _loc1_ - _SafeStr_4705.width) / 2;
         _roomCanvasDisplayObject.y = -(_SafeStr_4705.height * _loc1_ - _SafeStr_4705.height) / 2 - _loc2_;
      }
      
      private function normalizeAvatarDirection(param1:int) : int
      {
         param1 %= 8;
         if(param1 < 0)
         {
            param1 += 8;
         }
         return param1;
      }
      
      private function isDiagonalAvatarDirection(param1:int) : Boolean
      {
         return normalizeAvatarDirection(param1) % 2 != 0;
      }
      
      private function isValidLayingDirection(param1:int) : Boolean
      {
         var _loc2_:int = normalizeAvatarDirection(param1);
         return _loc2_ == 0 || _loc2_ == 2;
      }
      
      private function updateAvailabilityIndicators(param1:_SafeCls_1800) : void
      {
         var _loc2_:_SafeCls_1970 = param1 != null ? param1.product : null;
         var _loc3_:_SafeCls_2302 = _loc2_ != null ? _loc2_.furnitureData : null;
         var _loc4_:Boolean = page == null || !page.isBuilderPage;
         var _loc5_:Boolean = _loc2_ != null && _loc3_ != null && (_loc2_.productType == "s" || _loc2_.productType == "i");
         if(_SafeStr_7011 != null)
         {
            _SafeStr_7011.visible = _loc4_ && _loc5_ && !_loc3_.tradeable;
         }
         if(_SafeStr_7274 != null)
         {
            _SafeStr_7274.visible = _loc4_ && _loc5_ && (!_loc3_.recyclable || !_loc3_.tradeable);
         }
      }
      
      private function onHabbiconAssetsLoaded(param1:Event) : void
      {
         HabbiconAssetManager.removeEventListener("habbicon_assets_loaded",onHabbiconAssetsLoaded);
         if(!disposed && _SafeStr_5782 != null)
         {
            onPreviewProduct(_SafeStr_5782);
         }
      }
      
      private function getHabbiconPreviewBitmap(param1:String) : BitmapData
      {
         var _loc2_:BitmapData = HabbiconAssetManager.getPreviewBitmap(int(param1),false);
         return _loc2_ != null ? _loc2_.clone() : null;
      }
      
      private function setBundleInfoWidgetToOffer(param1:_SafeCls_1800) : void
      {
         var _loc2_:ExtraInfoItemData = new ExtraInfoItemData(5);
         _loc2_.activityPointType = param1.activityPointType;
         _loc2_.priceActivityPoints = param1.priceInActivityPoints;
         _loc2_.priceCredits = param1.priceInCredits;
         _loc2_.priceSilver = param1.priceInSilver;
         _loc2_.badgeCode = param1.badgeCode;
         events.dispatchEvent(new CatalogWidgetBundleDisplayExtraInfoEvent("CWPPEIE_RESET",_loc2_));
      }
      
      private function setSpinnerToBundleRuleset() : void
      {
         if(_catalog.bundleDiscountEnabled)
         {
            events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_RESET",1,_catalog.utils.bundleDiscountFlatPriceSteps));
         }
         else
         {
            events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_RESET",1));
         }
         events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_SHOW"));
         if(_catalog.bundleDiscountRuleset != null)
         {
            events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_SET_MAX",_catalog.bundleDiscountRuleset.maxPurchaseSize));
         }
         events.dispatchEvent(new CatalogWidgetSpinnerEvent("CWSE_SET_MIN",1));
      }
      
      private function addEffectSprites(param1:BitmapData, param2:_SafeCls_1793, param3:Point, param4:Point, param5:Boolean = true) : void
      {
         var _loc9_:* = null;
         var _loc17_:int = 0;
         var _loc10_:_SafeCls_2715 = null;
         var _loc19_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc20_:int = 0;
         var _loc7_:String = null;
         var _loc6_:BitmapDataAsset = null;
         var _loc8_:BitmapData = null;
         var _loc18_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc11_:Matrix = null;
         for each(_loc9_ in param2.getSprites())
         {
            _loc17_ = int(_window.getChildIndex(_SafeStr_4699));
            _loc10_ = param2.getLayerData(_loc9_);
            _loc19_ = 0;
            _loc14_ = _loc9_.getDirectionOffsetX(param2.getDirection());
            _loc15_ = _loc9_.getDirectionOffsetY(param2.getDirection());
            _loc16_ = _loc9_.getDirectionOffsetZ(param2.getDirection());
            _loc20_ = 0;
            if(!param5)
            {
               if(_loc16_ >= 0)
               {
                  continue;
               }
            }
            else if(_loc16_ < 0)
            {
               continue;
            }
            if(_loc9_.hasDirections)
            {
               _loc20_ = param2.getDirection();
            }
            if(_loc10_ != null)
            {
               _loc19_ = _loc10_.animationFrame;
               _loc14_ += _loc10_.dx;
               _loc15_ += _loc10_.dy;
               _loc20_ += _loc10_.directionOffset;
            }
            if(_loc20_ < 0)
            {
               _loc20_ += 8;
            }
            if(_loc20_ > 7)
            {
               _loc20_ -= 8;
            }
            _loc7_ = param2.getScale() + "_" + _loc9_.member + "_" + _loc20_ + "_" + _loc19_;
            _loc6_ = param2.getAsset(_loc7_);
            if(_loc6_ != null)
            {
               _loc8_ = (_loc6_.content as BitmapData).clone();
               _loc18_ = 1;
               _loc12_ = param4.x - 1 * _loc6_.offset.x + _loc14_;
               _loc13_ = param4.y - 1 * _loc6_.offset.y + _loc15_;
               if(_loc9_.ink == 33)
               {
                  _loc11_ = new Matrix(1,0,0,1,_loc12_ - param3.x,_loc13_ - param3.y);
                  param1.draw(_loc8_,_loc11_,null,"add",null,false);
               }
               else
               {
                  param1.copyPixels(_loc8_,_loc8_.rect,new Point(_loc12_ - param3.x,_loc13_ - param3.y));
               }
            }
         }
      }
      
      private function removeEffectSprites() : void
      {
         for each(var _loc1_ in _effectSprites)
         {
            _window.removeChild(_loc1_);
            _loc1_.dispose();
            _loc1_ = null;
         }
         _effectSprites = [];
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
               setPreviewImage(param2,true);
               _loc3_.previewCallbackId = 0;
               break;
            }
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function setPreviewImage(param1:BitmapData, param2:Boolean, param3:Point = null) : void
      {
         var _loc4_:Point = null;
         if(_SafeStr_4699 != null && !window.disposed)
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
            _loc4_ = new Point((_SafeStr_4699.width - param1.width) / 2,(_SafeStr_4699.height - param1.height) / 2);
            _SafeStr_4699.bitmap.copyPixels(param1,param1.rect,_loc4_,null,null,true);
            _SafeStr_4699.invalidate();
            _SafeStr_4699.x = _SafeStr_8388.x;
            _SafeStr_4699.y = _SafeStr_8388.y;
            if(param3 != null)
            {
               _SafeStr_4699.x += param3.x;
               _SafeStr_4699.y += param3.y;
            }
         }
         if(param2)
         {
            param1.dispose();
         }
      }
      
      private function setPreviewFromAsset(param1:String) : void
      {
         if(!param1 || !page || !page.viewer || !page.viewer.catalog || !page.viewer.catalog.assets)
         {
            return;
         }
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
         if(!param1 || !page || !page.viewer || !page.viewer.catalog)
         {
            return;
         }
         var _loc4_:String = page.viewer.catalog.imageGalleryHost + param1 + ".gif";
         _SafeCls_51.log("[Product View Catalog Widget] Retrieve Product Preview Asset: " + _loc4_);
         var _loc2_:URLRequest = new URLRequest(_loc4_);
         if(!page.viewer.catalog.assets)
         {
            return;
         }
         var _loc3_:AssetLoaderStruct = page.viewer.catalog.assets.loadAssetFromFile(param1,_loc2_,"image/gif");
         if(!_loc3_)
         {
            return;
         }
         _loc3_.addEventListener("AssetLoaderEventComplete",onPreviewImageReady);
      }
      
      private function onPreviewImageReady(param1:AssetLoaderEvent) : void
      {
         var _loc2_:AssetLoaderStruct = param1.target as AssetLoaderStruct;
         if(_loc2_ != null)
         {
            setPreviewFromAsset(_loc2_.assetName);
            _loc2_.removeEventListener("AssetLoaderEventComplete",onPreviewImageReady);
         }
      }
      
      private function onStuffDataSet(param1:SetRoomPreviewerStuffDataEvent) : void
      {
         var _loc2_:RoomPreviewer = null;
         _overrideStuffData = param1.stuffData;
         if(_SafeStr_5782 != null)
         {
            _loc2_ = (page.viewer.catalog as HabboCatalog).roomPreviewer;
            if(_loc2_ != null)
            {
               _loc2_.reset(false);
            }
            onPreviewProduct(_SafeStr_5782);
         }
      }
      
      private function onSpinnerEvent(param1:CatalogWidgetSpinnerEvent) : void
      {
         var _loc2_:_SafeCls_1828 = null;
         if(param1.type == "CWSE_VALUE_CHANGED")
         {
            _loc2_ = window.findChildByName("price_box_new") as _SafeCls_1828;
            if(_loc2_ != null && _SafeStr_5782 != null)
            {
               _catalog.utils.showPriceInContainer(_loc2_,_SafeStr_5782.offer);
            }
         }
      }
      
      private function onTotalPriceWidgetInitialized(param1:Event) : void
      {
         _SafeStr_9256 = true;
      }
      
      override public function closed() : void
      {
         var _loc1_:RoomPreviewer = (page.viewer.catalog as HabboCatalog).roomPreviewer;
         if(_loc1_)
         {
            _loc1_.disableUpdate = true;
         }
         setPreviewMode(0);
      }
      
      public function onDragAndDropDone(param1:Boolean, param2:String) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1729 = "_-M1u"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1800 = "_-yR"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeCls_2029 = "_-US"
 * @identifier _SafeCls_2035 = "_-cP"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeCls_2652 = "_-91B"
 * @identifier _SafeCls_2715 = "_-gU"
 * @identifier _SafeCls_2805 = "_-U0"
 * @identifier _SafeCls_3138 = "_-FC"
 * @identifier _SafeCls_3399 = "_-RL"
 * @identifier _SafeStr_4699 = "_-g0"
 * @identifier _SafeStr_4705 = "_-u1T"
 * @identifier _SafeStr_4721 = "_-M1W"
 * @identifier _SafeStr_4783 = "_-t14"
 * @identifier _SafeStr_5249 = "_-nB"
 * @identifier _SafeStr_5454 = "_-n9"
 * @identifier _SafeStr_5535 = "_-k"
 * @identifier _SafeStr_5553 = "_-en"
 * @identifier _SafeStr_5669 = "_-7t"
 * @identifier _SafeStr_5681 = "_-ou"
 * @identifier _SafeStr_5720 = "_-Z2S"
 * @identifier _SafeStr_5730 = "_-mc"
 * @identifier _SafeStr_5782 = "_-yD"
 * @identifier _SafeStr_5856 = "_-z1E"
 * @identifier _SafeStr_6041 = "_-V1O"
 * @identifier _SafeStr_6071 = "_-J4"
 * @identifier _SafeStr_6164 = "_-ro"
 * @identifier _SafeStr_6858 = "_-w1i"
 * @identifier _SafeStr_6902 = "_-Bd"
 * @identifier _SafeStr_6949 = "_-1A"
 * @identifier _SafeStr_7011 = "_-u9"
 * @identifier _SafeStr_7085 = "_-B2J"
 * @identifier _SafeStr_7274 = "_-I1D"
 * @identifier _SafeStr_8095 = "_-F6"
 * @identifier _SafeStr_8199 = "_-ol"
 * @identifier _SafeStr_8268 = "_-x1T"
 * @identifier _SafeStr_8324 = "_-C2i"
 * @identifier _SafeStr_8388 = "_-11J"
 * @identifier _SafeStr_9256 = "_-b8"
 * @identifier _SafeStr_10704 = "_-F14"
 * @identifier _SafeStr_11079 = "_-E1B"
 */
