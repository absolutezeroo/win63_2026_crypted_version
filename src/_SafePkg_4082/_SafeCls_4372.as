package _SafePkg_4082
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4372 implements IMessageParser
   {
      
      private var _SafeStr_6120:int;
      
      private var _SafeStr_7519:int;
      
      public function _SafeCls_4372()
      {
         super();
      }
      
      public function get habbiconId() : int
      {
         return _SafeStr_6120;
      }
      
      public function get habbiconState() : int
      {
         return _SafeStr_7519;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6120 = 0;
         _SafeStr_7519 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6120 = param1.readInteger();
         _SafeStr_7519 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4372 = "_-D2B"
 * @identifier _SafePkg_4082 = "_-oy"
 * @identifier _SafeStr_6120 = "_-75"
 * @identifier _SafeStr_7519 = "_-P1v"
 */
