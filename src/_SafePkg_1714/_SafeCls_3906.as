package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3906 implements IMessageParser
   {
      
      private var _productName:String = "";
      
      private var _SafeStr_6902:String = "";
      
      public function _SafeCls_3906()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6902 = "";
         _productName = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6902 = param1.readString();
         _productName = param1.readString();
         return true;
      }
      
      public function get productName() : String
      {
         return _productName;
      }
      
      public function get productDescription() : String
      {
         return _SafeStr_6902;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3906 = "_-eb"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_6902 = "_-Bd"
 */
