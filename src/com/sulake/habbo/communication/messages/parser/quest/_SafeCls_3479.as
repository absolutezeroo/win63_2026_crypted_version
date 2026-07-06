package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_1976._SafeCls_1975;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3479 implements IMessageParser
   {
      
      private var _SafeStr_9086:Boolean;
      
      private var _SafeStr_4677:_SafeCls_1975;
      
      public function _SafeCls_3479()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9086 = param1.readBoolean();
         _SafeStr_4677 = new _SafeCls_1975(param1);
         return true;
      }
      
      public function get expired() : Boolean
      {
         return _SafeStr_9086;
      }
      
      public function get quest() : _SafeCls_1975
      {
         return _SafeStr_4677;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1975 = "_-U1x"
 * @identifier _SafeCls_3479 = "_-O1u"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4677 = "_-a1t"
 * @identifier _SafeStr_9086 = "_-Z1x"
 */
