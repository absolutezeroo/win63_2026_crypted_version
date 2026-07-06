package _SafePkg_1820
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4080 implements IMessageParser
   {
      
      private var _SafeStr_6727:String;
      
      public function _SafeCls_4080()
      {
         super();
         _SafeStr_6727 = "";
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6727 = "";
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6727 = param1.readString();
         return true;
      }
      
      public function get machineID() : String
      {
         return _SafeStr_6727;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4080 = "_-60"
 * @identifier _SafePkg_1820 = "_-B1Z"
 * @identifier _SafeStr_6727 = "_-K2I"
 */
