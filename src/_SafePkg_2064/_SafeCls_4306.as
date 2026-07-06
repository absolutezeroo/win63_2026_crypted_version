package _SafePkg_2064
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4306 implements IMessageParser
   {
      
      private var _userName:String;
      
      public function _SafeCls_4306()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _userName = param1.readString();
         return true;
      }
      
      public function flush() : Boolean
      {
         _userName = null;
         return true;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4306 = "_-4x"
 * @identifier _SafePkg_2064 = "_-d6"
 */
