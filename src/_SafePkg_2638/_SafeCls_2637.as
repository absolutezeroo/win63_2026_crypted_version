package _SafePkg_2638
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2637 implements IMessageParser
   {
      
      private var _SafeStr_5404:int;
      
      public function _SafeCls_2637()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5404 = param1.readInteger();
         return true;
      }
      
      public function get score() : int
      {
         return _SafeStr_5404;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2637 = "_-QU"
 * @identifier _SafePkg_2638 = "_-qk"
 * @identifier _SafeStr_5404 = "_-vv"
 */
