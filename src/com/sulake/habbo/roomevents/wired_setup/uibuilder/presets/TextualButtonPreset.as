package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TextualButtonPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_4714:TextPreset;
      
      private var _SafeStr_4791:Function;
      
      public function TextualButtonPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:Function)
      {
         super(param1,param2,param3);
         _SafeStr_4791 = param5;
         _container = param2.createLayout("growing_container_view") as _SafeCls_1828;
         _SafeStr_4714 = param2.createText(param4,new TextParam(0,false,0,true));
         _container.addChild(_SafeStr_4714.window);
         _container.addEventListener("WME_CLICK",onClick);
         _container.mouseThreshold = 0;
      }
      
      public function set text(param1:String) : void
      {
         _SafeStr_4714.text = param1;
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         _SafeStr_4791();
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         _container.width = param1;
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return true;
      }
      
      override public function get staticWidth() : int
      {
         return _container.width;
      }
      
      override protected function get childPresets() : Array
      {
         return [_SafeStr_4714];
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
         _SafeStr_4791 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4714 = "_-32F"
 * @identifier _SafeStr_4791 = "_-E21"
 */
