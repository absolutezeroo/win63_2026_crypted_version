package _SafePkg_2546
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2949 implements IMessageParser
   {
      
      private var _SafeStr_7621:int;
      
      private var _SafeStr_7752:Boolean;
      
      public function _SafeCls_2949()
      {
         super();
      }
      
      public function get userID() : int
      {
         return _SafeStr_7621;
      }
      
      public function get userAccepts() : Boolean
      {
         return _SafeStr_7752;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7621 = -1;
         _SafeStr_7752 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7621 = param1.readInteger();
         _SafeStr_7752 = param1.readInteger() > 0;
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2949 = "_-G1N"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafeStr_7621 = "_-A1e"
 * @identifier _SafeStr_7752 = "_-ef"
 */
