package _SafePkg_2064
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3137 implements IMessageParser
   {
      
      private var _SafeStr_8090:String;
      
      private var _SafeStr_9825:int;
      
      public function _SafeCls_3137()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8090 = param1.readString();
         _SafeStr_9825 = param1.readInteger();
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8090 = null;
         return true;
      }
      
      public function get globalId() : String
      {
         return _SafeStr_8090;
      }
      
      public function get convertedId() : int
      {
         return _SafeStr_9825;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3137 = "_-oi"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_8090 = "_-f1B"
 * @identifier _SafeStr_9825 = "_-L28"
 */
