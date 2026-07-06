package _SafePkg_3206
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3873
   {
      
      private var _SafeStr_5053:String;
      
      private var _limit:int;
      
      public function _SafeCls_3873(param1:String, param2:IMessageDataWrapper)
      {
         super();
         _SafeStr_5053 = "ACH_" + param1 + param2.readInteger();
         _limit = param2.readInteger();
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_5053;
      }
      
      public function get limit() : int
      {
         return _limit;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3873 = "_-l1V"
 * @identifier _SafePkg_3206 = "_-A27"
 * @identifier _SafeStr_5053 = "_-oP"
 */
