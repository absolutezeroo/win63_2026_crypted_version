package _SafePkg_2056
{
   import _SafePkg_1753._SafeCls_3512;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3909 implements IMessageParser
   {
      
      private var _SafeStr_8323:int = -1;
      
      private var _SafeStr_7876:int = -1;
      
      private var _SafeStr_8097:_SafeCls_3512;
      
      public function _SafeCls_3909()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8323 = param1.readInteger();
         _SafeStr_7876 = param1.readInteger();
         _SafeStr_8097 = new _SafeCls_3512(param1);
         return true;
      }
      
      public function get issueId() : int
      {
         return _SafeStr_8323;
      }
      
      public function get accountId() : int
      {
         return _SafeStr_7876;
      }
      
      public function get sanctionType() : _SafeCls_3512
      {
         return _SafeStr_8097;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8323 = -1;
         _SafeStr_7876 = -1;
         _SafeStr_8097 = null;
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3512 = "_-VD"
 * @identifier _SafeCls_3909 = "_-o1T"
 * @identifier _SafePkg_1753 = "_-v1X"
 * @identifier _SafePkg_2056 = "_-b11"
 * @identifier _SafeStr_7876 = "_-Y1n"
 * @identifier _SafeStr_8097 = "_-y1S"
 * @identifier _SafeStr_8323 = "_-E1K"
 */
