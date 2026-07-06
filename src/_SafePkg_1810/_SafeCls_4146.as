package _SafePkg_1810
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4146 implements IMessageParser
   {
      
      private var _key:String;
      
      public function _SafeCls_4146()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _key = param1.readString();
         return true;
      }
      
      public function get key() : String
      {
         return _key;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4146 = "_-1o"
 * @identifier _SafePkg_1810 = "_-Rz"
 */
