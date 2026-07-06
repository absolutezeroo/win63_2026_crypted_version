package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4048 implements IMessageParser
   {
      
      private var _SafeStr_7145:Array;
      
      public function _SafeCls_4048()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7145 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7145 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7145.push(new _SafeCls_4483(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get nftClaims() : Array
      {
         return _SafeStr_7145;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4048 = "_-L1H"
 * @identifier _SafeCls_4483 = "_-wl"
 * @identifier _SafeStr_7145 = "_-m1M"
 */
