package _SafePkg_1891
{
   import _SafePkg_2554._SafeCls_2577;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2668 implements IMessageParser
   {
      
      public static const _SafeStr_11719:int = 16;
      
      private var _SafeStr_8820:int;
      
      private var _SafeStr_9723:int;
      
      private var _SafeStr_4853:_SafeCls_2577;
      
      public function _SafeCls_2668()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4853 = null;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8820 = param1.readInteger();
         _SafeStr_9723 = param1.readInteger();
         _SafeStr_4853 = new _SafeCls_2577(param1);
         return true;
      }
      
      public function get petOwnerId() : int
      {
         return _SafeStr_9723;
      }
      
      public function get respect() : int
      {
         return _SafeStr_8820;
      }
      
      public function get petData() : _SafeCls_2577
      {
         return _SafeStr_4853;
      }
      
      public function isTreat() : Boolean
      {
         return _SafeStr_4853.typeId == 16;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2577 = "_-D27"
 * @identifier _SafeCls_2668 = "_-8Z"
 * @identifier _SafePkg_1891 = "_-Q12"
 * @identifier _SafePkg_2554 = "_-X1P"
 * @identifier _SafeStr_4853 = "_-O2l"
 * @identifier _SafeStr_8820 = "_-U2O"
 * @identifier _SafeStr_9723 = "_-81R"
 * @identifier _SafeStr_11719 = "_-E1M"
 */
