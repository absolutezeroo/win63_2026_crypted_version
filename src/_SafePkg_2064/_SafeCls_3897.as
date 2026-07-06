package _SafePkg_2064
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3897 implements IMessageParser
   {
      
      private var _SafeStr_10201:Boolean;
      
      private var _errorCode:int;
      
      public function _SafeCls_3897()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._SafeStr_10201 = param1.readBoolean();
         this._errorCode = param1.readInteger();
         return true;
      }
      
      public function get canCreateEvent() : Boolean
      {
         return _SafeStr_10201;
      }
      
      public function get errorCode() : int
      {
         return _errorCode;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3897 = "_-Q1N"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_10201 = "_-c1G"
 */
