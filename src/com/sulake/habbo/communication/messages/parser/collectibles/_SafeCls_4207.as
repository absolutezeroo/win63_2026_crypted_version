package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4207 implements IMessageParser
   {
      
      private var _tokenOffers:Vector.<_SafeCls_2904>;
      
      public function _SafeCls_4207()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _tokenOffers = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_2904 = null;
         _tokenOffers = new Vector.<_SafeCls_2904>();
         var _loc3_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_ = new _SafeCls_2904(param1);
            _tokenOffers.push(_loc2_);
            _loc4_++;
         }
         return true;
      }
      
      public function get tokenOffers() : Vector.<_SafeCls_2904>
      {
         return _tokenOffers;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2904 = "_-76"
 * @identifier _SafeCls_4207 = "_-j15"
 */
