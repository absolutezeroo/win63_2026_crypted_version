package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2486 implements IMessageParser
   {
      
      private var _SafeStr_4872:int = 0;
      
      public function _SafeCls_2486()
      {
         super();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4872 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4872 = int(param1.readString());
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2486 = "_-c1U"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4872 = "_-fR"
 */
