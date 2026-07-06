package _SafePkg_2918
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3323 implements IMessageParser
   {
      
      private var _SafeStr_5971:int = 0;
      
      private var _SafeStr_5131:Boolean = false;
      
      public function _SafeCls_3323()
      {
         super();
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get isTyping() : Boolean
      {
         return _SafeStr_5131;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_5971 = 0;
         _SafeStr_5131 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_5971 = param1.readInteger();
         _SafeStr_5131 = param1.readInteger() == 1;
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3323 = "_-pr"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafeStr_5131 = "_-Q1g"
 * @identifier _SafeStr_5971 = "_-E11"
 */
