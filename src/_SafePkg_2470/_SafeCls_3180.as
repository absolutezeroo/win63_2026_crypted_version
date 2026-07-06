package _SafePkg_2470
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3180 implements IMessageParser
   {
      
      private var _groupId:int;
      
      private var _SafeStr_4866:int;
      
      private var _SafeStr_5626:_SafeCls_3561;
      
      public function _SafeCls_3180()
      {
         super();
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get threadId() : int
      {
         return _SafeStr_4866;
      }
      
      public function get message() : _SafeCls_3561
      {
         return _SafeStr_5626;
      }
      
      public function flush() : Boolean
      {
         _groupId = -1;
         _SafeStr_4866 = -1;
         _SafeStr_5626 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _groupId = param1.readInteger();
         _SafeStr_4866 = param1.readInteger();
         _SafeStr_5626 = _SafeCls_3561.readFromMessage(param1);
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3180 = "_-I2l"
 * @identifier _SafeCls_3561 = "_-01E"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4866 = "_-rM"
 * @identifier _SafeStr_5626 = "_-oI"
 */
