package com.sulake.habbo.roomevents.wired_trading
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.FooterPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.FramePreset;
   
   public class AbstractUbuntuWiredUI implements _SafeCls_47
   {
      
      private var _SafeStr_4995:FramePreset;
      
      private var _SafeStr_6152:FooterPreset;
      
      private var _roomEvents:HabboUserDefinedRoomEvents;
      
      private var _SafeStr_4640:PresetManager;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_8022:Boolean = false;
      
      public function AbstractUbuntuWiredUI(param1:HabboUserDefinedRoomEvents, param2:PresetManager)
      {
         super();
         _roomEvents = param1;
         _SafeStr_4640 = param2;
         _SafeStr_6152 = createFooterPreset();
      }
      
      protected function createFooterPreset() : FooterPreset
      {
         return presetManager.createFooterPreset(onSaveClicked,onCloseClicked);
      }
      
      public function get footerPreset() : FooterPreset
      {
         return _SafeStr_6152;
      }
      
      public function onSaveClicked() : void
      {
      }
      
      public function onCloseClicked() : void
      {
         hide();
      }
      
      public function isShowing() : Boolean
      {
         return _SafeStr_4995 != null && _SafeStr_4995.window.parent != null && _SafeStr_4995.window.visible;
      }
      
      public function get xOffsetFromCenter() : int
      {
         return 0;
      }
      
      protected function showFrame() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(!isShowing())
         {
            _loc1_ = _roomEvents.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.addChild(_SafeStr_4995.window);
            }
            if(!isRememberLocation || !_SafeStr_8022)
            {
               _SafeStr_4995.window.center();
               _SafeStr_4995.window.x += xOffsetFromCenter;
               _SafeStr_8022 = true;
            }
         }
         _SafeStr_4995.window.activate();
      }
      
      public function get window() : _SafeCls_1728
      {
         return _SafeStr_4995.window;
      }
      
      public function forgetLocation() : void
      {
         _SafeStr_8022 = false;
      }
      
      protected function get isRememberLocation() : Boolean
      {
         return false;
      }
      
      protected function get isBoundToParentRect() : Boolean
      {
         return false;
      }
      
      public function hide() : void
      {
         hideFrame();
      }
      
      protected function hideFrame() : void
      {
         var _loc1_:_SafeCls_1829 = null;
         if(isShowing())
         {
            _loc1_ = _roomEvents.windowManager.getDesktop(1);
            if(_loc1_ != null)
            {
               _loc1_.removeChild(_SafeStr_4995.window);
            }
         }
      }
      
      protected function set framePreset(param1:FramePreset) : void
      {
         _SafeStr_4995 = param1;
         if(isBoundToParentRect)
         {
            param1.window.setParamFlag(32,true);
         }
      }
      
      protected function get framePreset() : FramePreset
      {
         return _SafeStr_4995;
      }
      
      protected function get roomEvents() : HabboUserDefinedRoomEvents
      {
         return _roomEvents;
      }
      
      protected function get localization() : _SafeCls_85
      {
         return _roomEvents.localization;
      }
      
      protected function get presetManager() : PresetManager
      {
         return _SafeStr_4640;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_4995.dispose();
         _SafeStr_4995 = null;
         _SafeStr_6152 = null;
         _roomEvents = null;
         _SafeStr_4640 = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_4995 = "_-n1k"
 * @identifier _SafeStr_6152 = "_-c1A"
 * @identifier _SafeStr_8022 = "_-W2h"
 */
