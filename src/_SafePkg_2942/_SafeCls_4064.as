package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4064 implements IMessageParser
   {
      
      private var _expiryTime:int;
      
      public function _SafeCls_4064()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _expiryTime = param1.readInteger();
         return true;
      }
      
      public function get expiryTime() : int
      {
         return _expiryTime;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4064 = "_-B2t"
 * @identifier _SafePkg_2942 = "_-f1S"
 */
