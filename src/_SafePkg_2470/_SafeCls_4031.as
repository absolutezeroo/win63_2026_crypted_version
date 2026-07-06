package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4031 implements IMessageParser
   {
      
      private var _SafeStr_8107:int;
      
      public function _SafeCls_4031()
      {
         super();
      }
      
      public function get unreadForumsCount() : int
      {
         return _SafeStr_8107;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8107 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4031 = "_-22v"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_8107 = "_-VK"
 */
