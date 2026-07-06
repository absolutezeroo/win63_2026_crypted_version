package _SafePkg_1932
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3972 implements IMessageParser
   {
      
      private var _SafeStr_5699:int;
      
      private var _SafeStr_9689:int = -1;
      
      private var _SafeStr_10016:int = -1;
      
      private var _SafeStr_8110:int = -1;
      
      public function _SafeCls_3972()
      {
         super();
      }
      
      public function get result() : int
      {
         return _SafeStr_5699;
      }
      
      public function get offerId() : int
      {
         return _SafeStr_9689;
      }
      
      public function get newPrice() : int
      {
         return _SafeStr_10016;
      }
      
      public function get requestedOfferId() : int
      {
         return _SafeStr_8110;
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_5699 = param1.readInteger();
         _SafeStr_9689 = param1.readInteger();
         _SafeStr_10016 = param1.readInteger();
         _SafeStr_8110 = param1.readInteger();
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3972 = "_-61Z"
 * @identifier _SafePkg_1932 = "_-W1S"
 * @identifier _SafeStr_5699 = "_-52C"
 * @identifier _SafeStr_8110 = "_-u1l"
 * @identifier _SafeStr_9689 = "_-J2h"
 * @identifier _SafeStr_10016 = "_-C1m"
 */
