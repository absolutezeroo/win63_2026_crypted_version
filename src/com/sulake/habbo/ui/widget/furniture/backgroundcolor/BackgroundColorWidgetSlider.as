package com.sulake.habbo.ui.widget.furniture.backgroundcolor
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BackgroundColorWidgetSlider
   {
      
      private static const _SafeStr_6132:int = 0;
      
      private static const _SafeStr_6583:int = 255;
      
      private var _SafeStr_4549:BackgroundColorFurniWidget;
      
      private var _SafeStr_5368:_SafeCls_1828;
      
      private var _SafeStr_6705:String;
      
      private var _SafeStr_5960:BitmapData;
      
      private var _SafeStr_5888:BitmapData;
      
      private var _referenceWidth:int;
      
      private var _SafeStr_9255:int;
      
      public function BackgroundColorWidgetSlider(param1:BackgroundColorFurniWidget, param2:String, param3:_SafeCls_1828, param4:int = 0)
      {
         var _loc5_:BitmapDataAsset = null;
         super();
         _SafeStr_4549 = param1;
         _SafeStr_6705 = param2;
         _SafeStr_5368 = param3;
         _loc5_ = BitmapDataAsset(param1.assets.getAssetByName("dimmer_slider_base"));
         _SafeStr_5960 = BitmapData(_loc5_.content);
         _loc5_ = BitmapDataAsset(param1.assets.getAssetByName("dimmer_slider_button"));
         _SafeStr_5888 = BitmapData(_loc5_.content);
         displaySlider();
         setValue(param4);
      }
      
      public function dispose() : void
      {
         _SafeStr_4549 = null;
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
      
      private function getSliderPosition(param1:int) : int
      {
         return int(_referenceWidth * ((param1 - 0) / (255 - 0)));
      }
      
      private function getValue(param1:Number) : int
      {
         return int(param1 / _referenceWidth * (255 - 0)) + 0;
      }
      
      private function buttonProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         _SafeStr_4549.setParameterCallback(_SafeStr_6705,getValue(param2.x));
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_5368 = "_-512"
 * @identifier _SafeStr_5888 = "_-UI"
 * @identifier _SafeStr_5960 = "_-n1P"
 * @identifier _SafeStr_6132 = "_-SY"
 * @identifier _SafeStr_6583 = "_-22T"
 * @identifier _SafeStr_6705 = "_-yx"
 * @identifier _SafeStr_9255 = "_-j1w"
 */
