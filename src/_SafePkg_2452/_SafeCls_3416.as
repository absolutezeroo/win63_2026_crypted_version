package _SafePkg_2452
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3416 implements IMessageParser
   {
      
      private var _SafeStr_6722:int;
      
      private var _errorCode:int;
      
      public function _SafeCls_3416()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6722 = param1.readInteger();
         _errorCode = param1.readInteger();
         return true;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6722 = 0;
         _errorCode = 0;
         return true;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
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
 * @identifier _SafeCls_3416 = "_-Ra"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_6722 = "_-eY"
 */
