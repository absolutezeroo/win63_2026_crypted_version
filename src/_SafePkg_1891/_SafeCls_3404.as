package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3404 implements IMessageParser
   {
      
      private var _groupId:int;
      
      public function _SafeCls_3404()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _groupId = param1.readInteger();
         return true;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3404 = "_-t1b"
 * @identifier _SafePkg_1891 = "_-Q12"
 */
