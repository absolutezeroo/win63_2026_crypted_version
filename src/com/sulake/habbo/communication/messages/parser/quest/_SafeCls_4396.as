package com.sulake.habbo.communication.messages.parser.quest
{
   import _SafePkg_1976._SafeCls_4479;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4396 implements IMessageParser
   {
      
      private var _prizes:Array;
      
      public function _SafeCls_4396()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _prizes = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _prizes.push(new _SafeCls_4479(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get prizes() : Array
      {
         return _prizes;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4396 = "_-9R"
 * @identifier _SafeCls_4479 = "_-81c"
 * @identifier _SafePkg_1976 = "_-E5"
 */
