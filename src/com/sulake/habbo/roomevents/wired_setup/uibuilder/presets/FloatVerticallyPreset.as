package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class FloatVerticallyPreset extends WiredUIPreset
   {
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5158:WiredUIPreset;
      
      public function FloatVerticallyPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:WiredUIPreset)
      {
         super(param1,param2,param3);
         _window = param2.createLayout("container_view") as _SafeCls_1828;
         _SafeStr_5158 = param4;
         _window.addChild(_SafeStr_5158.window);
         _window.height = 1;
         _window.width = _SafeStr_5158.window.width;
         _SafeStr_5158.window.setParamFlag(16,false);
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return _SafeStr_5158.hasStaticWidth();
      }
      
      override public function get staticWidth() : int
      {
         return _SafeStr_5158.staticWidth;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         if(!_SafeStr_5158.hasStaticWidth())
         {
            _window.width = param1;
            _SafeStr_5158.resizeToWidth(param1);
         }
         else
         {
            _SafeStr_5158.resizeToWidth(_SafeStr_5158.staticWidth);
         }
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_5158];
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
         _SafeStr_5158 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_5158 = "_-21P"
 */
