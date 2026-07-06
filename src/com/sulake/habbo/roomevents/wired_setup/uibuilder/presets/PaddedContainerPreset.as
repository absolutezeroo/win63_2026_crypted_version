package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class PaddedContainerPreset extends WiredUIPreset
   {
      
      protected var _window:_SafeCls_1828;
      
      private var _SafeStr_5146:WiredUIPreset;
      
      private var _SafeStr_5973:int;
      
      private var _top:int;
      
      private var _SafeStr_5887:int;
      
      private var _SafeStr_5909:int;
      
      private var _stretchMode:Boolean;
      
      private var _cachedWidth:int;
      
      private var _ignoreListeners:Boolean = false;
      
      public function PaddedContainerPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:WiredUIPreset, param5:int, param6:int, param7:int, param8:int, param9:_SafeCls_1828 = null, param10:Boolean = false)
      {
         super(param1,param2,param3);
         _SafeStr_5973 = param5;
         _top = param6;
         _SafeStr_5887 = param7;
         _SafeStr_5909 = param8;
         _stretchMode = param10;
         _window = param9;
         if(_window == null)
         {
            _window = param2.createLayout("growing_container_view") as _SafeCls_1828;
         }
         _window.addChild(param4.window);
         _SafeStr_5146 = param4;
         _SafeStr_5146.window.x = _SafeStr_5973;
         _SafeStr_5146.window.y = _top;
         _SafeStr_5146.window.addEventListener("WE_RESIZED",onResizeListener);
      }
      
      private function onResizeListener(param1:_SafeCls_1884) : void
      {
         if(_ignoreListeners)
         {
            return;
         }
         resizeToWidth(_cachedWidth);
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_5146];
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return _stretchMode;
      }
      
      override public function get staticWidth() : int
      {
         if(_stretchMode)
         {
            return _SafeStr_5146.window.width + _SafeStr_5973 + _SafeStr_5887;
         }
         return -1;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         _cachedWidth = param1;
         _ignoreListeners = true;
         if(_stretchMode)
         {
            param1 = staticWidth;
         }
         super.resizeToWidth(param1);
         _window.width = param1;
         _SafeStr_5146.resizeToWidth(param1 - _SafeStr_5973 - _SafeStr_5887);
         _window.height = _SafeStr_5146.window.height + _top + _SafeStr_5909;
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
 * @identifier _SafeStr_5887 = "_-hW"
 * @identifier _SafeStr_5909 = "_-DJ"
 * @identifier _SafeStr_5973 = "_-b1F"
 */
