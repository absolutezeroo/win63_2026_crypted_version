package _SafePkg_1932
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2414 implements IMessageParser
   {
      
      private var _offerId:int;
      
      private var _SafeStr_7256:Boolean;
      
      public function _SafeCls_2414()
      {
         super();
      }
      
      public function get success() : Boolean
      {
         return _SafeStr_7256;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _offerId = param1.readInteger();
         _SafeStr_7256 = param1.readBoolean();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2414 = "_-N1H"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_7256 = "_-xp"
 */
