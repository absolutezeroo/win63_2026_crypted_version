package _SafePkg_2152
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3162 implements IMessageParser
   {
      
      private var _SafeStr_9312:Boolean;
      
      private var _SafeStr_9694:int;
      
      private var _SafeStr_7633:int = 15;
      
      public function _SafeCls_3162()
      {
         super();
      }
      
      public function get isInMaintenance() : Boolean
      {
         return _SafeStr_9312;
      }
      
      public function get minutesUntilMaintenance() : int
      {
         return _SafeStr_9694;
      }
      
      public function get duration() : int
      {
         return _SafeStr_7633;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9312 = param1.readBoolean();
         _SafeStr_9694 = param1.readInteger();
         if(param1.bytesAvailable)
         {
            _SafeStr_7633 = param1.readInteger();
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3162 = "_-rA"
 * @identifier _SafePkg_2152 = "_-R1e"
 * @identifier _SafeStr_7633 = "_-K19"
 * @identifier _SafeStr_9312 = "_-74"
 * @identifier _SafeStr_9694 = "_-L15"
 */
