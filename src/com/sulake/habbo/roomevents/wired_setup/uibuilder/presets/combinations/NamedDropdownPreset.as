package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations
{
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.common.advanced_dropdown.ExpandableDropdownOption;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.DropdownParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.DropdownPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.SimpleListViewPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class NamedDropdownPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_6284:SimpleListViewPreset;
      
      private var _SafeStr_4714:TextPreset;
      
      private var _SafeStr_5522:DropdownPreset;
      
      public function NamedDropdownPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:DropdownParam, param5:String, param6:Boolean = false)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("growing_container_view") as _SafeCls_1828;
         _SafeStr_4714 = param2.createText(param5,new TextParam(0,param6));
         _SafeStr_5522 = param2.createDropdown(param4);
         _SafeStr_4714.window.y = param3.namedDropdownOffset;
         _SafeStr_6284 = param2.createSimpleListView(false,[_SafeStr_4714,_SafeStr_5522],true);
         _container.addChild(_SafeStr_6284.window);
      }
      
      public function get selectedId() : int
      {
         return _SafeStr_5522.selectedId;
      }
      
      public function set selectedId(param1:int) : void
      {
         _SafeStr_5522.selectedId = param1;
      }
      
      public function get selected() : ExpandableDropdownOption
      {
         return _SafeStr_5522.selected;
      }
      
      public function reinit(param1:Vector.<ExpandableDropdownOption>, param2:int) : void
      {
         _SafeStr_5522.reinit(param1,param2);
      }
      
      public function reset() : void
      {
         _SafeStr_5522.reset();
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return _SafeStr_5522.hasStaticWidth();
      }
      
      override public function get staticWidth() : int
      {
         if(hasStaticWidth())
         {
            return _container.width;
         }
         throw new Exception("Named dropdown has no static width");
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_6284.resizeToWidth(param1);
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_6284];
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_6284.dispose();
         _SafeStr_6284 = null;
         _SafeStr_4714 = null;
         _SafeStr_5522 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4714 = "_-32F"
 * @identifier _SafeStr_5522 = "_-J2D"
 * @identifier _SafeStr_6284 = "_-S2O"
 */
