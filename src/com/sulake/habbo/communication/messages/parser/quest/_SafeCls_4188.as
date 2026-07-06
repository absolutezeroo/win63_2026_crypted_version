package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_1976._SafeCls_4488;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4188 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_4488;
      
      public function _SafeCls_4188()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4556 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4556 = new _SafeCls_4488(param1);
         return true;
      }
      
      public function get data() : _SafeCls_4488
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4188 = "_-P2i"
 * @identifier _SafeCls_4488 = "_-TQ"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
