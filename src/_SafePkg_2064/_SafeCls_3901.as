package _SafePkg_2064
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3901 implements IMessageParser
   {
      
      private var _flatId:int;
      
      private var _SafeStr_7982:Boolean;
      
      public function _SafeCls_3901()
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
         this._SafeStr_7982 = param1.readBoolean();
         return true;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get added() : Boolean
      {
         return _SafeStr_7982;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3901 = "_-o1f"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_7982 = "_-O1o"
 */
