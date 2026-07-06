package com.sulake.habbo.navigator
{
   import com.sulake.core.window.components.ITextWindow;
   
   public class _SafeCls_4171 implements _SafeCls_4170
   {
      
      private var _SafeStr_4717:String;
      
      private var _text:ITextWindow;
      
      private var _SafeStr_5054:int;
      
      public function _SafeCls_4171()
      {
         super();
      }
      
      public function test(param1:int) : Boolean
      {
         _text.text = _SafeStr_4717.substring(0,param1) + "...";
         return _text.textHeight > _SafeStr_5054;
      }
      
      public function beforeSearch(param1:String, param2:ITextWindow, param3:int) : void
      {
         _SafeStr_4717 = param1;
         _text = param2;
         _SafeStr_5054 = param3;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4170 = "_-M2J"
 * @identifier _SafeCls_4171 = "_-Z1Z"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_5054 = "_-32H"
 */
