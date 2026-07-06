package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextualButtonPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class AdvancedSettingsWrapperPreset extends WiredUIPreset
   {
      
      private var _container:IItemListWindow;
      
      private var _button:TextualButtonPreset = null;
      
      private var _SafeStr_5761:WiredUIPreset = null;
      
      private var _SafeStr_5619:SimpleListViewPreset;
      
      private var _isExpanded:Boolean = false;
      
      private var _alwaysExpanded:Boolean = false;
      
      public function AdvancedSettingsWrapperPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:Array, param5:Boolean)
      {
         super(param1,param2,param3);
         _alwaysExpanded = param5;
         _container = param2.createLayout("vertical_list_view") as IItemListWindow;
         _container.spacing = param3.sectionSpacing;
         _SafeStr_5619 = _SafeStr_4640.createSimpleListView(true,param4);
         _SafeStr_5619.spacing = param3.sectionSpacing;
         _SafeStr_5619.backgroundColor = param3.advancedBackgroundColor;
         blendingBackgroundColor = param3.backgroundColor;
         if(!param5)
         {
            _button = _SafeStr_4640.createTextualButtonPreset("${wiredfurni.params.sources.expand}",expandOrCollapse);
            _SafeStr_5761 = _button.alignCenter();
            _container.addListItem(_SafeStr_5761.window);
         }
         else
         {
            expanded = true;
         }
      }
      
      public function set expanded(param1:Boolean) : void
      {
         if(_isExpanded != param1 && !(_alwaysExpanded && _isExpanded))
         {
            expandOrCollapse();
         }
      }
      
      private function expandOrCollapse() : void
      {
         if(_isExpanded)
         {
            _container.removeListItem(_SafeStr_5619.window);
            _isExpanded = false;
            blendingBackgroundColor = _SafeStr_4572.backgroundColor;
         }
         else
         {
            _container.addListItem(_SafeStr_5619.window);
            _isExpanded = true;
            blendingBackgroundColor = _SafeStr_4572.advancedBackgroundColor;
         }
         if(_button != null)
         {
            _button.text = _isExpanded ? "${wiredfurni.params.sources.collapse}" : "${wiredfurni.params.sources.expand}";
            _SafeStr_5761.resizeToWidth(_container.width);
         }
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
         if(_SafeStr_5761 != null)
         {
            _SafeStr_5761.resizeToWidth(param1);
         }
         _SafeStr_5619.resizeToWidth(param1);
      }
      
      override protected function get childPresets() : Array
      {
         if(_SafeStr_5761 == null)
         {
            return [_SafeStr_5619];
         }
         return [_SafeStr_5761,_SafeStr_5619];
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
         _button = null;
         _SafeStr_5761 = null;
         _SafeStr_5619 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_5619 = "_-Ex"
 * @identifier _SafeStr_5761 = "_-b9"
 */
