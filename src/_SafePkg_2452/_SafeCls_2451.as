package _SafePkg_2452
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2451 implements IMessageParser
   {
      
      private var _SafeStr_6722:int;
      
      public function _SafeCls_2451()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6722 = param1.readInteger();
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6722 = 0;
         return true;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2451 = "_-B1H"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_6722 = "_-eY"
 */
