package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class AlignCenterWrapperPreset extends WiredUIPreset
   {
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5158:WiredUIPreset;
      
      public function AlignCenterWrapperPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:WiredUIPreset)
      {
         super(param1,param2,param3);
         _window = param2.createLayout("container_view") as _SafeCls_1828;
         _SafeStr_5158 = param4;
         _window.addChild(_SafeStr_5158.window);
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         var _loc3_:int = 0;
         super.resizeToWidth(param1);
         _window.width = param1;
         if(_SafeStr_5158.hasStaticWidth())
         {
            _SafeStr_5158.resizeToWidth(_SafeStr_5158.staticWidth);
            _loc3_ = _SafeStr_5158.staticWidth;
         }
         else
         {
            _SafeStr_5158.resizeToWidth(param1);
            _loc3_ = _SafeStr_5158.window.width;
         }
         var _loc2_:int = Math.max(0,param1 / 2 - _loc3_ / 2);
         _SafeStr_5158.window.x = _loc2_;
         _window.height = _SafeStr_5158.window.height;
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
