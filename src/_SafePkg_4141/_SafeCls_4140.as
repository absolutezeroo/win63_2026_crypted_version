package _SafePkg_4141
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4140 implements IMessageParser
   {
      
      private var _SafeStr_7108:int;
      
      public function _SafeCls_4140()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7108 = param1.readInteger();
         return true;
      }
      
      public function get itemId() : int
      {
         return _SafeStr_7108;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4140 = "_-U2G"
 * @identifier _SafePkg_4141 = "_-h1S"
 * @identifier _SafeStr_7108 = "_-Q9"
 */
