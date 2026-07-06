package _SafePkg_2064
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3086 implements IMessageParser
   {
      
      private var _SafeStr_7656:int;
      
      private var _SafeStr_7260:int;
      
      public function _SafeCls_3086()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7656 = param1.readInteger();
         _SafeStr_7260 = param1.readInteger();
         return true;
      }
      
      public function get homeRoomId() : int
      {
         return _SafeStr_7656;
      }
      
      public function get roomIdToEnter() : int
      {
         return _SafeStr_7260;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3086 = "_-4s"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_7260 = "_-JM"
 * @identifier _SafeStr_7656 = "_-Z1n"
 */
