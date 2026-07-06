package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class BitmapViewPreset extends WiredUIPreset
   {
      
      private var _window:_SafeCls_2133;
      
      private var _width:int;
      
      private var _SafeStr_4970:int;
      
      public function BitmapViewPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle)
      {
         super(param1,param2,param3);
         _window = param2.createLayout("bitmap_wrapper_view") as _SafeCls_2133;
      }
      
      public function get bitmapWindow() : _SafeCls_2133
      {
         return _window;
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
         return _width;
      }
      
      public function setBitmapSize(param1:int, param2:int) : void
      {
         _width = param1;
         _SafeStr_4970 = param2;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _window.width = _width;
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
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeStr_4970 = "_-12n"
 */
