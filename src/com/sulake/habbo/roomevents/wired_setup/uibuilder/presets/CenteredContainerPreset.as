package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class CenteredContainerPreset extends WiredUIPreset
   {
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5146:WiredUIPreset;
      
      private var _topBottomMargin:int;
      
      private var _ignoreListeners:Boolean = false;
      
      public function CenteredContainerPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:WiredUIPreset, param5:int, param6:_SafeCls_1828 = null)
      {
         super(param1,param2,param3);
         _window = param6;
         if(_window == null)
         {
            _window = param2.createLayout("container_view") as _SafeCls_1828;
         }
         _window.addChild(param4.window);
         _SafeStr_5146 = param4;
         _SafeStr_5146.window.y = param5;
         _topBottomMargin = param5;
         _SafeStr_5146.window.addEventListener("WE_RESIZED",onResizeListener);
         if(!_SafeStr_5146.hasStaticWidth())
         {
            throw new Error("CenteredContainerPreset only works with static with children");
         }
      }
      
      private function onResizeListener(param1:_SafeCls_1884) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         resizeToWidth(_window.width);
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_5146];
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         _ignoreListeners = true;
         super.resizeToWidth(param1);
         _window.width = param1;
         _SafeStr_5146.resizeToWidth(_SafeStr_5146.staticWidth);
         _window.height = _SafeStr_5146.window.height + _topBottomMargin * 2;
         _SafeStr_5146.window.x = param1 / 2 - _SafeStr_5146.staticWidth / 2;
         _ignoreListeners = false;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         _SafeStr_5146.window.removeEventListener("WE_RESIZED",onResizeListener);
         super.dispose();
         _window.dispose();
         _window = null;
         _SafeStr_5146 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_5146 = "_-325"
 */
