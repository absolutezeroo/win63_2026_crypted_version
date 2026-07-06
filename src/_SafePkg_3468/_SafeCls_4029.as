package _SafePkg_3468
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4029 implements IMessageParser
   {
      
      private var _SafeStr_8286:int;
      
      public function _SafeCls_4029()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8286 = param1.readByte();
         return true;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function get rewardCategory() : int
      {
         return _SafeStr_8286;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4029 = "_-Ag"
 * @identifier _SafePkg_3468 = "_-E2v"
 * @identifier _SafeStr_8286 = "_-JD"
 */
