package _SafePkg_4264
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4277 implements IMessageParser
   {
      
      private var _stuffId:int;
      
      private var _SafeStr_7624:Boolean;
      
      public function _SafeCls_4277()
      {
         super();
      }
      
      public function get stuffId() : int
      {
         return _stuffId;
      }
      
      public function get isOwner() : Boolean
      {
         return _SafeStr_7624;
      }
      
      public function flush() : Boolean
      {
         _stuffId = -1;
         _SafeStr_7624 = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _stuffId = param1.readInteger();
         _SafeStr_7624 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4277 = "_-d1r"
 * @identifier _SafePkg_4264 = "_-32M"
 * @identifier _SafeStr_7624 = "_-b22"
 */
