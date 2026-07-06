package _SafePkg_2918
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3507 implements IMessageParser
   {
      
      private var _SafeStr_8298:int = 0;
      
      private var _SafeStr_7807:int = 0;
      
      public function _SafeCls_3507()
      {
         super();
      }
      
      public function get userIndex() : int
      {
         return _SafeStr_8298;
      }
      
      public function get specialSystemType() : int
      {
         return _SafeStr_7807;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8298 = 0;
         _SafeStr_7807 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_8298 = param1.readInteger();
         _SafeStr_7807 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3507 = "_-42U"
 * @identifier _SafePkg_2918 = "_-g4"
 * @identifier _SafeStr_7807 = "_-Z22"
 * @identifier _SafeStr_8298 = "_-l1W"
 */
