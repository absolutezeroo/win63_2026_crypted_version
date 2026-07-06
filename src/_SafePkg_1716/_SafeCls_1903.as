package _SafePkg_1716
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1903
   {
      
      private var _SafeStr_9346:int;
      
      private var _SafeStr_9731:int;
      
      private var _SafeStr_9594:int;
      
      private var _SafeStr_10166:int;
      
      private var _SafeStr_8598:Array;
      
      public function _SafeCls_1903(param1:IMessageDataWrapper)
      {
         var _loc3_:int = 0;
         super();
         _SafeStr_9346 = param1.readInteger();
         _SafeStr_9731 = param1.readInteger();
         _SafeStr_9594 = param1.readInteger();
         _SafeStr_10166 = param1.readInteger();
         _SafeStr_8598 = [];
         var _loc2_:int = param1.readInteger();
         while(_loc3_ < _loc2_)
         {
            _SafeStr_8598.push(param1.readInteger());
            _loc3_++;
         }
      }
      
      public function get maxPurchaseSize() : int
      {
         return _SafeStr_9346;
      }
      
      public function get bundleSize() : int
      {
         return _SafeStr_9731;
      }
      
      public function get bundleDiscountSize() : int
      {
         return _SafeStr_9594;
      }
      
      public function get bonusThreshold() : int
      {
         return _SafeStr_10166;
      }
      
      public function get additionalBonusDiscountThresholdQuantities() : Array
      {
         return _SafeStr_8598;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1903 = "_-A16"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_8598 = "_-015"
 * @identifier _SafeStr_9346 = "_-cJ"
 * @identifier _SafeStr_9594 = "_-g1y"
 * @identifier _SafeStr_9731 = "_-3g"
 * @identifier _SafeStr_10166 = "_-82F"
 */
