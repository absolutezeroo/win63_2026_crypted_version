package _SafePkg_2452
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3190 implements IMessageParser
   {
      
      private var _SafeStr_10028:int;
      
      public function _SafeCls_3190()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_10028 = param1.readInteger();
         return true;
      }
      
      public function get selectionType() : int
      {
         return _SafeStr_10028;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3190 = "_-g1a"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_10028 = "_-H1L"
 */
