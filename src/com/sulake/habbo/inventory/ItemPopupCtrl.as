package com.sulake.habbo.inventory
{
   import _SafePkg_1971.JSONDecoder;
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets.loaders.AssetLoaderEvent;
   import com.sulake.core.assets.loaders.BitmapFileLoader;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.*;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.utils.StringUtil;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.habbo.window.widgets.ILimitedItemPreviewOverlayWidget;
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   import com.sulake.habbo.window.widgets._SafeCls_2029;
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.utils.Timer;
   
   public class ItemPopupCtrl
   {
      
      public static const _SafeStr_10908:int = 1;
      
      public static const LOCATION_RIGHT:int = 2;
      
      private static const BOUNDS_MARGIN:int = -5;
      
      private static const OPEN_DELAY_MS:int = 250;
      
      private static const CLOSE_DELAY_MS:int = 100;
      
      private static const IMAGE_MAX_WIDTH:int = 180;
      
      private static const IMAGE_MAX_HEIGHT:int = 200;
      
      private var _SafeStr_5236:Timer = new Timer(250,1);
      
      private var _hideDelayTimer:Timer = new Timer(100,1);
      
      private var _assets:_SafeCls_76;
      
      private var _SafeStr_4631:_SafeCls_1828;
      
      private var _parent:_SafeCls_1828;
      
      private var _SafeStr_8490:int = 2;
      
      private var _SafeStr_6151:BitmapData;
      
      private var _SafeStr_6232:BitmapData;
      
      private var _inventory:HabboInventory;
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_7304:Boolean = false;
      
      public function ItemPopupCtrl(param1:_SafeCls_1828, param2:_SafeCls_76, param3:_SafeCls_63, param4:HabboInventory)
      {
         super();
         if(param1 == null || param2 == null)
         {
            throw new Error("Null pointers passed as argument!");
         }
         _SafeStr_4631 = param1;
         _SafeStr_4631.visible = false;
         _assets = param2;
         _windowManager = param3;
         _SafeStr_5236.addEventListener("timer",onDisplayTimer);
         _hideDelayTimer.addEventListener("timer",onHideTimer);
         _inventory = param4;
         var _loc5_:BitmapDataAsset = _assets.getAssetByName("popup_arrow_right_png") as BitmapDataAsset;
         if(_loc5_ != null && _loc5_.content != null)
         {
            _SafeStr_6232 = _loc5_.content as BitmapData;
         }
         _loc5_ = _assets.getAssetByName("popup_arrow_left_png") as BitmapDataAsset;
         if(_loc5_ != null && _loc5_.content != null)
         {
            _SafeStr_6151 = _loc5_.content as BitmapData;
         }
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5236 != null)
         {
            _SafeStr_5236.removeEventListener("timer",onDisplayTimer);
            _SafeStr_5236.stop();
            _SafeStr_5236 = null;
         }
         if(_hideDelayTimer != null)
         {
            _hideDelayTimer.removeEventListener("timer",onHideTimer);
            _hideDelayTimer.stop();
            _hideDelayTimer = null;
         }
         _assets = null;
         _SafeStr_4631 = null;
         _parent = null;
         _SafeStr_6151 = null;
         _SafeStr_6232 = null;
      }
      
      public function updateContent(param1:_SafeCls_1828, param2:String, param3:BitmapData = null, param4:IProductDisplayInfo = null, param5:IStuffData = null, param6:int = 2, param7:Boolean = false) : void
      {
         var _loc16_:String = null;
         var _loc13_:String = null;
         var _loc11_:String = null;
         var _loc12_:ILimitedItemPreviewOverlayWidget = null;
         if(_SafeStr_4631 == null)
         {
            return;
         }
         if(param1 == null)
         {
            return;
         }
         if(param3 == null)
         {
            param3 = new BitmapData(1,1,true,16777215);
         }
         if(_parent != null)
         {
            _parent.removeChild(_SafeStr_4631);
         }
         _parent = param1;
         _SafeStr_8490 = param6;
         _SafeStr_7304 = false;
         var _loc14_:ITextWindow = ITextWindow(_SafeStr_4631.findChildByName("item_name_text"));
         if(_loc14_)
         {
            _loc14_.text = param2;
         }
         var _loc17_:_SafeCls_2270 = _SafeCls_2270(_SafeStr_4631.findChildByName("nft_image"));
         var _loc15_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_SafeStr_4631.findChildByName("nft_overlay_icon"));
         var _loc10_:_SafeCls_2270 = _SafeCls_2270(_SafeStr_4631.findChildByName("unique_item_overlay_widget"));
         var _loc9_:_SafeCls_2133 = _SafeStr_4631.findChildByName("item_image") as _SafeCls_2133;
         var _loc18_:_SafeCls_2029 = _loc17_.widget as _SafeCls_2029;
         if(param4 != null)
         {
            _loc17_.visible = true;
            _loc15_.visible = true;
            _loc10_.visible = false;
            _loc9_.visible = false;
            _loc18_.productInfo = param4;
            _SafeStr_4631.height = _loc17_.bottom + 28;
            return;
         }
         _loc17_.visible = false;
         _loc18_.clearPreviewer();
         _loc15_.visible = false;
         _loc9_.visible = true;
         if(param7 && _inventory)
         {
            _loc10_.visible = false;
            _loc9_.bitmap = new BitmapData(1,1,true,16777215);
            if(param5 != null)
            {
               _SafeStr_7304 = true;
               _loc16_ = param5.getJSONValue("id");
               if(!StringUtil.isBlank(_loc16_))
               {
                  loadExtraData(_loc16_);
               }
               else
               {
                  _loc13_ = param5.getJSONValue("w");
                  if(!StringUtil.isBlank(_loc13_))
                  {
                     _loc11_ = _inventory.getProperty("stories.image_url_base") + _loc13_;
                     loadImage(_loc11_);
                  }
               }
            }
            return;
         }
         var _loc8_:BitmapData = new BitmapData(Math.min(180,param3.width),Math.min(200,param3.height),true,16777215);
         _loc8_.copyPixels(param3,new Rectangle(0,0,_loc8_.width,_loc8_.height),new Point(0,0),null,null,true);
         _loc9_.bitmap = _loc8_;
         _loc9_.width = _loc9_.bitmap.width;
         _loc9_.height = _loc9_.bitmap.height;
         _loc9_.x = (_SafeStr_4631.width - _loc9_.width) / 2;
         _SafeStr_4631.height = _loc9_.bottom + 10;
         if(param5 != null && param5.uniqueSerialNumber > 0)
         {
            _loc12_ = ILimitedItemPreviewOverlayWidget(_loc10_.widget);
            _loc12_.serialNumber = param5.uniqueSerialNumber;
            _loc12_.seriesSize = param5.uniqueSeriesSize;
         }
         else
         {
            _loc10_.visible = false;
         }
      }
      
      private function loadExtraData(param1:String) : void
      {
         var _loc3_:String = _inventory.getProperty("extra_data_service_url") + param1;
         var _loc2_:URLLoader = new URLLoader(new URLRequest(_loc3_));
         _loc2_.addEventListener("complete",onExtraDataLoaded);
      }
      
      private function onExtraDataLoaded(param1:Event) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = URLLoader(param1.target).data;
         if(_SafeStr_7304 && !StringUtil.isBlank(_loc3_))
         {
            try
            {
               _loc2_ = new JSONDecoder(_loc3_,false).getValue();
               loadImage(_loc2_.url);
            }
            catch(error:Error)
            {
            }
         }
      }
      
      private function loadImage(param1:String) : void
      {
         var _loc2_:BitmapFileLoader = null;
         if(!StringUtil.isBlank(param1))
         {
            _loc2_ = new BitmapFileLoader("image/png",new URLRequest(param1));
            _loc2_.addEventListener("AssetLoaderEventComplete",onExtImageLoaded);
         }
      }
      
      private function onExtImageLoaded(param1:AssetLoaderEvent) : void
      {
         if(!_SafeStr_4631 || !_SafeStr_7304)
         {
            return;
         }
         var _loc4_:_SafeCls_2133 = _SafeStr_4631.findChildByName("item_image") as _SafeCls_2133;
         if(!_loc4_ || _assets == null)
         {
            return;
         }
         var _loc6_:DisplayObject = BitmapFileLoader(param1.target).content as DisplayObject;
         var _loc2_:BitmapData = new BitmapData(Math.min(180,_loc6_.width),Math.min(200,_loc6_.height),true,16777215);
         var _loc3_:Number = 180 / _loc6_.width;
         var _loc5_:Matrix = new Matrix();
         _loc5_.scale(_loc3_,_loc3_);
         _loc2_.draw(_loc6_,_loc5_);
         _loc4_.bitmap = _loc2_;
         _loc4_.width = _loc4_.bitmap.width;
         _loc4_.height = _loc4_.bitmap.height;
         _loc4_.x = (_SafeStr_4631.width - _loc4_.width) / 2;
         _SafeStr_4631.height = _loc4_.bottom + 10;
      }
      
      public function show() : void
      {
         _hideDelayTimer.reset();
         _SafeStr_5236.reset();
         if(_parent == null)
         {
            return;
         }
         _SafeStr_4631.visible = true;
         _parent.addChild(_SafeStr_4631);
         refreshArrow(_SafeStr_8490);
         switch(_SafeStr_8490 - 1)
         {
            case 0:
               _SafeStr_4631.x = -1 * _SafeStr_4631.width - -5;
               break;
            case 1:
               _SafeStr_4631.x = _parent.width + -5;
         }
         _SafeStr_4631.y = (_parent.height - _SafeStr_4631.height) / 2;
      }
      
      public function hide() : void
      {
         _SafeStr_4631.visible = false;
         _hideDelayTimer.reset();
         _SafeStr_5236.reset();
         if(_parent != null)
         {
            _parent.removeChild(_SafeStr_4631);
         }
      }
      
      public function showDelayed() : void
      {
         _hideDelayTimer.reset();
         _SafeStr_5236.reset();
         _SafeStr_5236.start();
      }
      
      public function hideDelayed() : void
      {
         _hideDelayTimer.reset();
         _SafeStr_5236.reset();
         _hideDelayTimer.start();
      }
      
      private function refreshArrow(param1:int = 2) : void
      {
         if(_SafeStr_4631 == null || Boolean(_SafeStr_4631.disposed))
         {
            return;
         }
         var _loc2_:_SafeCls_2133 = _SafeCls_2133(_SafeStr_4631.findChildByName("arrow_pointer"));
         if(!_loc2_)
         {
            return;
         }
         switch(param1 - 1)
         {
            case 0:
               _loc2_.bitmap = _SafeStr_6232.clone();
               _loc2_.width = _SafeStr_6232.width;
               _loc2_.height = _SafeStr_6232.height;
               _loc2_.y = (_SafeStr_4631.height - _SafeStr_6232.height) / 2;
               _loc2_.x = _SafeStr_4631.width - 1;
               break;
            case 1:
               _loc2_.bitmap = _SafeStr_6151.clone();
               _loc2_.width = _SafeStr_6151.width;
               _loc2_.height = _SafeStr_6151.height;
               _loc2_.y = (_SafeStr_4631.height - _SafeStr_6151.height) / 2;
               _loc2_.x = -1 * _SafeStr_6151.width + 1;
         }
         _loc2_.invalidate();
      }
      
      private function onDisplayTimer(param1:TimerEvent) : void
      {
         show();
      }
      
      private function onHideTimer(param1:TimerEvent) : void
      {
         hide();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2029 = "_-US"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafePkg_1971 = "_-31o"
 * @identifier _SafeStr_4631 = "_-F2N"
 * @identifier _SafeStr_5236 = "_-8W"
 * @identifier _SafeStr_6151 = "_-Ml"
 * @identifier _SafeStr_6232 = "_-2V"
 * @identifier _SafeStr_7304 = "_-OO"
 * @identifier _SafeStr_8490 = "_-k12"
 * @identifier _SafeStr_10908 = "_-L3"
 */
