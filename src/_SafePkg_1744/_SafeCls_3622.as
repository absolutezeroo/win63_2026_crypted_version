package _SafePkg_1744
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3622 implements IMessageParser
   {
      
      private var _SafeStr_6722:int;
      
      public function _SafeCls_3622()
      {
         super();
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6722 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3622 = "_-i1n"
 * @identifier _SafePkg_1744 = "_-Z1R"
 * @identifier _SafeStr_6722 = "_-eY"
 */
