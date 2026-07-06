package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4430 implements IMessageParser
   {
      
      private var _SafeStr_6618:Vector.<_SafeCls_4500> = new Vector.<_SafeCls_4500>(0);
      
      public function _SafeCls_4430()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6618 = new Vector.<_SafeCls_4500>(0);
         return false;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_6618.push(new _SafeCls_4500(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function hasData() : Boolean
      {
         return _SafeStr_6618.length > 0;
      }
      
      public function get collectibleProductItems() : Vector.<_SafeCls_4500>
      {
         return _SafeStr_6618;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4430 = "_-H1t"
 * @identifier _SafeCls_4500 = "_-ql"
 * @identifier _SafeStr_6618 = "_-T1q"
 */
