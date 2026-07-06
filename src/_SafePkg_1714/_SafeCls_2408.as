package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2408 implements IMessageParser
   {
      
      private var _className:String;
      
      public function _SafeCls_2408()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _className = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _className = param1.readString();
         return true;
      }
      
      public function get className() : String
      {
         return _className;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2408 = "_-91v"
 * @identifier _SafePkg_1714 = "_-H1u"
 */
