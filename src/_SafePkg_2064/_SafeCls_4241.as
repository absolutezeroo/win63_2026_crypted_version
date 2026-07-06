package _SafePkg_2064
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4241 implements IMessageParser
   {
      
      private var _flatId:int;
      
      private var _SafeStr_6204:int;
      
      public function _SafeCls_4241()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         this._flatId = param1.readInteger();
         this._SafeStr_6204 = param1.readInteger();
         return true;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get resultCode() : int
      {
         return _SafeStr_6204;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4241 = "_-Go"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_6204 = "_-XO"
 */
