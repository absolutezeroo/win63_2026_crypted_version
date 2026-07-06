package _SafePkg_1755
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2075 implements IMessageParser
   {
      
      private var _SafeStr_9855:int;
      
      public function _SafeCls_2075()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9855 = param1.readInteger();
         return true;
      }
      
      public function get unreadMessageCount() : int
      {
         return _SafeStr_9855;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2075 = "_-X2u"
 * @identifier _SafePkg_1755 = "_-tq"
 * @identifier _SafeStr_9855 = "_-k4"
 */
