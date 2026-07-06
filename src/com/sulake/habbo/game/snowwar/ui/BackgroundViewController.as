package com.sulake.habbo.game.snowwar.ui
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.game.snowwar.SnowWarEngine;
   import com.sulake.habbo.game.snowwar.utils.WindowUtils;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class BackgroundViewController implements _SafeCls_47
   {
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4581:SnowWarEngine;
      
      private var _background:_SafeCls_1828;
      
      public function BackgroundViewController(param1:SnowWarEngine)
      {
         super();
         _SafeStr_4581 = param1;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         _SafeStr_4581 = null;
         if(_background)
         {
            _background.dispose();
            _background = null;
         }
         _disposed = true;
      }
      
      public function get background() : _SafeCls_1728
      {
         if(!_background)
         {
            createView();
         }
         return _background;
      }
      
      private function createView() : void
      {
         var _loc1_:_SafeCls_1829 = _SafeStr_4581.windowManager.getDesktop(0);
         _background = WindowUtils.createWindow("snowwar_loading_background_xml",1) as _SafeCls_1828;
         _background.width = _loc1_.width;
         _background.height = _loc1_.height;
         _loc1_.addChildAt(_background,0);
         setBitmap("bg_sky","sky",_background);
         setBitmap("bg_sunshine","sunshine",_background);
         setBitmap("bg_vista_1","vista_1",_background,true);
         setBitmap("bg_vista_2","vista_2",_background,true);
         setBitmap("bg_vista_3","vista_3",_background,true);
      }
      
      private function setBitmap(param1:String, param2:String, param3:_SafeCls_1828, param4:Boolean = false) : void
      {
         var _loc8_:BitmapData = null;
         var _loc6_:int = 0;
         var _loc9_:BitmapDataAsset = _SafeStr_4581.assets.getAssetByName(param1) as BitmapDataAsset;
         var _loc7_:_SafeCls_2133 = param3.findChildByName(param2) as _SafeCls_2133;
         var _loc5_:BitmapData = _loc9_.content as BitmapData;
         if(param4)
         {
            _loc8_ = new BitmapData(param3.width,_loc5_.height,true,0);
            _loc6_ = 0;
            while(_loc6_ < param3.width / _loc5_.width + 1)
            {
               _loc8_.copyPixels(_loc5_,_loc5_.rect,new Point(_loc6_ * _loc5_.width,0));
               _loc6_++;
            }
            _loc7_.bitmap = _loc8_;
         }
         else
         {
            _loc7_.bitmap = _loc5_;
            _loc7_.disposesBitmap = false;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4581 = "_-S1W"
 */
