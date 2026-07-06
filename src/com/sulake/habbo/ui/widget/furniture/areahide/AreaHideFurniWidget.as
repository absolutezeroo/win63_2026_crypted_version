package com.sulake.habbo.ui.widget.furniture.areahide
{
   import _SafePkg_2609._SafeCls_3376;
   import _SafePkg_2136._SafeCls_3952;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2013;
   import com.sulake.core.window.components._SafeCls_1857;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomAreaSelectionManager;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.ui.IRoomWidgetHandler;
   import com.sulake.habbo.ui.handler.FurnitureAreaHideWidgetHandler;
   import com.sulake.habbo.ui.widget.RoomWidgetBase;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class AreaHideFurniWidget extends RoomWidgetBase
   {
      
      private static var AUTO_SAVE:Boolean = true;
      
      private static var _textNames:Array = ["hidearea_info","areaselection_title","areaselection_info","options_title","invisibility_txt","invisibility_info","wallitems_txt","invert_txt","invert_info"];
      
      private var _SafeStr_5591:IRoomAreaSelectionManager;
      
      private var _window:_SafeCls_2110;
      
      private var _SafeStr_6800:int;
      
      private var _SafeStr_6008:Boolean;
      
      private var _SafeStr_6295:int;
      
      private var _SafeStr_6455:int;
      
      private var _width:int;
      
      private var _length:int;
      
      private var _SafeStr_6404:Boolean = false;
      
      private var _SafeStr_6486:Boolean = false;
      
      private var _SafeStr_5364:Boolean = false;
      
      public function AreaHideFurniWidget(param1:IRoomWidgetHandler, param2:_SafeCls_63, param3:_SafeCls_76, param4:_SafeCls_85, param5:IRoomEngine)
      {
         super(param1,param2,param3,param4);
         this.handler.widget = this;
         _SafeStr_5591 = param5.areaSelectionManager;
      }
      
      private static function disableElement(param1:Boolean, param2:_SafeCls_1728) : void
      {
         if(param1)
         {
            param2.disable();
         }
         else
         {
            param2.enable();
         }
      }
      
      public function get handler() : FurnitureAreaHideWidgetHandler
      {
         return _SafeStr_4574 as FurnitureAreaHideWidgetHandler;
      }
      
      override public function dispose() : void
      {
         destroyWindow();
         super.dispose();
      }
      
      public function open(param1:int, param2:Boolean, param3:int, param4:int, param5:int, param6:int, param7:Boolean, param8:Boolean, param9:Boolean) : void
      {
         _SafeStr_6800 = param1;
         _SafeStr_6008 = param2;
         _SafeStr_6295 = param3;
         _SafeStr_6455 = param4;
         _width = param5;
         _length = param6;
         createWindow();
         invisibilityCheckbox.isSelected = param7;
         wallItemsEnabledCheckbox.isSelected = param8;
         invertEnabledCheckbox.isSelected = param9;
         _SafeStr_6404 = false;
         _SafeStr_6486 = false;
         updateAreaSelecting();
         refreshUI();
      }
      
      private function get isActive() : Boolean
      {
         return _window != null && Boolean(_window.visible);
      }
      
      public function updateStatus(param1:int, param2:Boolean) : void
      {
         if(isActive && param1 == _SafeStr_6800 && param2 != _SafeStr_6008)
         {
            _SafeStr_6008 = param2;
            updateAreaSelecting();
            refreshUI();
         }
      }
      
      private function updateAreaSelecting() : void
      {
         if(!_SafeStr_6008)
         {
            if(!_SafeStr_5364)
            {
               _SafeStr_5364 = _SafeStr_5591.activate(onAreaSelected,"highlight_darken");
            }
            if(_SafeStr_5364)
            {
               _SafeStr_5591.setHighlight(_SafeStr_6295,_SafeStr_6455,_width,_length);
            }
         }
         else if(_SafeStr_5364)
         {
            _SafeStr_5591.deactivate();
            _SafeStr_5364 = false;
         }
      }
      
      private function createWindow() : void
      {
         if(!_window)
         {
            _window = _SafeCls_2110(windowManager.buildFromXML(assets.getAssetByName("area_hide_ui_xml").content as XML));
            _window.procedure = windowProcedure;
            invisibilityCheckbox.addEventListener("WE_SELECTED",onSettingsChanged);
            invisibilityCheckbox.addEventListener("WE_UNSELECTED",onSettingsChanged);
            wallItemsEnabledCheckbox.addEventListener("WE_SELECTED",onSettingsChanged);
            wallItemsEnabledCheckbox.addEventListener("WE_UNSELECTED",onSettingsChanged);
            invertEnabledCheckbox.addEventListener("WE_SELECTED",onSettingsChanged);
            invertEnabledCheckbox.addEventListener("WE_UNSELECTED",onSettingsChanged);
            applyButton.visible = !AUTO_SAVE;
            _window.center();
         }
         else
         {
            _window.visible = true;
         }
      }
      
      private function hideWindow() : void
      {
         if(_window)
         {
            _window.visible = false;
            if(_SafeStr_5364)
            {
               _SafeStr_5591.deactivate();
               _SafeStr_5364 = false;
            }
            _SafeStr_6800 = -1;
            _SafeStr_6008 = false;
            _SafeStr_6295 = 0;
            _SafeStr_6455 = 0;
            _width = 0;
            _length = 0;
         }
      }
      
      private function destroyWindow() : void
      {
         hideWindow();
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
      }
      
      private function refreshUI() : void
      {
         if(_SafeStr_6008)
         {
            onOffButton.caption = localizations.getLocalization("widget.areahide.button.off");
            disableContents(true);
         }
         else
         {
            onOffButton.caption = localizations.getLocalization("widget.areahide.button.on");
            disableContents(false);
            disableElement(!_SafeStr_6404,applyButton);
            disableElement(_SafeStr_6486 || !_SafeStr_5364,selectButton);
            disableElement(!_SafeStr_5364,clearButton);
         }
      }
      
      private function disableContents(param1:Boolean) : void
      {
         var _loc3_:ITextWindow = null;
         disableElement(param1,selectButton);
         disableElement(param1,clearButton);
         disableElement(param1,applyButton);
         disableElement(param1,invisibilityCheckbox);
         invisibilityCheckbox.blend = param1 ? 0.5 : 1;
         disableElement(param1,wallItemsEnabledCheckbox);
         wallItemsEnabledCheckbox.blend = param1 ? 0.5 : 1;
         disableElement(param1,invertEnabledCheckbox);
         invertEnabledCheckbox.blend = param1 ? 0.5 : 1;
         for each(var _loc2_ in _textNames)
         {
            _loc3_ = _window.findChildByName(_loc2_) as ITextWindow;
            _loc3_.blend = param1 ? 0.5 : 1;
         }
      }
      
      private function onAreaSelected(param1:int, param2:int, param3:int, param4:int) : void
      {
         _SafeStr_6295 = param1;
         _SafeStr_6455 = param2;
         _width = param3;
         _length = param4;
         _SafeStr_6486 = false;
         onSettingsChanged(null);
      }
      
      private function onClickSelect() : void
      {
         _SafeStr_6486 = true;
         _SafeStr_5591.startSelecting();
         refreshUI();
      }
      
      private function onClickClear() : void
      {
         _SafeStr_5591.clearHighlight();
      }
      
      private function onClickOnOff() : void
      {
         handler.container.connection.send(new _SafeCls_3952(_SafeStr_6800));
      }
      
      private function onClickApply() : void
      {
         if(!_SafeStr_6404 || AUTO_SAVE)
         {
            return;
         }
         updateData();
         applyButton.disable();
      }
      
      private function updateData() : void
      {
         handler.container.connection.send(new _SafeCls_3376(_SafeStr_6800,_SafeStr_6295,_SafeStr_6455,_width,_length,invisibilityCheckbox.isSelected,wallItemsEnabledCheckbox.isSelected,invertEnabledCheckbox.isSelected));
         _SafeStr_6404 = false;
      }
      
      private function onSettingsChanged(param1:_SafeCls_1884) : void
      {
         _SafeStr_6404 = true;
         if(AUTO_SAVE)
         {
            updateData();
         }
         refreshUI();
      }
      
      private function windowProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param2 != null && param1.type == "WME_CLICK")
         {
            switch(param2.name)
            {
               case "apply_button":
                  onClickApply();
                  break;
               case "on_off_button":
                  onClickOnOff();
                  break;
               case "select_button":
                  onClickSelect();
                  break;
               case "clear_button":
                  onClickClear();
                  break;
               case "header_button_close":
                  hideWindow();
            }
         }
      }
      
      private function get selectButton() : _SafeCls_2013
      {
         _window.deactivate();
         return _window.findChildByName("select_button") as _SafeCls_2013;
      }
      
      private function get clearButton() : _SafeCls_2013
      {
         return _window.findChildByName("clear_button") as _SafeCls_2013;
      }
      
      private function get applyButton() : _SafeCls_2013
      {
         return _window.findChildByName("apply_button") as _SafeCls_2013;
      }
      
      private function get onOffButton() : _SafeCls_2013
      {
         return _window.findChildByName("on_off_button") as _SafeCls_2013;
      }
      
      private function get invisibilityCheckbox() : _SafeCls_1857
      {
         return _window.findChildByName("invisiblity_checkbox") as _SafeCls_1857;
      }
      
      private function get wallItemsEnabledCheckbox() : _SafeCls_1857
      {
         return _window.findChildByName("wallitems_checkbox") as _SafeCls_1857;
      }
      
      private function get invertEnabledCheckbox() : _SafeCls_1857
      {
         return _window.findChildByName("invert_checkbox") as _SafeCls_1857;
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
 * @identifier _SafeCls_1857 = "_-U1F"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2013 = "_-RA"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_3376 = "_-hX"
 * @identifier _SafeCls_3952 = "_-X2s"
 * @identifier _SafePkg_2136 = "_-V2d"
 * @identifier _SafePkg_2609 = "_-S1v"
 * @identifier _SafeStr_4574 = "_-I1v"
 * @identifier _SafeStr_5364 = "_-U1U"
 * @identifier _SafeStr_5591 = "_-I1i"
 * @identifier _SafeStr_6008 = "_-D1n"
 * @identifier _SafeStr_6295 = "_-I5"
 * @identifier _SafeStr_6404 = "_-Yp"
 * @identifier _SafeStr_6455 = "_-62F"
 * @identifier _SafeStr_6486 = "_-Sz"
 * @identifier _SafeStr_6800 = "_-g1I"
 */
