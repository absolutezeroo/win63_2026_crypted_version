package com.sulake.habbo.navigator
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.geom.Point;
   
   public class TextFieldManager
   {
      
      private var _navigator:_SafeCls_94;
      
      private var _SafeStr_4680:ITextFieldWindow;
      
      private var _includeInfo:Boolean;
      
      private var _SafeStr_8059:String = "";
      
      private var _maxTextLen:int;
      
      private var _SafeStr_8613:Function;
      
      private var _SafeStr_10240:String = "";
      
      private var _errorPopup:_SafeCls_1828;
      
      private var _SafeStr_10274:Boolean;
      
      private var _orgTextBackgroundColor:uint;
      
      public function TextFieldManager(param1:_SafeCls_94, param2:ITextFieldWindow, param3:int = 1000, param4:Function = null, param5:String = null)
      {
         super();
         _navigator = param1;
         _SafeStr_4680 = param2;
         _maxTextLen = param3;
         param2.maxChars = param3;
         _SafeStr_8613 = param4;
         if(param5 != null)
         {
            _includeInfo = true;
            _SafeStr_8059 = param5;
            _SafeStr_4680.text = param5;
         }
         Util.setProcDirectly(_SafeStr_4680,onInputClick);
         _SafeStr_4680.addEventListener("WKE_KEY_DOWN",checkEnterPress);
         _SafeStr_4680.addEventListener("WE_CHANGE",checkMaxLen);
         this._SafeStr_10274 = _SafeStr_4680.textBackground;
         this._orgTextBackgroundColor = _SafeStr_4680.textBackgroundColor;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4680)
         {
            _SafeStr_4680.dispose();
            _SafeStr_4680 = null;
         }
         if(_errorPopup)
         {
            _errorPopup.dispose();
            _errorPopup = null;
         }
         _navigator = null;
      }
      
      public function checkMandatory(param1:String) : Boolean
      {
         if(!isInputValid())
         {
            displayError(param1);
            return false;
         }
         restoreBackground();
         return true;
      }
      
      public function restoreBackground() : void
      {
         _SafeStr_4680.textBackground = this._SafeStr_10274;
         _SafeStr_4680.textBackgroundColor = this._orgTextBackgroundColor;
      }
      
      public function displayError(param1:String) : void
      {
         _SafeStr_4680.textBackground = true;
         _SafeStr_4680.textBackgroundColor = 4294021019;
         if(this._errorPopup == null)
         {
            this._errorPopup = _SafeCls_1828(_navigator.getXmlWindow("nav_error_popup"));
            _navigator.refreshButton(this._errorPopup,"popup_arrow_down",true,null,0);
            _SafeCls_1828(_SafeStr_4680.parent).addChild(this._errorPopup);
         }
         var _loc4_:ITextWindow = ITextWindow(this._errorPopup.findChildByName("error_text"));
         _loc4_.text = param1;
         _loc4_.width = _loc4_.textWidth + 5;
         _errorPopup.findChildByName("border").width = _loc4_.width + 15;
         _errorPopup.width = _loc4_.width + 15;
         var _loc2_:Point = new Point();
         _SafeStr_4680.getLocalPosition(_loc2_);
         this._errorPopup.x = _loc2_.x;
         this._errorPopup.y = _loc2_.y - this._errorPopup.height + 3;
         var _loc3_:_SafeCls_1728 = _errorPopup.findChildByName("popup_arrow_down");
         _loc3_.x = this._errorPopup.width / 2 - _loc3_.width / 2;
         _errorPopup.x += (_SafeStr_4680.width - _errorPopup.width) / 2;
         this._errorPopup.visible = true;
      }
      
      public function goBackToInitialState() : void
      {
         clearErrors();
         if(_SafeStr_8059 != null)
         {
            _SafeStr_4680.text = _SafeStr_8059;
            _includeInfo = true;
         }
         else
         {
            _SafeStr_4680.text = "";
            _includeInfo = false;
         }
      }
      
      public function getText() : String
      {
         if(_includeInfo)
         {
            return _SafeStr_10240;
         }
         return _SafeStr_4680.text;
      }
      
      public function setText(param1:String) : void
      {
         _includeInfo = false;
         _SafeStr_4680.text = param1;
      }
      
      public function clearErrors() : void
      {
         this.restoreBackground();
         if(this._errorPopup != null)
         {
            _errorPopup.visible = false;
         }
      }
      
      public function get input() : ITextFieldWindow
      {
         return _SafeStr_4680;
      }
      
      private function isInputValid() : Boolean
      {
         return !_includeInfo && Util.trim(getText()).length > 2;
      }
      
      private function onInputClick(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type != "WE_FOCUSED")
         {
            return;
         }
         if(!_includeInfo)
         {
            return;
         }
         _SafeStr_4680.text = _SafeStr_10240;
         _includeInfo = false;
         this.restoreBackground();
      }
      
      private function checkEnterPress(param1:WindowKeyboardEvent) : void
      {
         if(param1.charCode == 13)
         {
            if(_SafeStr_8613 != null)
            {
               _SafeStr_8613();
            }
         }
      }
      
      private function checkMaxLen(param1:_SafeCls_1884) : void
      {
         var _loc2_:String = _SafeStr_4680.text;
         if(_loc2_.length > _maxTextLen)
         {
            _SafeStr_4680.text = _loc2_.substring(0,_maxTextLen);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_94 = "_-nZ"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4680 = "_-u1y"
 * @identifier _SafeStr_8059 = "_-hC"
 * @identifier _SafeStr_8613 = "_-W2l"
 * @identifier _SafeStr_10240 = "_-81k"
 * @identifier _SafeStr_10274 = "_-V2b"
 */
