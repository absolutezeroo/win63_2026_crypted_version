package _SafePkg_2166
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2165 implements IMessageParser
   {
      
      private var _SafeStr_7603:int = -1;
      
      private var _SafeStr_8113:int = 0;
      
      public function _SafeCls_2165()
      {
         super();
      }
      
      public function get recyclerStatus() : int
      {
         return _SafeStr_7603;
      }
      
      public function get recyclerTimeoutSeconds() : int
      {
         return _SafeStr_8113;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7603 = -1;
         _SafeStr_8113 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7603 = param1.readInteger();
         _SafeStr_8113 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2165 = "_-X"
 * @identifier _SafePkg_2166 = "_-6a"
 * @identifier _SafeStr_7603 = "_-z1g"
 * @identifier _SafeStr_8113 = "_-E1w"
 */
