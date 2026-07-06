package _SafePkg_2953
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2952 implements IMessageParser
   {
      
      private var _SafeStr_8227:String;
      
      private var _SafeStr_8087:Boolean;
      
      public function _SafeCls_2952()
      {
         super();
      }
      
      public function get claimId() : String
      {
         return _SafeStr_8227;
      }
      
      public function get hasClaimed() : Boolean
      {
         return _SafeStr_8087;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_8227 = null;
         _SafeStr_8087 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_8227 = param1.readString();
         _SafeStr_8087 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2952 = "_-R1J"
 * @identifier _SafePkg_2953 = "_-Yk"
 * @identifier _SafeStr_8087 = "_-W2r"
 * @identifier _SafeStr_8227 = "_-B1s"
 */
