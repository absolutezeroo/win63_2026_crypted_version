package _SafePkg_1932
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1990 implements IMessageParser
   {
      
      private var _SafeStr_7700:Boolean;
      
      private var _SafeStr_9745:int;
      
      private var _SafeStr_8729:int;
      
      private var _SafeStr_8383:int;
      
      private var _offerMaxPrice:int;
      
      private var _offerMinPrice:int;
      
      private var _expirationHours:int;
      
      private var _SafeStr_9403:int;
      
      private var _SafeStr_8906:int;
      
      private var _revenueLimit:int;
      
      private var _halfTaxLimit:int;
      
      public function _SafeCls_1990()
      {
         super();
      }
      
      public function get isEnabled() : Boolean
      {
         return _SafeStr_7700;
      }
      
      public function get commission() : int
      {
         return _SafeStr_9745;
      }
      
      public function get tokenBatchPrice() : int
      {
         return _SafeStr_8729;
      }
      
      public function get tokenBatchSize() : int
      {
         return _SafeStr_8383;
      }
      
      public function get offerMinPrice() : int
      {
         return _offerMinPrice;
      }
      
      public function get offerMaxPrice() : int
      {
         return _offerMaxPrice;
      }
      
      public function get expirationHours() : int
      {
         return _expirationHours;
      }
      
      public function get averagePricePeriod() : int
      {
         return _SafeStr_9403;
      }
      
      public function get tokensBatchSize() : int
      {
         return _SafeStr_8383;
      }
      
      public function get sellingFeePercentage() : int
      {
         return _SafeStr_8906;
      }
      
      public function get revenueLimit() : int
      {
         return _revenueLimit;
      }
      
      public function get halfTaxLimit() : int
      {
         return _halfTaxLimit;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7700 = param1.readBoolean();
         _SafeStr_9745 = param1.readInteger();
         _SafeStr_8729 = param1.readInteger();
         _SafeStr_8383 = param1.readInteger();
         _offerMinPrice = param1.readInteger();
         _offerMaxPrice = param1.readInteger();
         _expirationHours = param1.readInteger();
         _SafeStr_9403 = param1.readInteger();
         _SafeStr_8906 = param1.readInteger();
         _revenueLimit = param1.readInteger();
         _halfTaxLimit = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1990 = "_-9q"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_7700 = "_-p1B"
 * @identifier _SafeStr_8383 = "_-01O"
 * @identifier _SafeStr_8729 = "_-N1L"
 * @identifier _SafeStr_8906 = "_-pO"
 * @identifier _SafeStr_9403 = "_-Nj"
 * @identifier _SafeStr_9745 = "_-O1Z"
 */
