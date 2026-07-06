package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.applications
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.AssetButtonRowPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.CenteredContainerPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class FloorEditorPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4652:SimpleListViewPreset;
      
      private var _SafeStr_7539:AssetButtonRowPreset;
      
      private var _SafeStr_7813:FloorDrawingPreset;
      
      private var _SafeStr_7901:CenteredContainerPreset;
      
      public function FloorEditorPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:AssetButtonRowPreset, param5:FloorDrawingPreset)
      {
         super(param1,param2,param3);
         _SafeStr_7539 = param4;
         _SafeStr_7813 = param5;
         var _loc6_:_SafeCls_2254 = param2.createLayout("border_view") as _SafeCls_2254;
         _loc6_.color = param3.advancedBackgroundColor;
         _SafeStr_7901 = param2.createCenteredContainerPreset(_SafeStr_7813,5,_loc6_);
         _SafeStr_4652 = param2.createSimpleListView(true,[_SafeStr_7539,_SafeStr_7901]);
         _SafeStr_4652.spacing = param3.genericVerticalSpacing;
         _container = param2.createLayout("growing_container_view") as _SafeCls_1828;
         _container.addChild(_SafeStr_4652.window);
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_4652.resizeToWidth(param1);
         _container.width = param1;
         _container.height = _SafeStr_4652.window.height;
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_4652];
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
         _SafeStr_4652 = null;
         _SafeStr_7539 = null;
         _SafeStr_7813 = null;
         _SafeStr_7901 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_7539 = "_-p14"
 * @identifier _SafeStr_7813 = "_-123"
 * @identifier _SafeStr_7901 = "_-B12"
 */
