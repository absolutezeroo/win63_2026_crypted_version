package _SafePkg_2514
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2620 implements IMessageParser
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_9833:int;
      
      public function _SafeCls_2620()
      {
         super();
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_9833 = param1.readInteger();
         return true;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get itemsLeft() : int
      {
         return _SafeStr_9833;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2620 = "_-f1R"
 * @identifier _SafePkg_2514 = "_-zO"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_9833 = "_-ne"
 */
