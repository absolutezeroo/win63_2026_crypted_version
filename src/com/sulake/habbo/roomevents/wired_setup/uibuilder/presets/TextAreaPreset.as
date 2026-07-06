package com.sulake.habbo.roomevents.wired_setup.uibuilder.presets
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.roomevents.HabboUserDefinedRoomEvents;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.PresetManager;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextAreaParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.TextParam;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.styles.WiredStyle;
   
   public class TextAreaPreset extends WiredUIPreset
   {
      
      private var _container:_SafeCls_1828;
      
      private var _SafeStr_5721:_SafeCls_1728;
      
      private var _SafeStr_4606:ITextFieldWindow;
      
      private var _SafeStr_5055:TextPreset;
      
      private var _SafeStr_4575:TextAreaParam;
      
      private var _SafeStr_7027:int;
      
      public function TextAreaPreset(param1:HabboUserDefinedRoomEvents, param2:PresetManager, param3:WiredStyle, param4:TextAreaParam)
      {
         super(param1,param2,param3);
         _container = param2.createLayout("growing_container_view") as _SafeCls_1828;
         _SafeStr_5721 = param3.createTextInputView();
         _SafeStr_4606 = _SafeStr_5721.findChildByName("field") as ITextFieldWindow;
         _SafeStr_7027 = _SafeStr_5721.width - _SafeStr_4606.width;
         _SafeStr_4575 = param4;
         if(param4.maxCharacters > 0)
         {
            _SafeStr_4606.maxChars = param4.maxCharacters;
         }
         _SafeStr_4606.text = _SafeStr_4575.initialText;
         _SafeStr_4606.multiline = true;
         _SafeStr_4606.wordWrap = param4.wordwrap;
         if(param4.width >= 0)
         {
            _SafeStr_5721.width = param4.width + _SafeStr_7027;
         }
         _SafeStr_5721.height = param4.height;
         if(param4.maxLines >= 0)
         {
            _SafeStr_4606.maxLines = param4.maxLines;
         }
         _SafeStr_4606.editable = param4.editable;
         _SafeStr_4606.restrict = param4.restrict;
         if(param4.tooltip != null)
         {
            _SafeStr_4606.toolTipCaption = param4.tooltip;
         }
         _container.addChild(_SafeStr_5721);
         if(param4.placeholder != null)
         {
            _SafeStr_5055 = param2.createText(param4.placeholder,new TextParam(1));
            _SafeStr_5055.window.blend = 0.5;
            _SafeStr_5055.window.tags.push("HALF_BLEND");
            _SafeStr_5055.window.x = _SafeStr_4606.x;
            _SafeStr_5055.window.y = _SafeStr_4606.y;
            _container.addChild(_SafeStr_5055.window);
         }
         _SafeStr_4606.addEventListener("WE_CHANGE",textHasChanged);
         textHasChanged(null);
      }
      
      private function textHasChanged(param1:_SafeCls_1884) : void
      {
         if(_SafeStr_5055)
         {
            _SafeStr_5055.visible = _SafeStr_4606.length == 0;
         }
         updateWarn();
      }
      
      public function get text() : String
      {
         return _SafeStr_4606.text.replace(/\n\r/g,"\n").replace(/\r/g,"\n");
      }
      
      public function set text(param1:String) : void
      {
         _SafeStr_4606.text = param1.replace(/\n/g,"\r");
         textHasChanged(null);
      }
      
      public function reset() : void
      {
         _SafeStr_4606.text = "";
         textHasChanged(null);
      }
      
      private function shouldShowWarn() : Boolean
      {
         var _loc2_:int = _SafeStr_4575.maxCharacters;
         if(_loc2_ <= 10)
         {
            return false;
         }
         var _loc1_:int = Math.min(30,Math.max(6,_loc2_ / 5));
         return _SafeStr_4606.text.length > _loc2_ - _loc1_;
      }
      
      private function updateWarn() : void
      {
         if(charLimitWarnArea == null)
         {
            return;
         }
         var _loc1_:Boolean = shouldShowWarn();
         charLimitWarnArea.visible = _loc1_;
         if(_loc1_)
         {
            limitText.text = _SafeStr_4606.text.length + "/" + _SafeStr_4575.maxCharacters;
         }
      }
      
      override public function resizeToWidth(param1:int) : void
      {
         super.resizeToWidth(param1);
         var _loc2_:int = int(_SafeStr_4575.width >= 0 ? _SafeStr_4575.width + _SafeStr_7027 : param1);
         _SafeStr_5721.width = _loc2_;
         if(_SafeStr_5055 != null)
         {
            _SafeStr_5055.resizeToWidth(_loc2_ - _SafeStr_7027);
         }
      }
      
      override public function get window() : _SafeCls_1728
      {
         return _container;
      }
      
      override protected function get childPresets() : Array
      {
         return _SafeStr_5055 == null ? [] : [_SafeStr_5055];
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
         _SafeStr_5055 = null;
         _SafeStr_4575 = null;
      }
      
      private function get charLimitWarnArea() : _SafeCls_1828
      {
         return _container.findChildByName("char_limit_warn") as _SafeCls_1828;
      }
      
      private function get limitText() : ITextWindow
      {
         return _container.findChildByName("limit_text") as ITextWindow;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4575 = "_-R1F"
 * @identifier _SafeStr_4606 = "_-7k"
 * @identifier _SafeStr_5055 = "_-X2m"
 * @identifier _SafeStr_5721 = "_-Q1d"
 * @identifier _SafeStr_7027 = "_-kd"
 */
