package com.sulake.habbo.communication.messages.parser.collectibles
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2904
   {
      
      private var _offerId:int;
      
      private var _productCode:String;
      
      private var _SafeStr_10061:int;
      
      private var _SafeStr_9732:int;
      
      public function _SafeCls_2904(param1:IMessageDataWrapper)
      {
         super();
         _offerId = param1.readInteger();
         _productCode = param1.readString();
         _SafeStr_10061 = param1.readInteger();
         _SafeStr_9732 = param1.readInteger();
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get silverPrice() : int
      {
         return _SafeStr_10061;
      }
      
      public function get amountTokens() : int
      {
         return _SafeStr_9732;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2904 = "_-76"
 * @identifier _SafeStr_9732 = "_-02S"
 * @identifier _SafeStr_10061 = "_-32B"
 */
