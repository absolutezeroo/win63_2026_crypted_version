package _SafePkg_1714
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4113 implements IMessageParser
   {
      
      private var _offerId:int;
      
      private var _SafeStr_9761:Boolean;
      
      public function _SafeCls_4113()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _offerId = param1.readInteger();
         _SafeStr_9761 = param1.readBoolean();
         return true;
      }
      
      public function get offerId() : int
      {
         return _offerId;
      }
      
      public function get isGiftable() : Boolean
      {
         return _SafeStr_9761;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4113 = "_-y9"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafeStr_9761 = "_-U1Y"
 */
