package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4266 implements IMessageParser
   {
      
      private var _SafeStr_4977:String;
      
      private var _SafeStr_7671:int;
      
      private var _totalCoinsForBonus:int;
      
      private var _SafeStr_7804:int;
      
      public function _SafeCls_4266()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _totalCoinsForBonus = -1;
         _SafeStr_7804 = -1;
         _SafeStr_4977 = "";
         _SafeStr_7671 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4977 = param1.readString();
         _SafeStr_7671 = param1.readInteger();
         _totalCoinsForBonus = param1.readInteger();
         _SafeStr_7804 = param1.readInteger();
         return true;
      }
      
      public function get totalCoinsForBonus() : int
      {
         return _totalCoinsForBonus;
      }
      
      public function get coinsStillRequiredToBuy() : int
      {
         return _SafeStr_7804;
      }
      
      public function get productType() : String
      {
         return _SafeStr_4977;
      }
      
      public function get productClassId() : int
      {
         return _SafeStr_7671;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4266 = "_-d1t"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_4977 = "_-3U"
 * @identifier _SafeStr_7671 = "_-nf"
 * @identifier _SafeStr_7804 = "_-b1E"
 */
