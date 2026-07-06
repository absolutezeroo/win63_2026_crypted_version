package _SafePkg_2942
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2957 implements IMessageParser
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4717:int;
      
      public function _SafeCls_2957()
      {
         super();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get value() : int
      {
         return _SafeStr_4717;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4872 = -1;
         _SafeStr_4717 = 0;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_4717 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2957 = "_-dt"
 * @identifier _SafePkg_2942 = "_-f1S"
 * @identifier _SafeStr_4717 = "_-ie"
 * @identifier _SafeStr_4872 = "_-fR"
 */
