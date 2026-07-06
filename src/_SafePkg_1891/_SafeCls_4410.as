package _SafePkg_1891
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4410 implements IMessageParser
   {
      
      private var _SafeStr_7664:int = -1;
      
      private var _SafeStr_8258:int = 0;
      
      public function _SafeCls_4410()
      {
         super();
      }
      
      public function get giverUserId() : int
      {
         return _SafeStr_7664;
      }
      
      public function get handItemType() : int
      {
         return _SafeStr_8258;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7664 = -1;
         _SafeStr_8258 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7664 = param1.readInteger();
         _SafeStr_8258 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4410 = "_-01D"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafeStr_7664 = "_-41h"
 * @identifier _SafeStr_8258 = "_-Z1M"
 */
