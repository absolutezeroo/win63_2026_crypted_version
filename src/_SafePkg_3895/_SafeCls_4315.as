package _SafePkg_3895
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4315 implements IMessageParser
   {
      
      private var _status:int;
      
      private var _SafeStr_6722:int;
      
      public function _SafeCls_4315()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _status = param1.readShort();
         _SafeStr_6722 = param1.readInteger();
         return true;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4315 = "_-d17"
 * @identifier _SafePkg_3895 = "_-O1d"
 * @identifier _SafeStr_6722 = "_-eY"
 */
