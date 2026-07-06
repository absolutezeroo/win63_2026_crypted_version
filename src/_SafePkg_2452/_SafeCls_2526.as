package _SafePkg_2452
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2526 implements IMessageParser
   {
      
      private var _flatId:int;
      
      private var _SafeStr_5971:int;
      
      public function _SafeCls_2526()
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
         this._SafeStr_5971 = param1.readInteger();
         return true;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2526 = "_-6w"
 * @identifier _SafePkg_2452 = "_-94"
 * @identifier _SafeStr_5971 = "_-E11"
 */
