package _SafePkg_2546
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3634 implements IMessageParser
   {
      
      public static const _SafeStr_11619:int = 1;
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_7389:int;
      
      public function _SafeCls_3634()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5971 = param1.readInteger();
         _SafeStr_7389 = param1.readInteger();
         return true;
      }
      
      public function get userID() : int
      {
         return _SafeStr_5971;
      }
      
      public function get reason() : int
      {
         return _SafeStr_7389;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3634 = "_-w1M"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7389 = "_-O2E"
 * @identifier _SafeStr_11619 = "_-92S"
 */
