package com.sulake.habbo.ui.widget.furniture.dimmer
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class DimmerViewAlphaSlider
   {
      
      private var _SafeStr_4550:DimmerView;
      
      private var _SafeStr_5368:_SafeCls_1828;
      
      private var _SafeStr_5960:BitmapData;
      
      private var _SafeStr_5888:BitmapData;
      
      private var _referenceWidth:int;
      
      private var _SafeStr_9255:int;
      
      private var _SafeStr_6132:int = 0;
      
      private var _SafeStr_6583:int = 255;
      
      public function DimmerViewAlphaSlider(param1:DimmerView, param2:_SafeCls_1828, param3:_SafeCls_76, param4:int = 0, param5:int = 255)
      {
         super();
         _SafeStr_4550 = param1;
         _SafeStr_5368 = param2;
         _SafeStr_6132 = param4;
         _SafeStr_6583 = param5;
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
      
      public function setValue(param1:int) : void
      {
         if(_SafeStr_5368 == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1728 = _SafeStr_5368.findChildByName("slider_button");
         if(_loc2_ != null)
         {
            _loc2_.x = getSliderPosition(param1);
         }
      }
      
      public function set min(param1:Number) : void
      {
         _SafeStr_6132 = param1;
         setValue(_SafeStr_4550.selectedBrightness);
      }
      
      public function set max(param1:Number) : void
      {
         _SafeStr_6583 = param1;
         setValue(_SafeStr_4550.selectedBrightness);
      }
      
      private function getSliderPosition(param1:int) : int
      {
         return int(_referenceWidth * ((param1 - _SafeStr_6132) / (_SafeStr_6583 - _SafeStr_6132)));
      }
      
      private function getValue(param1:Number) : int
      {
         return int(param1 / _referenceWidth * (_SafeStr_6583 - _SafeStr_6132)) + _SafeStr_6132;
      }
      
      private function buttonProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_UP" && param1.type != "WME_UP_OUTSIDE")
         {
            return;
         }
         _SafeStr_4550.selectedBrightness = getValue(param2.x);
      }
      
      private function displaySlider() : void
      {
         var _loc2_:_SafeCls_1828 = null;
         var _loc1_:_SafeCls_2133 = null;
         if(_SafeStr_5368 == null)
         {
            return;
         }
         _loc1_ = _SafeStr_5368.findChildByName("slider_base") as _SafeCls_2133;
         if(_loc1_ != null && _SafeStr_5960 != null)
         {
            _loc1_.bitmap = new BitmapData(_SafeStr_5960.width,_SafeStr_5960.height,true,16777215);
            _loc1_.bitmap.copyPixels(_SafeStr_5960,_SafeStr_5960.rect,new Point(0,0),null,null,true);
         }
         _loc2_ = _SafeStr_5368.findChildByName("slider_movement_area") as _SafeCls_1828;
         if(_loc2_ != null)
         {
            _loc1_ = _loc2_.findChildByName("slider_button") as _SafeCls_2133;
            if(_loc1_ != null && _SafeStr_5888 != null)
            {
               _loc1_.bitmap = new BitmapData(_SafeStr_5888.width,_SafeStr_5888.height,true,16777215);
               _loc1_.bitmap.copyPixels(_SafeStr_5888,_SafeStr_5888.rect,new Point(0,0),null,null,true);
               _loc1_.procedure = buttonProcedure;
               _referenceWidth = _loc2_.width - _loc1_.width;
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
         _loc2_ = BitmapDataAsset(param1.getAssetByName("dimmer_slider_base"));
         _SafeStr_5960 = BitmapData(_loc2_.content);
         _loc2_ = BitmapDataAsset(param1.getAssetByName("dimmer_slider_button"));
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
 * @identifier _SafeStr_6132 = "_-SY"
 * @identifier _SafeStr_6583 = "_-22T"
 * @identifier _SafeStr_9255 = "_-j1w"
 */
