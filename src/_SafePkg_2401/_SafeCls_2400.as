package _SafePkg_2401
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2400 implements IMessageParser
   {
      
      private var _SafeStr_6226:int;
      
      public function _SafeCls_2400()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6226 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6226 = param1.readInteger();
         return true;
      }
      
      public function get botId() : int
      {
         return _SafeStr_6226;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2400 = "_-3e"
 * @identifier _SafePkg_2401 = "_-yj"
 * @identifier _SafeStr_6226 = "_-E1N"
 */
