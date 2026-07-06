package _SafePkg_1992
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4221
   {
      
      private var _SafeStr_6722:int;
      
      private var _roomName:String;
      
      private var _SafeStr_9234:int;
      
      private var _SafeStr_9173:int;
      
      public function _SafeCls_4221(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_6722 = param1.readInteger();
         _roomName = param1.readString();
         _SafeStr_9234 = param1.readInteger();
         _SafeStr_9173 = param1.readInteger();
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get roomName() : String
      {
         return _roomName;
      }
      
      public function get enterHour() : int
      {
         return _SafeStr_9234;
      }
      
      public function get enterMinute() : int
      {
         return _SafeStr_9173;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4221 = "_-in"
 * @identifier _SafePkg_1992 = "_-H2P"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_9173 = "_-S8"
 * @identifier _SafeStr_9234 = "_-m1w"
 */
