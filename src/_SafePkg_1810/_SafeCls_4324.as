package _SafePkg_1810
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4324 implements IMessageParser
   {
      
      private var _SafeStr_8290:int = 0;
      
      public function _SafeCls_4324()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8290 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8290 = param1.readInteger();
         return true;
      }
      
      public function get triggeringMessageId() : int
      {
         return _SafeStr_8290;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4324 = "_-te"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafeStr_8290 = "_-i1Y"
 */
