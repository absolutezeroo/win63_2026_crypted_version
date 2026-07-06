package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2605 implements IMessageParser
   {
      
      private var _SafeStr_4597:*;
      
      private var _SafeStr_8243:int;
      
      private var _SafeStr_6811:_SafeCls_2582;
      
      public function _SafeCls_2605()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4597 = -1;
         _SafeStr_8243 = -1;
         _SafeStr_6811 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4597 = param1.readShort();
         _SafeStr_8243 = param1.readInteger();
         _SafeStr_6811 = new _SafeCls_2582(param1);
         return true;
      }
      
      public function get start() : Boolean
      {
         return _SafeStr_4597 == 0;
      }
      
      public function get finish() : Boolean
      {
         return _SafeStr_4597 == 1;
      }
      
      public function get state() : *
      {
         return _SafeStr_4597;
      }
      
      public function get openerAvatarId() : int
      {
         return _SafeStr_8243;
      }
      
      public function get reward() : _SafeCls_2582
      {
         return _SafeStr_6811;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2582 = "_-82s"
 * @identifier _SafeCls_2605 = "_-12U"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_6811 = "_-L2F"
 * @identifier _SafeStr_8243 = "_-fF"
 */
