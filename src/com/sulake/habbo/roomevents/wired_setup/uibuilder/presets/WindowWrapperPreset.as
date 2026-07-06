package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class WindowWrapperPreset extends WiredUIPreset
   {
      
      private var _window:_SafeCls_1728;
      
      private var _staticWidth:Boolean;
      
      public function WindowWrapperPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:_SafeCls_1728, param5:Boolean)
      {
         super(param1,param2,param3);
         _window = param4;
         _staticWidth = param5;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return _staticWidth;
      }
      
      override public function get staticWidth() : int
      {
         if(!_staticWidth)
         {
            return -1;
         }
         return _window.width;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _window.width = param1;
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
 */
