package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4382 implements IMessageParser
   {
      
      private var _code:int = 0;
      
      public function _SafeCls_4382()
      {
         super();
      }
      
      public function get code() : int
      {
         return _code;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _code = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4382 = "_-l1Z"
 * @identifier _SafePkg_2942 = "_-f1S"
 */
