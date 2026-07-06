package com.sulake.habbo.ui.widget.furniture.dimmer
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.display.BitmapData;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class DimmerView
   {
      
      private static const _SafeStr_10523:Number = 100;
      
      private static const _SafeStr_10928:Number = 100;
      
      private var _window:_SafeCls_1828;
      
      private var _tabContext:ITabContextWindow;
      
      private var _windowXML:XML;
      
      private var _SafeStr_4549:DimmerFurniWidget;
      
      private var _SafeStr_5334:DimmerViewColorGrid;
      
      private var _SafeStr_5455:DimmerViewAlphaSlider;
      
      private var _SafeStr_7073:int;
      
      private var _SafeStr_5635:int;
      
      private var _SafeStr_7433:int;
      
      public function DimmerView(param1:DimmerFurniWidget)
      {
         super();
         _SafeStr_4549 = param1;
      }
      
      public function get selectedBrightness() : int
      {
         return _SafeStr_7073;
      }
      
      public function get selectedColorIndex() : int
      {
         return _SafeStr_5635;
      }
      
      public function get selectedType() : int
      {
         return _SafeStr_7433;
      }
      
      public function dispose() : void
      {
         hideInterface();
         _SafeStr_4549 = null;
      }
      
      public function showInterface() : void
      {
         if(_window == null)
         {
            createWindow();
         }
         selectPreset(_SafeStr_4549.selectedPresetIndex);
         update();
      }
      
      public function update() : void
      {
         var _loc2_:String = null;
         if(_window == null || _SafeStr_4549 == null)
         {
            return;
         }
         var _loc1_:Boolean = _SafeStr_4549.isOn;
         var _loc3_:_SafeCls_1728 = _window.findChildByName("on_off_button");
         if(_loc3_ != null)
         {
            _loc2_ = _loc1_ ? "${widget.dimmer.button.off}" : "${widget.dimmer.button.on}";
            _loc3_.caption = _loc2_;
         }
         _loc3_ = _window.findChildByName("tabbedview");
         if(_loc3_ != null)
         {
            _loc3_.visible = _loc1_;
         }
         _loc3_ = _window.findChildByName("apply_button");
         if(_loc3_ != null)
         {
            _loc1_ ? _loc3_.enable() : _loc3_.disable();
         }
         _loc3_ = _window.findChildByName("off_border");
         if(_loc3_)
         {
            _loc3_.visible = !_loc1_;
         }
      }
      
      public function hideInterface() : void
      {
         if(_SafeStr_4549 != null)
         {
            _SafeStr_4549.removePreview();
         }
         if(_SafeStr_5334 != null)
         {
            _SafeStr_5334.dispose();
            _SafeStr_5334 = null;
         }
         if(_SafeStr_5455 != null)
         {
            _SafeStr_5455.dispose();
            _SafeStr_5455 = null;
         }
         _tabContext = null;
         if(_window != null)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function createWindow() : void
      {
         var _loc4_:_SafeCls_1728 = null;
         var _loc5_:_SafeCls_1728 = null;
         var _loc6_:int = 0;
         var _loc1_:ITabButtonWindow = null;
         var _loc3_:BitmapData = null;
         if(_SafeStr_4549 == null || _SafeStr_4549.windowManager == null || windowXML == null)
         {
            return;
         }
         _window = _SafeStr_4549.windowManager.createWindow("dimmerui_container","",4,0,0x020000 | 1,new Rectangle(100,100,2,2),null,0) as _SafeCls_1828;
         _window.buildFromXML(windowXML);
         _loc4_ = _window.findChildByTag("close");
         if(_loc4_ != null)
         {
            _loc4_.procedure = onWindowClose;
         }
         _loc4_ = _window.findChildByName("color_grid_container");
         if(_loc4_ != null)
         {
            _loc5_ = (_loc4_ as _SafeCls_1828).findChildByName("color_grid");
            if(_loc5_ != null)
            {
               _SafeStr_5334 = new DimmerViewColorGrid(this,_loc5_ as IItemGridWindow,_SafeStr_4549.windowManager,_SafeStr_4549.assets);
            }
         }
         _loc4_ = _window.findChildByName("brightness_container");
         if(_loc4_ != null)
         {
            _SafeStr_5455 = new DimmerViewAlphaSlider(this,_loc4_ as _SafeCls_1828,_SafeStr_4549.assets);
         }
         _tabContext = ITabContextWindow(_window.findChildByName("tab_context"));
         selectTab(_SafeStr_4549.selectedPresetIndex);
         _loc6_ = 0;
         while(_loc6_ < _tabContext.numTabItems)
         {
            _loc1_ = _tabContext.getTabItemAt(_loc6_);
            _loc1_.setParamFlag(1,true);
            _loc1_.procedure = onTabClick;
            _loc6_++;
         }
         _loc4_ = _window.findChildByName("type_checkbox");
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onMouseEvent);
         }
         _loc4_ = _window.findChildByName("apply_button");
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onMouseEvent);
         }
         _loc4_ = _window.findChildByName("on_off_button");
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onMouseEvent);
         }
         var _loc2_:_SafeCls_2133 = _window.findChildByName("off_image") as _SafeCls_2133;
         var _loc7_:BitmapDataAsset = _SafeStr_4549.assets.getAssetByName("dimmer_info") as BitmapDataAsset;
         if(_loc2_ != null && _loc7_ != null)
         {
            _loc2_.bitmap = new BitmapData(_loc2_.width,_loc2_.height);
            _loc3_ = _loc7_.content as BitmapData;
            if(_loc3_ != null)
            {
               _loc2_.bitmap.copyPixels(_loc3_,_loc3_.rect,new Point(0,0));
            }
         }
      }
      
      private function onMouseEvent(param1:WindowMouseEvent) : void
      {
         var _loc3_:_SafeCls_1857 = null;
         var _loc2_:_SafeCls_1728 = param1.target as _SafeCls_1728;
         var _loc4_:String;
         switch(_loc4_ = _loc2_.name)
         {
            case "type_checkbox":
               _loc3_ = param1.target as _SafeCls_1857;
               if(_loc3_ == null)
               {
                  return;
               }
               if(_loc3_.isSelected)
               {
                  selectedType = 2;
               }
               else
               {
                  selectedType = 1;
               }
               _SafeStr_4549.previewCurrentSetting();
               break;
            case "apply_button":
               _SafeStr_4549.storeCurrentSetting(true);
               break;
            case "cancel":
            case "close":
               hideInterface();
               break;
            case "on_off_button":
               _SafeStr_4549.changeRoomDimmerState();
         }
      }
      
      private function onTabClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WE_SELECTED")
         {
            return;
         }
         _SafeStr_4549.storeCurrentSetting(false);
         var _loc3_:int = param2.id;
         selectPreset(_loc3_);
      }
      
      private function onWindowClose(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WME_CLICK")
         {
            return;
         }
         hideInterface();
      }
      
      private function selectPreset(param1:int) : void
      {
         if(_SafeStr_4549 == null || _SafeStr_4549.presets == null || param1 < 0 || param1 >= _SafeStr_4549.presets.length)
         {
            return;
         }
         _SafeStr_4549.selectedPresetIndex = param1;
         var _loc2_:DimmerFurniWidgetPresetItem = _SafeStr_4549.presets[param1];
         if(_loc2_ == null)
         {
            return;
         }
         selectTab(param1);
         _SafeStr_7073 = _loc2_.light;
         if(_SafeStr_5455 != null)
         {
            _SafeStr_5455.setValue(_SafeStr_7073);
         }
         _SafeStr_5635 = colors.indexOf(_loc2_.color);
         if(_SafeStr_5334 != null)
         {
            _SafeStr_5334.setSelectedColorIndex(_SafeStr_5635);
         }
         selectedType = _loc2_.type;
         _SafeStr_4549.previewCurrentSetting();
      }
      
      private function selectTab(param1:int) : void
      {
         if(_tabContext == null)
         {
            return;
         }
         var _loc2_:_SafeCls_1728 = _tabContext.getTabItemAt(param1);
         if(_loc2_ != null)
         {
            _tabContext.selector.setSelected(_loc2_ as ISelectableWindow);
         }
      }
      
      private function getSelectedTabIndex() : int
      {
         if(_tabContext == null)
         {
            return -1;
         }
         var _loc1_:ISelectableWindow = _tabContext.selector.getSelected();
         return _tabContext.selector.getSelectableIndex(_loc1_);
      }
      
      private function get windowXML() : XML
      {
         if(_windowXML != null)
         {
            return _windowXML;
         }
         if(_SafeStr_4549 == null || _SafeStr_4549.assets == null || _SafeStr_4549.assets.getAssetByName("dimmer_ui") == null)
         {
            return null;
         }
         var _loc1_:XmlAsset = XmlAsset(_SafeStr_4549.assets.getAssetByName("dimmer_ui"));
         _windowXML = XML(_loc1_.content);
         return _windowXML;
      }
      
      public function get colors() : Array
      {
         if(_SafeStr_4549 == null)
         {
            return null;
         }
         return _SafeStr_4549.colors;
      }
      
      public function set selectedType(param1:int) : void
      {
         if(param1 != 1 && param1 != 2)
         {
            return;
         }
         _SafeStr_7433 = param1;
         var _loc2_:_SafeCls_1857 = _window.findChildByName("type_checkbox") as _SafeCls_1857;
         if(_loc2_ != null)
         {
            if(param1 == 2)
            {
               _loc2_.select();
            }
            else
            {
               _loc2_.unselect();
            }
         }
         if(_SafeStr_5455 != null)
         {
            _SafeStr_5455.min = _SafeStr_4549.minLights[param1 - 1];
         }
      }
      
      public function set selectedColorIndex(param1:int) : void
      {
         _SafeStr_5635 = param1;
         if(_SafeStr_5334 != null)
         {
            _SafeStr_5334.setSelectedColorIndex(param1);
         }
         _SafeStr_4549.previewCurrentSetting();
      }
      
      public function set selectedBrightness(param1:int) : void
      {
         _SafeStr_7073 = param1;
         if(_SafeStr_5455 != null)
         {
            _SafeStr_5455.setValue(param1);
         }
         _SafeStr_4549.previewCurrentSetting();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_5334 = "_-Sl"
 * @identifier _SafeStr_5455 = "_-f1J"
 * @identifier _SafeStr_5635 = "_-T1l"
 * @identifier _SafeStr_7073 = "_-AM"
 * @identifier _SafeStr_7433 = "_-Vb"
 * @identifier _SafeStr_10523 = "_-M2s"
 * @identifier _SafeStr_10928 = "_-WW"
 */
