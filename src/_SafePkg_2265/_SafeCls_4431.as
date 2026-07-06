package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4431 implements IMessageParser
   {
      
      private var _SafeStr_6884:int;
      
      public function _SafeCls_4431()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         _SafeStr_6884 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6884 = param1.readInteger();
         return true;
      }
      
      public function get gameType() : int
      {
         return _SafeStr_6884;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4431 = "_-D1f"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_6884 = "_-Y1G"
 */
