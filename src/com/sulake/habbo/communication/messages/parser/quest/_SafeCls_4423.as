package com.sulake.habbo.communication.messages.parser.quest
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4423 implements IMessageParser
   {
      
      private var _SafeStr_7956:String;
      
      public function _SafeCls_4423()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7956 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7956 = param1.readString();
         return true;
      }
      
      public function get imageUri() : String
      {
         return _SafeStr_7956;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4423 = "_-124"
 * @identifier _SafeStr_7956 = "_-G1D"
 */
