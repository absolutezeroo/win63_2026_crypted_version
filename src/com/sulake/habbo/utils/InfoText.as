package com.sulake.habbo.utils
{
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class InfoText
   {
      
      private var _SafeStr_4680:ITextFieldWindow;
      
      private var _includeInfo:Boolean;
      
      private var _SafeStr_8059:String = "";
      
      public function InfoText(param1:ITextFieldWindow, param2:String = null)
      {
         super();
         _SafeStr_4680 = param1;
         if(param2 != null)
         {
            _includeInfo = true;
            _SafeStr_8059 = param2;
            _SafeStr_4680.text = param2;
         }
         _SafeStr_4680.addEventListener("WE_FOCUSED",onFocus);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4680)
         {
            _SafeStr_4680.dispose();
            _SafeStr_4680 = null;
         }
      }
      
      public function goBackToInitialState() : void
      {
         _SafeStr_4680.text = _SafeStr_8059;
         _includeInfo = true;
      }
      
      public function getText() : String
      {
         return _includeInfo ? "" : _SafeStr_4680.text;
      }
      
      public function setText(param1:String) : void
      {
         _includeInfo = false;
         _SafeStr_4680.text = param1;
      }
      
      public function get input() : ITextFieldWindow
      {
         return _SafeStr_4680;
      }
      
      private function onFocus(param1:_SafeCls_1884) : void
      {
         if(!_includeInfo)
         {
            return;
         }
         _SafeStr_4680.text = "";
         _includeInfo = false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4680 = "_-u1y"
 * @identifier _SafeStr_8059 = "_-hC"
 */
