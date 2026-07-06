package com.sulake.habbo.avatar.wardrobe
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.display.BitmapData;
   import flash.geom.Point;
   
   public class OutfitView
   {
      
      private var _windowManager:_SafeCls_63;
      
      private var _SafeStr_5517:_SafeCls_76;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4702:_SafeCls_2133;
      
      private var _gradient:IStaticBitmapWrapperWindow;
      
      private var _button:_SafeCls_2013;
      
      private var _bgColor:int;
      
      private var _SafeStr_9845:int;
      
      private var _gradientColor:int;
      
      private var _SafeStr_9696:int;
      
      private var _active:Boolean;
      
      public function OutfitView(param1:_SafeCls_63, param2:_SafeCls_76, param3:Boolean)
      {
         super();
         _windowManager = param1;
         _SafeStr_5517 = param2;
         var _loc4_:XmlAsset = _SafeStr_5517.getAssetByName("Outfit") as XmlAsset;
         _window = _SafeCls_1828(_windowManager.buildFromXML(_loc4_.content as XML));
         if(_window != null)
         {
            _SafeStr_4702 = _window.findChildByName("bitmap") as _SafeCls_2133;
            _gradient = _window.findChildByName("outfit_gradient") as IStaticBitmapWrapperWindow;
            _gradient.visible = false;
            _button = _window.findChildByName("button") as _SafeCls_2013;
            if(!param3)
            {
               _button.disable();
            }
         }
      }
      
      public function dispose() : void
      {
         _windowManager = null;
         _SafeStr_5517 = null;
         if(_window)
         {
            _window.dispose();
         }
         _window = null;
         if(_SafeStr_4702)
         {
            _SafeStr_4702.dispose();
         }
         _SafeStr_4702 = null;
      }
      
      public function update(param1:BitmapData) : void
      {
         _SafeStr_4702.bitmap = new BitmapData(_SafeStr_4702.width,_SafeStr_4702.height,true,16777215);
         var _loc2_:int = (_SafeStr_4702.width - param1.width) / 2;
         var _loc3_:int = _SafeStr_4702.height - param1.height;
         _SafeStr_4702.bitmap.copyPixels(param1,param1.rect,new Point(_loc2_,_loc3_));
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      private function windowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728 = null) : void
      {
         if(param1.type != "WME_CLICK")
         {
            if(param1.type == "WME_OVER")
            {
               _window.color = 13421772;
            }
            else if(param1.type == "WME_OUT")
            {
               _window.color = 6710886;
            }
         }
      }
      
      private function updateBackgroundColors() : void
      {
         _button.color = _active ? _SafeStr_9845 : _bgColor;
         if(_gradientColor == -1)
         {
            _gradient.visible = false;
         }
         else
         {
            _gradient.color = _active ? _SafeStr_9696 : _gradientColor;
            _gradient.visible = true;
         }
      }
      
      public function setColors(param1:int, param2:int, param3:int, param4:int) : void
      {
         _bgColor = param1;
         _SafeStr_9845 = param2;
         _gradientColor = param3;
         _SafeStr_9696 = param4;
         updateBackgroundColors();
      }
      
      public function toggleActive(param1:Boolean) : void
      {
         _active = param1;
         updateBackgroundColors();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4702 = "_-M2v"
 * @identifier _SafeStr_5517 = "_-A17"
 * @identifier _SafeStr_9696 = "_-61Q"
 * @identifier _SafeStr_9845 = "_-x1J"
 */
