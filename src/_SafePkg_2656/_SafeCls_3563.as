package _SafePkg_2656
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3563 implements IMessageParser
   {
      
      private var _SafeStr_7659:String;
      
      private var _SafeStr_7966:int;
      
      private var _SafeStr_7887:int;
      
      public function _SafeCls_3563()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7659 = null;
         _SafeStr_7966 = 0;
         _SafeStr_7887 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7659 = param1.readString();
         _SafeStr_7966 = param1.readInteger();
         _SafeStr_7887 = param1.readInteger();
         return true;
      }
      
      public function get huntId() : String
      {
         return _SafeStr_7659;
      }
      
      public function get requiredLevel() : int
      {
         return _SafeStr_7966;
      }
      
      public function get requiredLevelPaying() : int
      {
         return _SafeStr_7887;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3563 = "_-U1G"
 * @identifier _SafePkg_2656 = "_-42J"
 * @identifier _SafeStr_7659 = "_-Ek"
 * @identifier _SafeStr_7887 = "_-NT"
 * @identifier _SafeStr_7966 = "_-ZF"
 */
