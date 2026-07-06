package _SafePkg_2524
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2523 implements IMessageParser
   {
      
      private var _SafeStr_7746:int = -1;
      
      private var _SafeStr_9144:int = -1;
      
      private var _SafeStr_9880:int = 0;
      
      public function _SafeCls_2523()
      {
         super();
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
      
      public function get petRoomIndex() : int
      {
         return _SafeStr_9144;
      }
      
      public function get gainedExperience() : int
      {
         return _SafeStr_9880;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_7746 = param1.readInteger();
         _SafeStr_9144 = param1.readInteger();
         _SafeStr_9880 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2523 = "_-H1i"
 * @identifier _SafePkg_2524 = "_-V2q"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 * @identifier _SafeStr_9144 = "_-ek"
 * @identifier _SafeStr_9880 = "_-E2O"
 */
