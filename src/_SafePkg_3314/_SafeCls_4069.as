package _SafePkg_3314
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4069 implements IMessageParser
   {
      
      private var _timeStr:String;
      
      private var _SafeStr_9518:int;
      
      public function _SafeCls_4069()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _timeStr = param1.readString();
         _SafeStr_9518 = param1.readInteger();
         return true;
      }
      
      public function get timeStr() : String
      {
         return _timeStr;
      }
      
      public function get secondsUntil() : int
      {
         return _SafeStr_9518;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4069 = "_-u1i"
 * @identifier _SafePkg_3314 = "_-y1m"
 * @identifier _SafeStr_9518 = "_-G2c"
 */
