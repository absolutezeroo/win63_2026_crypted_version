package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4297 implements IMessageParser
   {
      
      private var _SafeStr_8967:Boolean;
      
      private var _SafeStr_9436:int;
      
      private var _SafeStr_8904:String;
      
      private var _SafeStr_9167:int;
      
      public function _SafeCls_4297()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8967 = param1.readBoolean();
         _SafeStr_9436 = param1.readInteger();
         _SafeStr_8904 = param1.readString();
         _SafeStr_9167 = param1.readInteger();
         return true;
      }
      
      public function get asGuide() : Boolean
      {
         return _SafeStr_8967;
      }
      
      public function get helpRequestType() : int
      {
         return _SafeStr_9436;
      }
      
      public function get helpRequestDescription() : String
      {
         return _SafeStr_8904;
      }
      
      public function get roleSpecificWaitTime() : int
      {
         return _SafeStr_9167;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4297 = "_-M1c"
 * @identifier _SafeStr_8904 = "_-HT"
 * @identifier _SafeStr_8967 = "_-62M"
 * @identifier _SafeStr_9167 = "_-X1L"
 * @identifier _SafeStr_9436 = "_-QE"
 */
