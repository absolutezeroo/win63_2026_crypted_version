package _SafePkg_4148
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4147 implements IMessageParser
   {
      
      private var _SafeStr_6204:int;
      
      private var _SafeStr_9628:int;
      
      public function _SafeCls_4147()
      {
         super();
      }
      
      public function get resultCode() : int
      {
         return _SafeStr_6204;
      }
      
      public function get millisToAllowProcessReset() : int
      {
         return _SafeStr_9628;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6204 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6204 = param1.readInteger();
         _SafeStr_9628 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4147 = "_-s3"
 * @identifier _SafePkg_4148 = "_-am"
 * @identifier _SafeStr_6204 = "_-XO"
 * @identifier _SafeStr_9628 = "_-71J"
 */
