package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4058 implements IMessageParser
   {
      
      private var _SafeStr_7024:Array;
      
      public function _SafeCls_4058()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7024 = [];
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_7024 = [];
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            _SafeStr_7024.push(new _SafeCls_3898(param1));
            _loc3_++;
         }
         return true;
      }
      
      public function get nftStoreOffers() : Array
      {
         return _SafeStr_7024;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3898 = "_-F18"
 * @identifier _SafeCls_4058 = "_-Sn"
 * @identifier _SafeStr_7024 = "_-e1f"
 */
