package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.contracts
{
   import _SafePkg_3188.ChestItemType;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   import com.sulake.habbo.roomevents.wired_trading.chests.subcontrollers.views.ChestItemTypeRenderableWrapper;
   import com.sulake.habbo.window.widgets._SafeCls_3194;
   
   public class ChestItemIconPreviewerPreset extends WiredUIPreset
   {
      
      private var _window:_SafeCls_2254;
      
      private var _SafeStr_4718:ChestItemType;
      
      public function ChestItemIconPreviewerPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle)
      {
         super(param1,param2,param3);
         _window = param3.createProductIconPreviewer();
         (widgetWindow.widget as _SafeCls_3194).unknownImageUri = "";
      }
      
      public function set item(param1:ChestItemType) : void
      {
         _SafeStr_4718 = param1;
         var _loc2_:ChestItemTypeRenderableWrapper = null;
         if(param1 != null)
         {
            _loc2_ = new ChestItemTypeRenderableWrapper(param1);
         }
         (widgetWindow.widget as _SafeCls_3194).productInfo = _loc2_;
      }
      
      public function get item() : ChestItemType
      {
         return _SafeStr_4718;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return true;
      }
      
      override public function get staticWidth() : int
      {
         return _window.width;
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
      
      private function get widgetWindow() : _SafeCls_2270
      {
         return _window.findChildByName("icon_preview") as _SafeCls_2270;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3194 = "_-12K"
 * @identifier _SafePkg_3188 = "_-dR"
 * @identifier _SafeStr_4718 = "_-1J"
 */
