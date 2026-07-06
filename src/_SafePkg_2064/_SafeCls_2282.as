package _SafePkg_2064
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2282 implements IMessageParser
   {
      
      private var _flatId:int;
      
      private var _SafeStr_10065:String;
      
      public function _SafeCls_2282()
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
         this._SafeStr_10065 = param1.readString();
         _SafeCls_51.log("FLAT CREATED: " + this._flatId + ", " + this._SafeStr_10065);
         return true;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get flatName() : String
      {
         return _SafeStr_10065;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_2282 = "_-C2p"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_10065 = "_-11k"
 */
