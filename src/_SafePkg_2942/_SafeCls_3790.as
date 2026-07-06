package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3790 implements IMessageParser
   {
      
      private var _SafeStr_6722:int;
      
      private var _roomName:String;
      
      private var _SafeStr_6555:int;
      
      public function _SafeCls_3790()
      {
         super();
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get roomName() : String
      {
         return _roomName;
      }
      
      public function get messageCount() : int
      {
         return _SafeStr_6555;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6722 = -1;
         _roomName = "";
         _SafeStr_6555 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6722 = param1.readInteger();
         _roomName = param1.readString();
         _SafeStr_6555 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3790 = "_-V2v"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_6555 = "_-k16"
 * @identifier _SafeStr_6722 = "_-eY"
 */
