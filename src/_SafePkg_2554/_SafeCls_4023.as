package _SafePkg_2554
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4023 implements IMessageParser
   {
      
      private var _SafeStr_7578:int;
      
      private var _SafeStr_7746:int;
      
      public function _SafeCls_4023()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7746 = -1;
         _SafeStr_7578 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7746 = param1.readInteger();
         _SafeStr_7578 = param1.readInteger();
         return true;
      }
      
      public function get rarityCategory() : int
      {
         return _SafeStr_7578;
      }
      
      public function get petId() : int
      {
         return _SafeStr_7746;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4023 = "_-E2"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_7578 = "_-eu"
 * @identifier _SafeStr_7746 = "_-Y2Q"
 */
