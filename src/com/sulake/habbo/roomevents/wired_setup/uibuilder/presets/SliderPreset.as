package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.SliderWindowControllerNew;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class SliderPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4836:SimpleListViewPreset;
      
      private var _SafeStr_5849:SliderWindowControllerNew;
      
      public function SliderPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Number = 0, param5:Number = 1, param6:Number = 0)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("container_view") as _SafeCls_1828;
         var _loc7_:_SafeCls_1828 = param3.createSlider();
         _SafeStr_5849 = new SliderWindowControllerNew(_loc7_,param4,param5,param6);
         _SafeStr_4836 = param2.createSimpleListView(false,[param2.createIconButtonPreset("left",_SafeStr_5849.moveSliderToLeft),wrapWindow(_loc7_),param2.createIconButtonPreset("right",_SafeStr_5849.moveSliderToRight)],true);
         _SafeStr_4836.spacing = param3.LRContainerSpacing;
         _container.addChild(_SafeStr_4836.window);
         _SafeStr_4836.window.x = param3.LRContainerMargin;
         _SafeStr_4836.window.y = param3.LRContainerTopBottomPadding;
      }
      
      public function set value(param1:int) : void
      {
         _SafeStr_5849.setValue(param1);
      }
      
      public function get value() : int
      {
         return _SafeStr_5849.getValue();
      }
      
      public function addEventListener(param1:String, param2:Function) : void
      {
         _SafeStr_5849.addEventListener(param1,param2);
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
         _SafeStr_4836.resizeToWidth(param1 - _SafeStr_4572.LRContainerMargin * 2);
         _container.height = _SafeStr_4836.window.height + 2 * _SafeStr_4572.LRContainerTopBottomPadding;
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
         _SafeStr_5849.dispose();
         _SafeStr_5849 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_4836 = "_-UL"
 * @identifier _SafeStr_5849 = "_-111"
 */
