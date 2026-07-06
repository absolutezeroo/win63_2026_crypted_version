package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4027 implements IMessageParser
   {
      
      private var _SafeStr_5404:int;
      
      private var _SafeStr_9801:int;
      
      private var _SafeStr_6012:int;
      
      public function _SafeCls_4027()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5404 = param1.readInteger();
         _SafeStr_9801 = param1.readInteger();
         _SafeStr_6012 = param1.readInteger();
         return true;
      }
      
      public function get score() : int
      {
         return _SafeStr_5404;
      }
      
      public function get highestScore() : int
      {
         return _SafeStr_9801;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4027 = "_-x1V"
 * @identifier _SafeStr_5404 = "_-vv"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_9801 = "_-3t"
 */
