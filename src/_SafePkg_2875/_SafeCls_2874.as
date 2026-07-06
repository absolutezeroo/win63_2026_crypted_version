package _SafePkg_2875
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2874 implements IMessageParser
   {
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      private var _SafeStr_5422:uint;
      
      public function _SafeCls_2874()
      {
         super();
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      public function get dir() : uint
      {
         return _SafeStr_5422;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4555 = 0;
         _SafeStr_4557 = 0;
         _SafeStr_5422 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4555 = param1.readInteger();
         _SafeStr_4557 = param1.readInteger();
         _SafeStr_5422 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2874 = "_-31u"
 * @identifier _SafePkg_2875 = "_-b7"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_5422 = "_-Y1J"
 */
