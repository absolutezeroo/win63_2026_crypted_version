package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.*;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements.MenuItem;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements._SafeCls_4019;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.elements._SafeCls_4499;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.menu.views.MenuItemView;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import flash.geom.Point;
   
   public class MenuPreset extends WiredUIPreset
   {
      
      public static const SPACER:_SafeCls_4019 = new _SafeCls_4499();
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_7510:IRegionWindow;
      
      private var _SafeStr_7042:_SafeCls_1728;
      
      private var _SafeStr_5687:Vector.<MenuItemView>;
      
      private var _SafeStr_7397:_SafeCls_1728;
      
      public function MenuPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array, param5:_SafeCls_1728)
      {
         var _loc6_:MenuItem = null;
         var _loc11_:_SafeCls_4499 = null;
         var _loc10_:MenuItemView = null;
         super(param1,param2,param3);
         _SafeStr_7397 = param5;
         _container = param3.createQuickMenu();
         var _loc9_:IItemListWindow = menuList;
         var _loc7_:int = _container.width - _loc9_.width;
         var _loc8_:int = _container.height - _loc9_.height;
         _SafeStr_7510 = _loc9_.removeListItem(_loc9_.findChildByName("menu_item_template")) as IRegionWindow;
         _SafeStr_7042 = _loc9_.removeListItem(_loc9_.findChildByName("spacer_template"));
         _SafeStr_5687 = new Vector.<MenuItemView>();
         var _loc12_:int = 0;
         for each(var _loc13_ in param4)
         {
            _loc6_ = _loc13_ as MenuItem;
            _loc11_ = _loc13_ as _SafeCls_4499;
            if(_loc6_ != null)
            {
               _loc10_ = new MenuItemView(this,_loc6_);
               _SafeStr_5687.push(_loc10_);
               _loc9_.addListItem(_loc10_.window);
               if(_loc10_.requestedMinWidth > _loc12_)
               {
                  _loc12_ = _loc10_.requestedMinWidth;
               }
            }
            else if(_loc11_ != null)
            {
               _loc9_.addListItem(_SafeStr_7042.clone());
            }
         }
         _container.width = _loc12_ + _loc7_ + param3.menuRightOffset;
         _container.height = _loc9_.height + _loc8_;
         _container.addEventListener("WE_DEACTIVATED",onDeactivate);
      }
      
      private function onDeactivate(param1:_SafeCls_1884) : void
      {
         requestClose();
      }
      
      public function requestOpen() : void
      {
         var _loc1_:_SafeCls_1829 = _roomEvents.windowManager.getDesktop(1);
         if(_loc1_ != null)
         {
            _loc1_.addChild(_container);
         }
         var _loc2_:Point = new Point();
         _SafeStr_7397.getGlobalPosition(_loc2_);
         _container.x = _loc2_.x;
         _container.y = _loc2_.y + _SafeStr_7397.height;
         _container.visible = true;
         _container.activate();
      }
      
      public function requestClose() : void
      {
         var _loc1_:_SafeCls_1829 = _roomEvents.windowManager.getDesktop(1);
         if(_loc1_ != null)
         {
            _loc1_.removeChild(_container);
         }
      }
      
      public function setSelected(param1:int, param2:Boolean) : void
      {
         _SafeStr_5687[param1].selected = param2;
      }
      
      public function getSelected(param1:int) : Boolean
      {
         return _SafeStr_5687[param1].selected;
      }
      
      public function setDisabled(param1:int, param2:Boolean) : void
      {
         _SafeStr_5687[param1].disabled = param2;
      }
      
      public function getDisabled(param1:int) : Boolean
      {
         return _SafeStr_5687[param1].disabled;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return false;
      }
      
      override public function get staticWidth() : int
      {
         return _container.width;
      }
      
      override protected function get childPresets() : Array
      {
         return [];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         for each(var _loc1_ in _SafeStr_5687)
         {
            _loc1_.dispose();
         }
         _SafeStr_5687 = null;
         _container.dispose();
         _container = null;
         _SafeStr_7510.dispose();
         _SafeStr_7510 = null;
         _SafeStr_7042.dispose();
         _SafeStr_7042 = null;
         _SafeStr_7397 = null;
      }
      
      private function get menuList() : IItemListWindow
      {
         return _container.findChildByName("menu_list") as IItemListWindow;
      }
      
      public function get menuItemTemplate() : IRegionWindow
      {
         return _SafeStr_7510;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_4019 = "_-21G"
 * @identifier _SafeCls_4499 = "_-W2F"
 * @identifier _SafeStr_5687 = "_-426"
 * @identifier _SafeStr_7042 = "_-j1a"
 * @identifier _SafeStr_7397 = "_-V12"
 * @identifier _SafeStr_7510 = "_-hV"
 */
