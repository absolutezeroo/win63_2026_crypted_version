package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2450 implements IMessageParser
   {
      
      private var _SafeStr_7108:int = 0;
      
      private var _SafeStr_8149:int = -1;
      
      public function _SafeCls_2450()
      {
         super();
      }
      
      public function get itemId() : int
      {
         return _SafeStr_7108;
      }
      
      public function get pickerId() : int
      {
         return _SafeStr_8149;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7108 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_7108 = int(param1.readString());
         _SafeStr_8149 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2450 = "_-K2v"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_7108 = "_-Q9"
 * @identifier _SafeStr_8149 = "_-aS"
 */
