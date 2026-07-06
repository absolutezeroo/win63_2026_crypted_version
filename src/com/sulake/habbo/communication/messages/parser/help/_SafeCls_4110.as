package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4110 implements IMessageParser
   {
      
      public static const _SafeStr_10553:int = 0;
      
      public static const _SafeStr_11552:int = 1;
      
      public static const _SafeStr_10814:int = 2;
      
      public static const _SafeStr_11056:int = 3;
      
      public static const _SafeStr_10708:int = 4;
      
      private var _errorCode:int;
      
      public function _SafeCls_4110()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _errorCode = param1.readInteger();
         return true;
      }
      
      public function get errorCode() : int
      {
         return _errorCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4110 = "_-J1h"
 * @identifier _SafeStr_10553 = "_-826"
 * @identifier _SafeStr_10708 = "_-32z"
 * @identifier _SafeStr_10814 = "_-Dp"
 * @identifier _SafeStr_11056 = "_-32u"
 * @identifier _SafeStr_11552 = "_-Hi"
 */
