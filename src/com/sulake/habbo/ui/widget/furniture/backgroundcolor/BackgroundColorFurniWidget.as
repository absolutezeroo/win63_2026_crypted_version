package com.sulake.habbo.ui.widget.furniture.backgroundcolor
{
   import _SafePkg_2609._SafeCls_3281;
   import _SafePkg_2136._SafeCls_3952;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.FurnitureBackgroundColorWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_63;
   import com.sulake.room.utils.ColorConverter;
   import flash.display.BitmapData;
   
   public class BackgroundColorFurniWidget extends RoomWidgetBase
   {
      
      private static const PARAMETER_HUE:String = "hue";
      
      private static const PARAMETER_SATURATION:String = "saturation";
      
      private static const PARAMETER_LIGHTNESS:String = "lightness";
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_6628:int;
      
      private var _sliders:Vector.<BackgroundColorWidgetSlider> = new Vector.<BackgroundColorWidgetSlider>();
      
      private var _SafeStr_6701:int;
      
      private var _SafeStr_6829:int;
      
      private var _SafeStr_6793:int;
      
      public function BackgroundColorFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76 = null, param4:_SafeCls_85 = null)
      {
         super(param1,param2,param3,param4);
         this.handler.widget = this;
      }
      
      public function get handler() : FurnitureBackgroundColorWidgetHandler
      {
         return _SafeStr_4574 as FurnitureBackgroundColorWidgetHandler;
      }
      
      override public function dispose() : void
      {
         destroyWindow();
         super.dispose();
      }
      
      public function open(param1:int, param2:int, param3:int, param4:int) : void
      {
         _SafeStr_6628 = param1;
         _SafeStr_6701 = Math.max(param2,0);
         _SafeStr_6829 = Math.max(param3,0);
         _SafeStr_6793 = Math.max(param4,0);
         createWindow();
      }
      
      public function setParameterCallback(param1:String, param2:int) : void
      {
         switch(param1)
         {
            case "hue":
               _SafeStr_6701 = param2;
               break;
            case "saturation":
               _SafeStr_6829 = param2;
               break;
            case "lightness":
               _SafeStr_6793 = param2;
         }
         renderColorPreview();
      }
      
      private function createWindow() : void
      {
         if(!_window)
         {
            _window = _SafeCls_2110(windowManager.buildFromXML(assets.getAssetByName("background_color_ui_xml").content as XML));
            _window.procedure = windowProcedure;
            _window.center();
            _sliders.push(new BackgroundColorWidgetSlider(this,"hue",_SafeCls_1828(_window.findChildByName("hue_container")),_SafeStr_6701));
            _sliders.push(new BackgroundColorWidgetSlider(this,"saturation",_SafeCls_1828(_window.findChildByName("saturation_container")),_SafeStr_6829));
            _sliders.push(new BackgroundColorWidgetSlider(this,"lightness",_SafeCls_1828(_window.findChildByName("lightness_container")),_SafeStr_6793));
         }
      }
      
      private function destroyWindow() : void
      {
         for each(var _loc1_ in _sliders)
         {
            _loc1_.dispose();
         }
         _sliders = new Vector.<BackgroundColorWidgetSlider>();
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function renderColorPreview() : void
      {
         if(_window == null)
         {
            return;
         }
         var _loc3_:_SafeCls_2133 = _SafeCls_2133(_window.findChildByName("color_preview_bitmap"));
         var _loc2_:BitmapData = new BitmapData(_loc3_.width,_loc3_.height,false);
         var _loc1_:uint = ColorConverter.hslToRGB(((_SafeStr_6701 & 0xFF) << 16) + ((_SafeStr_6829 & 0xFF) << 8) + (_SafeStr_6793 & 0xFF));
         _loc2_.fillRect(_loc2_.rect,_loc1_);
         _loc3_.bitmap = _loc2_;
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param2 != null && param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "apply_button":
                  handler.container.connection.send(new _SafeCls_3281(_SafeStr_6628,_SafeStr_6701,_SafeStr_6829,_SafeStr_6793));
                  break;
               case "on_off_button":
                  handler.container.connection.send(new _SafeCls_3952(_SafeStr_6628));
                  break;
               case "header_button_close":
                  destroyWindow();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_3281 = "_-J2q"
 * @identifier _SafeCls_3952 = "_-X2s"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_6628 = "_-fh"
 * @identifier _SafeStr_6701 = "_-H16"
 * @identifier _SafeStr_6793 = "_-22l"
 * @identifier _SafeStr_6829 = "_-e1Y"
 */
