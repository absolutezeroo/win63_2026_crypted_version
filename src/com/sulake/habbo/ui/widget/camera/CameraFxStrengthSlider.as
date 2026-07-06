package com.sulake.habbo.ui.widget.camera
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class CameraFxStrengthSlider
   {
      
      private var _SafeStr_4550:CameraPhotoLab;
      
      private var _SafeStr_5368:_SafeCls_1828;
      
      private var _SafeStr_5960:BitmapData;
      
      private var _SafeStr_5888:BitmapData;
      
      private var _activeBaseArea:_SafeCls_2133;
      
      private var _sliderBaseWidth:int;
      
      private var _referenceWidth:int;
      
      private var _SafeStr_9255:int = 0;
      
      public function CameraFxStrengthSlider(param1:CameraPhotoLab, param2:_SafeCls_1828, param3:_SafeCls_76)
      {
         super();
         _SafeStr_4550 = param1;
         _SafeStr_5368 = param2;
         storeAssets(param3);
         displaySlider();
      }
      
      public function dispose() : void
      {
         _SafeStr_4550 = null;
         _SafeStr_5368 = null;
         _SafeStr_5960 = null;
         _SafeStr_5888 = null;
      }
      
      public function disable() : void
      {
         _SafeStr_5368.visible = false;
      }
      
      public function enable() : void
      {
         _SafeStr_5368.visible = true;
      }
      
      public function getScale() : int
      {
         return _referenceWidth;
      }
      
      public function setValue(param1:int) : void
      {
         var _loc2_:_SafeCls_1728 = null;
         if(_SafeStr_5368 != null)
         {
            _loc2_ = _SafeStr_5368.findChildByName("slider_button");
            if(_loc2_ != null)
            {
               _loc2_.x = param1;
            }
         }
      }
      
      private function buttonProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WE_RELOCATED")
         {
            if(_activeBaseArea)
            {
               _activeBaseArea.width = param2.x / _referenceWidth * _sliderBaseWidth;
            }
         }
         else if(param1.type == "WME_UP" || param1.type == "WME_UP_OUTSIDE")
         {
            _SafeStr_4550.setSelectedFxValue(param2.x);
         }
      }
      
      private function shaftProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc3_:int = 0;
         if(param1.type == "WME_DOWN" && param2.name == "shaft_click_area")
         {
            _loc3_ = WindowMouseEvent(param1).localX - _SafeStr_9255;
            setValue(_loc3_);
            _SafeStr_4550.setSelectedFxValue(_loc3_);
         }
      }
      
      private function displaySlider() : void
      {
         var _loc3_:_SafeCls_1828 = null;
         var _loc2_:_SafeCls_2133 = null;
         if(_SafeStr_5368 == null)
         {
            return;
         }
         var _loc1_:IRegionWindow = _SafeStr_5368.findChildByName("shaft_click_area") as IRegionWindow;
         if(_loc1_)
         {
            _loc1_.procedure = shaftProcedure;
         }
         _loc2_ = _SafeStr_5368.findChildByName("slider_base") as _SafeCls_2133;
         if(_loc2_ != null && _SafeStr_5960 != null)
         {
            _sliderBaseWidth = _loc2_.width;
            _loc2_.bitmap = new BitmapData(_SafeStr_5960.width,_SafeStr_5960.height,true,16777215);
            _loc2_.bitmap.copyPixels(_SafeStr_5960,_SafeStr_5960.rect,new Point(0,0),null,null,true);
            _activeBaseArea = _loc2_;
         }
         _loc3_ = _SafeStr_5368.findChildByName("slider_movement_area") as _SafeCls_1828;
         if(_loc3_ != null)
         {
            _loc2_ = _loc3_.findChildByName("slider_button") as _SafeCls_2133;
            if(_loc2_ != null && _SafeStr_5888 != null)
            {
               _loc2_.bitmap = new BitmapData(_SafeStr_5888.width,_SafeStr_5888.height,true,16777215);
               _loc2_.bitmap.copyPixels(_SafeStr_5888,_SafeStr_5888.rect,new Point(0,0),null,null,true);
               _loc2_.procedure = buttonProcedure;
               _referenceWidth = _loc3_.width - _loc2_.width;
               _SafeStr_9255 = (_sliderBaseWidth - _referenceWidth) / 2;
            }
         }
      }
      
      private function storeAssets(param1:_SafeCls_76) : void
      {
         var _loc2_:BitmapDataAsset = null;
         if(param1 == null)
         {
            return;
         }
         _loc2_ = BitmapDataAsset(param1.getAssetByName("camera_fx_slider_bottom_active"));
         _SafeStr_5960 = BitmapData(_loc2_.content);
         _loc2_ = BitmapDataAsset(param1.getAssetByName("camera_fx_slider_button"));
         _SafeStr_5888 = BitmapData(_loc2_.content);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_5368 = "_-512"
 * @identifier _SafeStr_5888 = "_-UI"
 * @identifier _SafeStr_5960 = "_-n1P"
 * @identifier _SafeStr_9255 = "_-j1w"
 */
