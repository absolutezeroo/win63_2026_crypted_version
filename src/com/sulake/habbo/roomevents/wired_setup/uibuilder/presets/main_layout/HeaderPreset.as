package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.Util;
   import com.sulake.habbo.roomevents.wired_setup._SafeCls_2661;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class HeaderPreset extends WiredUIPreset
   {
      
      public static const _SafeStr_10768:int = 0;
      
      public static const _SafeStr_11319:int = 1;
      
      public static const BUTTON_MODE_VARIABLE_MENU:int = 2;
      
      public static const _SafeStr_10753:int = 3;
      
      private var _buttonMode:int;
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4836:SimpleListViewPreset;
      
      private var _button:WiredUIPreset;
      
      protected var _width:int;
      
      public function HeaderPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:_SafeCls_2661, param6:int, param7:Function, param8:Function, param9:Function)
      {
         super(param1,param2,param3);
         _buttonMode = param6;
         _container = param2.createLayout("container_view") as _SafeCls_1828;
         var _loc10_:Array = [];
         var _loc11_:WiredUIPreset = createTopHeaderElement(param4,param5);
         _loc10_.push(_loc11_);
         _button = null;
         if(param6 == 1)
         {
            _button = param2.createTextualButtonPreset(loc("wiredfurni.applysnapshot"),param7);
         }
         else if(param6 == 2)
         {
            _button = param2.createTextualButtonPreset(loc("wiredfurni.view_in_menu"),param8);
         }
         else if(param6 == 3)
         {
            _button = param2.createTextualButtonPreset(loc("wiredfurni.params.write_to_logs.view"),param9);
         }
         if(_button != null)
         {
            _button = _button.alignCenter();
            _loc10_.push(_button);
         }
         _SafeStr_4836 = param2.createSimpleListView(true,_loc10_);
         _container.addChild(_SafeStr_4836.window);
         _SafeStr_4836.window.x = _SafeStr_4572.headerMargin;
         _SafeStr_4836.window.y = _SafeStr_4572.headerMargin;
      }
      
      protected function createTopHeaderElement(param1:String, param2:_SafeCls_2661) : WiredUIPreset
      {
         return null;
      }
      
      public function updateName(param1:String) : void
      {
      }
      
      public function set buttonVisible(param1:Boolean) : void
      {
         if(_button.visible != param1)
         {
            _button.visible = param1;
            resizeToWidth(_width);
         }
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _width = param1;
         var _loc2_:int = _SafeStr_4572.headerMargin + (_button == null || !_button.visible ? _SafeStr_4572.headerMargin : _SafeStr_4572.headerBottomMarginWithLink);
         _SafeStr_4836.resizeToWidth(param1 - _SafeStr_4572.headerMargin * 2);
         _container.width = param1;
         _container.height = Util.getLowestPointList(_SafeStr_4836.window as IItemListWindow) + _loc2_;
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_4836];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _container.dispose();
         _container = null;
         _SafeStr_4836 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2661 = "_-P22"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_4836 = "_-UL"
 * @identifier _SafeStr_10753 = "_-2g"
 * @identifier _SafeStr_10768 = "_-Y1b"
 * @identifier _SafeStr_11319 = "_-g1f"
 */
