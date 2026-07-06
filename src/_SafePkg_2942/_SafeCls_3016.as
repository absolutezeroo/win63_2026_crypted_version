package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3016 implements IMessageParser
   {
      
      private var _SafeStr_4872:int;
      
      private var _status:int;
      
      public function _SafeCls_3016()
      {
         super();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4872 = -1;
         _status = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4872 = param1.readInteger();
         _status = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3016 = "_-f1Z"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4872 = "_-fR"
 */
