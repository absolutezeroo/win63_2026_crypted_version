package _SafePkg_3468
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4117 implements IMessageParser
   {
      
      private var _SafeStr_8003:Boolean;
      
      private var _SafeStr_7678:int;
      
      private var _SafeStr_8211:int;
      
      public function _SafeCls_4117()
      {
         super();
      }
      
      public function get isUnlocked() : Boolean
      {
         return _SafeStr_8003;
      }
      
      public function get totalBalance() : int
      {
         return _SafeStr_7678;
      }
      
      public function get withdrawBalance() : int
      {
         return _SafeStr_8211;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8003 = false;
         _SafeStr_7678 = 0;
         _SafeStr_8211 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8003 = param1.readBoolean();
         _SafeStr_7678 = param1.readInteger();
         _SafeStr_8211 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4117 = "_-E3"
 * @identifier _SafePkg_3468 = "_-E2v"
 * @identifier _SafeStr_7678 = "_-iD"
 * @identifier _SafeStr_8003 = "_-G2G"
 * @identifier _SafeStr_8211 = "_-l1o"
 */
