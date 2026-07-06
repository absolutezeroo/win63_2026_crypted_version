package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2945 implements IMessageParser
   {
      
      private var _SafeStr_9353:int;
      
      public function _SafeCls_2945()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_9353 = param1.readInteger();
         return true;
      }
      
      public function get furniCount() : int
      {
         return _SafeStr_9353;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2945 = "_-E1l"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_9353 = "_-h1o"
 */
