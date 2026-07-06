package _SafePkg_2740
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4370
   {
      
      private var _productCode:String;
      
      private var _SafeStr_9750:int;
      
      public function _SafeCls_4370(param1:IMessageDataWrapper)
      {
         super();
         _productCode = param1.readString();
         _SafeStr_9750 = param1.readInteger();
      }
      
      public function get productCode() : String
      {
         return _productCode;
      }
      
      public function get vipDays() : int
      {
         return _SafeStr_9750;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4370 = "_-b0"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_9750 = "_-k1M"
 */
