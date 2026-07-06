package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_1976._SafeCls_4497;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4122 implements IMessageParser
   {
      
      private var _SafeStr_4556:_SafeCls_4497;
      
      public function _SafeCls_4122()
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
         _SafeStr_4556 = new _SafeCls_4497(param1);
         return true;
      }
      
      public function get data() : _SafeCls_4497
      {
         return _SafeStr_4556;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4122 = "_-i1O"
 * @identifier _SafeCls_4497 = "_-x1O"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4556 = "_-Y2w"
 */
