package com.sulake.habbo.communication.messages.parser.help
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2153 implements IMessageParser
   {
      
      private var _SafeStr_6069:Array = [];
      
      public function _SafeCls_2153()
      {
         super();
      }
      
      public function get callArray() : Array
      {
         return _SafeStr_6069;
      }
      
      public function get callCount() : int
      {
         return _SafeStr_6069.length;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6069 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:Object = null;
         _SafeStr_6069 = [];
         var _loc3_:int = param1.readInteger();
         while(_loc4_ < _loc3_)
         {
            _loc2_ = {};
            _loc2_.callId = param1.readString();
            _loc2_.timeStamp = param1.readString();
            _loc2_.message = param1.readString();
            _SafeStr_6069.push(_loc2_);
            _loc4_++;
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2153 = "_-Z"
 * @identifier _SafeStr_6069 = "_-31P"
 */
