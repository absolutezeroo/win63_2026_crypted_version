package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4043 implements IMessageParser
   {
      
      private var _SafeStr_4633:_SafeCls_3304;
      
      public function _SafeCls_4043()
      {
         super();
      }
      
      public function get forumData() : _SafeCls_3304
      {
         return _SafeStr_4633;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4633 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4633 = _SafeCls_3304.readFromMessage(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3304 = "_-X2Y"
 * @identifier _SafeCls_4043 = "_-L2a"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4633 = "_-Gu"
 */
