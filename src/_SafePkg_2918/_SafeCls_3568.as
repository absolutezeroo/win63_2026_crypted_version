package _SafePkg_2918
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3568 implements IMessageParser
   {
      
      private var _SafeStr_8115:int = 0;
      
      public function _SafeCls_3568()
      {
         super();
      }
      
      public function get seconds() : int
      {
         return _SafeStr_8115;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8115 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_8115 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3568 = "_-6y"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafeStr_8115 = "_-u1S"
 */
