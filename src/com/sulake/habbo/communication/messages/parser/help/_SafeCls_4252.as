package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4252 implements IMessageParser
   {
      
      private var _SafeStr_8159:int;
      
      private var _SafeStr_8094:String;
      
      public function _SafeCls_4252()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8159 = -1;
         _SafeStr_8094 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8159 = param1.readInteger();
         _SafeStr_8094 = param1.readString();
         return true;
      }
      
      public function get votingTimeout() : int
      {
         return _SafeStr_8159;
      }
      
      public function get chatRecord() : String
      {
         return _SafeStr_8094;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4252 = "_-Zq"
 * @identifier _SafeStr_8094 = "_-UR"
 * @identifier _SafeStr_8159 = "_-610"
 */
