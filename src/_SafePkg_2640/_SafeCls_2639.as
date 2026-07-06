package _SafePkg_2640
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2639 implements IMessageParser
   {
      
      private var _details:WiredTransactionDetails;
      
      public function _SafeCls_2639()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _details = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _details = new WiredTransactionDetails(param1);
         return true;
      }
      
      public function get details() : WiredTransactionDetails
      {
         return _details;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2639 = "_-52f"
 * @identifier _SafePkg_2640 = "_-k1f"
 */
