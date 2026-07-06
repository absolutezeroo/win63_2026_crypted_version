package _SafePkg_4018
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4033 implements IMessageParser
   {
      
      private var _SafeStr_7505:Boolean = false;
      
      private var _SafeStr_8225:String = null;
      
      public function _SafeCls_4033()
      {
         super();
      }
      
      public function isOk() : Boolean
      {
         return _SafeStr_7505;
      }
      
      public function getErrorReason() : String
      {
         return _SafeStr_8225;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7505 = false;
         _SafeStr_8225 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7505 = param1.readBoolean();
         _SafeStr_8225 = param1.readString();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4033 = "_-a2B"
 * @identifier _SafePkg_4018 = "_-Z1r"
 * @identifier _SafeStr_7505 = "_-c1o"
 * @identifier _SafeStr_8225 = "_-NE"
 */
