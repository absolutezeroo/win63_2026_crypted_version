package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2746 implements IMessageParser
   {
      
      private var _SafeStr_8901:int;
      
      private var _groupId:int;
      
      public function _SafeCls_2746()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8901 = param1.readInteger();
         _groupId = param1.readInteger();
         return true;
      }
      
      public function get baseRoomId() : int
      {
         return _SafeStr_8901;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2746 = "_-W1C"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_8901 = "_-t11"
 */
