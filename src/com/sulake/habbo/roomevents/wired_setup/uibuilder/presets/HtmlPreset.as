package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2117;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.HtmlTextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class HtmlPreset extends TextPreset
   {
      
      private var _SafeStr_5527:HtmlTextParam;
      
      public function HtmlPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:HtmlTextParam)
      {
         super(param1,param2,param3,param4,param5);
         _SafeStr_5527 = param5;
         (window as _SafeCls_2117).selectable = _SafeStr_5527.selectable;
      }
      
      override protected function createView() : ITextWindow
      {
         return _SafeStr_4572.createHtmlView();
      }
      
      override protected function initializeMode(param1:TextParam) : void
      {
         super.initializeMode(param1);
         _window.multiline = false;
      }
      
      override public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         super.dispose();
         _SafeStr_5527 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2117 = "_-O9"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_5527 = "_-iW"
 */
