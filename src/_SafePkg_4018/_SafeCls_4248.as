package _SafePkg_4018
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4248 implements IMessageParser
   {
      
      private var _SafeStr_7505:Boolean = true;
      
      private var _SafeStr_7827:Boolean = false;
      
      public function _SafeCls_4248()
      {
         super();
      }
      
      public function isOk() : Boolean
      {
         return _SafeStr_7505;
      }
      
      public function isRenderLimitHit() : Boolean
      {
         return _SafeStr_7827;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7505 = true;
         _SafeStr_7827 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1.bytesAvailable)
         {
            _SafeStr_7505 = param1.readBoolean();
            _SafeStr_7827 = param1.readBoolean();
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4248 = "_-G0"
 * @identifier _SafePkg_4018 = "_-Z1r"
 * @identifier _SafeStr_7505 = "_-c1o"
 * @identifier _SafeStr_7827 = "_-G2Q"
 */
