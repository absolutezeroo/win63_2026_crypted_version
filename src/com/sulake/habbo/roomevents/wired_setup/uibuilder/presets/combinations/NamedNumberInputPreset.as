package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.combinations
{
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.NumberInputParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.NumberInputPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.TextPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class NamedNumberInputPreset extends WiredUIPreset
   {
      
      private var _container:IItemListWindow;
      
      private var _SafeStr_4714:TextPreset;
      
      private var _SafeStr_5168:NumberInputPreset;
      
      public function NamedNumberInputPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:NumberInputParam, param5:String, param6:Boolean = false)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("horizontal_list_view") as IItemListWindow;
         _SafeStr_4714 = param2.createText(param5,new TextParam(0,param6));
         _SafeStr_4714.window.y = param3.namedTextYOffset;
         _SafeStr_5168 = param2.createNumberInput(param4);
         _SafeStr_4714.window.y = param3.namedInputOffset;
         _container.spacing = param3.genericHorizontalSpacing;
         _container.addListItem(_SafeStr_4714.window);
         _container.addListItem(_SafeStr_5168.window);
         _container.height = Math.max(_SafeStr_4714.window.height,_SafeStr_5168.window.height);
      }
      
      public function get value() : int
      {
         return _SafeStr_5168.value;
      }
      
      public function set value(param1:int) : void
      {
         _SafeStr_5168.value = param1;
      }
      
      public function reset() : void
      {
         _SafeStr_5168.reset();
      }
      
      public function set onValueChange(param1:Function) : void
      {
         _SafeStr_5168.onValueChange = param1;
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return _SafeStr_5168.hasStaticWidth();
      }
      
      override public function get staticWidth() : int
      {
         if(hasStaticWidth())
         {
            return _container.width;
         }
         throw new Exception("Named number input has no static width");
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _SafeStr_4714.resizeToWidth(_SafeStr_4714.width);
         _SafeStr_5168.resizeToWidth(param1 - _SafeStr_5168.window.x);
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_4714,_SafeStr_5168];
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
         _SafeStr_4714 = null;
         _SafeStr_5168 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4714 = "_-32F"
 * @identifier _SafeStr_5168 = "_-42g"
 */
