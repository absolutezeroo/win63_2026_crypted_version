package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4234 implements IMessageParser
   {
      
      public static const _SafeStr_11717:int = 1;
      
      public static const _SafeStr_11201:int = 2;
      
      public static const _SafeStr_11687:int = 3;
      
      public static const _SafeStr_11478:int = 4;
      
      private var _SafeStr_7389:int;
      
      public function _SafeCls_4234()
      {
         super();
      }
      
      public function get reason() : int
      {
         return _SafeStr_7389;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7389 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4234 = "_-vF"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_7389 = "_-O2E"
 * @identifier _SafeStr_11201 = "_-w1z"
 * @identifier _SafeStr_11478 = "_-ob"
 * @identifier _SafeStr_11687 = "_-H2q"
 * @identifier _SafeStr_11717 = "_-qK"
 */
