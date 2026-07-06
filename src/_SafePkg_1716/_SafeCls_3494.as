package _SafePkg_1716
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3494 extends _SafeCls_3272
   {
      
      private var _SafeStr_8534:int;
      
      private var _SafeStr_9762:int;
      
      private var _SafeStr_10032:int;
      
      private var _SafeStr_8799:int;
      
      public function _SafeCls_3494(param1:IMessageDataWrapper)
      {
         super(param1);
         _SafeStr_8534 = param1.readInteger();
         _SafeStr_9762 = param1.readInteger();
         _SafeStr_10032 = param1.readInteger();
         _SafeStr_8799 = param1.readInteger();
      }
      
      public function get originalPrice() : int
      {
         return _SafeStr_8534 * months;
      }
      
      public function get originalActivityPointPrice() : int
      {
         return _SafeStr_9762 * months;
      }
      
      public function get originalActivityPointType() : int
      {
         return _SafeStr_10032;
      }
      
      public function get discountCreditAmount() : int
      {
         return _SafeStr_8534 * months - this.priceCredits;
      }
      
      public function get discountActivityPointAmount() : int
      {
         return originalActivityPointPrice * months - this.priceActivityPoints;
      }
      
      public function get subscriptionDaysLeft() : int
      {
         return _SafeStr_8799;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3272 = "_-ZP"
 * @identifier _SafeCls_3494 = "_-Y1s"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_8534 = "_-I1G"
 * @identifier _SafeStr_8799 = "_-aF"
 * @identifier _SafeStr_9762 = "_-fg"
 * @identifier _SafeStr_10032 = "_-E1m"
 */
