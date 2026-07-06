package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2183 implements IMessageParser
   {
      
      private var _SafeStr_9961:int;
      
      private var _SafeStr_7636:Boolean;
      
      public function _SafeCls_2183()
      {
         super();
      }
      
      public function get guestRoomId() : int
      {
         return _SafeStr_9961;
      }
      
      public function get owner() : Boolean
      {
         return _SafeStr_7636;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9961 = param1.readInteger();
         _SafeStr_7636 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2183 = "_-oL"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_7636 = "_-B2r"
 * @identifier _SafeStr_9961 = "_-a2O"
 */
