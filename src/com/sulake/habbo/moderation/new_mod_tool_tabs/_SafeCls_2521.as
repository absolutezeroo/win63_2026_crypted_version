package com.sulake.habbo.moderation.new_mod_tool_tabs
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.moderation._SafeCls_1981;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2521 implements _SafeCls_47
   {
      
      private var _SafeStr_7570:_SafeCls_1981;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_5208:Boolean = false;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function _SafeCls_2521(param1:_SafeCls_1981, param2:_SafeCls_1828)
      {
         super();
         _SafeStr_7570 = param1;
         _window = param2;
         param2.visible = false;
      }
      
      public function set visible(param1:Boolean) : void
      {
         if(_SafeStr_5208 != param1)
         {
            _SafeStr_5208 = param1;
            _window.visible = param1;
         }
      }
      
      public function get tool() : _SafeCls_1981
      {
         return _SafeStr_7570;
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5208;
      }
      
      public function onOpen() : void
      {
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5769)
         {
            return;
         }
         _window = null;
         _SafeStr_7570 = null;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1981 = "_-D1e"
 * @identifier _SafeCls_2521 = "_-F9"
 * @identifier _SafeStr_5208 = "_-ze"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_7570 = "_-F2a"
 */
