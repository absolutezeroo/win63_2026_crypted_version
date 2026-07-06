package _SafePkg_2231
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2490 implements IMessageParser
   {
      
      private var _SafeStr_8323:int;
      
      public function _SafeCls_2490()
      {
         super();
      }
      
      public function get issueId() : int
      {
         return _SafeStr_8323;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8323 = parseInt(param1.readString());
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2490 = "_-a2c"
 * @identifier _SafePkg_2231 = "_-O1y"
 * @identifier _SafeStr_8323 = "_-E1K"
 */
