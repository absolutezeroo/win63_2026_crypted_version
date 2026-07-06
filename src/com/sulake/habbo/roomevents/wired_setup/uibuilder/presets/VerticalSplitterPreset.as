package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class VerticalSplitterPreset extends WiredUIPreset
   {
      
      private static const SPLITTER_WIDTH:int = 1;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_4970:int;
      
      public function VerticalSplitterPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:int)
      {
         super(param1,param2,param3);
         _SafeStr_4970 = param4;
         _window = param2.createLayout("container_view") as _SafeCls_1828;
         _window.width = 1;
         _window.height = _SafeStr_4970;
         _window.background = true;
         _window.color = param3.verticalSplitterColor;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return true;
      }
      
      override public function get staticWidth() : int
      {
         return 1;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _window.width = 1;
         _window.height = _SafeStr_4970;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _window.dispose();
         _window = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4970 = "_-12n"
 */
