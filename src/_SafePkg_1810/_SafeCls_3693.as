package _SafePkg_1810
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3693 implements IMessageParser
   {
      
      private var _SafeStr_9245:int;
      
      public function _SafeCls_3693()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9245 = param1.readInteger();
         return true;
      }
      
      public function get numGifts() : int
      {
         return _SafeStr_9245;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3693 = "_-E2R"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafeStr_9245 = "_-V1v"
 */
