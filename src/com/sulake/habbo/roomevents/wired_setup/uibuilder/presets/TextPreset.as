package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TextPreset extends WiredUIPreset
   {
      
      private var _SafeStr_5527:TextParam;
      
      protected var _window:ITextWindow;
      
      public function TextPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:String, param5:TextParam)
      {
         super(param1,param2,param3);
         _SafeStr_5527 = param5;
         _window = createView();
         if(_SafeStr_5527.fontSize != -1)
         {
            _window.fontSize = _SafeStr_5527.fontSize;
         }
         if(_SafeStr_5527.textColor != 0)
         {
            _window.textColor = _SafeStr_5527.textColor;
         }
         _window.text = param4;
         initializeMode(param5);
      }
      
      protected function initializeMode(param1:TextParam) : void
      {
         if(param1.mode == 1)
         {
            _window.multiline = true;
            _window.wordWrap = true;
            _window.maxLines = param1.maxLines;
            if(param1.alignment != null)
            {
               _window.autoSize = param1.alignment;
            }
         }
         if(param1.mode == 2)
         {
            _window.overflowReplace = "...";
            _window.autoSize = "none";
         }
      }
      
      protected function createView() : ITextWindow
      {
         var _loc1_:ITextWindow = _SafeStr_4572.createTextView(_SafeStr_5527.bold);
         _loc1_.underline = _SafeStr_5527.underline;
         return _loc1_;
      }
      
      public function get text() : String
      {
         return _window.text;
      }
      
      public function set text(param1:String) : void
      {
         _window.text = param1;
      }
      
      override public function hasStaticWidth() : Boolean
      {
         return canStretch;
      }
      
      override public function get staticWidth() : int
      {
         if(canStretch)
         {
            return _window.width;
         }
         throw new Exception("Non stretching text has no static width");
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         if(!canStretch)
         {
            _window.width = param1;
         }
      }
      
      public function get canStretch() : Boolean
      {
         return _SafeStr_5527.mode == 0;
      }
      
      public function get width() : int
      {
         return _window.width;
      }
      
      public function get fontSize() : int
      {
         return (_window as ITextWindow).fontSize;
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
         _SafeStr_5527 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeStr_4572 = "_-R1b"
 * @identifier _SafeStr_5527 = "_-iW"
 */
