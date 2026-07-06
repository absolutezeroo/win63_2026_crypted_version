package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.AssetButtonParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class AssetButtonRowPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4652:SimpleListViewPreset;
      
      private var _SafeStr_4566:Vector.<AssetButtonPreset>;
      
      private var _SafeStr_5134:Array;
      
      public function AssetButtonRowPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array)
      {
         var _loc5_:AssetButtonPreset = null;
         var _loc6_:int = 0;
         super(param1,param2,param3);
         _SafeStr_4566 = new Vector.<AssetButtonPreset>();
         _SafeStr_5134 = [];
         for each(var _loc7_ in param4)
         {
            _loc5_ = param2.createAssetButtonPreset(_loc7_.assetName,_loc7_.tooltip,_loc7_.onClick);
            _SafeStr_4566.push(_loc5_);
            if(_loc7_.alignRight)
            {
               _SafeStr_5134.push(_loc5_.alignRight());
            }
            else
            {
               _SafeStr_5134.push(_loc5_);
            }
            if(_loc7_.isFollowedBySplitter)
            {
               _loc6_ = _loc5_.window.height;
               if(_loc6_ == 0)
               {
                  throw new Error("AssetButtonRowPreset requires button height to resolve splitter height");
               }
               _SafeStr_5134.push(new VerticalSplitterPreset(param1,param2,param3,_loc6_));
            }
         }
         _SafeStr_4652 = param2.createSimpleListView(false,_SafeStr_5134);
         _SafeStr_4652.spacing = param3.genericHorizontalSpacing;
         _container = param2.createLayout("growing_container_view") as _SafeCls_1828;
         _container.addChild(_SafeStr_4652.window);
      }
      
      public function get buttons() : Vector.<AssetButtonPreset>
      {
         return _SafeStr_4566;
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_4652.resizeToWidth(param1);
         _container.width = _SafeStr_4652.window.width;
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
         _SafeStr_4566 = null;
         _SafeStr_5134 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4566 = "_-p1u"
 * @identifier _SafeStr_4652 = "_-W2w"
 * @identifier _SafeStr_5134 = "_-eB"
 */
