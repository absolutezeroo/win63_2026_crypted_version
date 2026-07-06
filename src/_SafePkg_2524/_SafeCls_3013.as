package _SafePkg_2524
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3013 implements IMessageParser
   {
      
      private var _SafeStr_10103:int;
      
      private var _SafeStr_9796:int;
      
      public function _SafeCls_3013()
      {
         super();
      }
      
      public function get requiredDays() : int
      {
         return _SafeStr_10103;
      }
      
      public function get avatarAgeInDays() : int
      {
         return _SafeStr_9796;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_10103 = param1.readInteger();
         _SafeStr_9796 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3013 = "_-e1T"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_9796 = "_-E2b"
 * @identifier _SafeStr_10103 = "_-gp"
 */
