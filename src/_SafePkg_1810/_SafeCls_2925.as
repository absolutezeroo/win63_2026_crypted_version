package _SafePkg_1810
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2925 implements IMessageParser
   {
      
      private var _amount:int = 0;
      
      private var _SafeStr_9237:int = 0;
      
      private var _SafeStr_4778:int;
      
      public function _SafeCls_2925()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _amount = param1.readInteger();
         _SafeStr_9237 = param1.readInteger();
         _SafeStr_4778 = param1.readInteger();
         return true;
      }
      
      public function get amount() : int
      {
         return _amount;
      }
      
      public function get change() : int
      {
         return _SafeStr_9237;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2925 = "_-4e"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_9237 = "_-71v"
 */
