package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4321 implements IMessageParser
   {
      
      private var _SafeStr_8004:int = 0;
      
      public function _SafeCls_4321()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8004 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8004 = param1.readInteger();
         return true;
      }
      
      public function get transferFee() : int
      {
         return _SafeStr_8004;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4321 = "_-gz"
 * @identifier _SafeStr_8004 = "_-OE"
 */
