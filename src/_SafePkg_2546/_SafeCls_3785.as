package _SafePkg_2546
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3785 implements IMessageParser
   {
      
      public static const _SafeStr_11555:int = 7;
      
      public static const _SafeStr_10575:int = 8;
      
      private var _SafeStr_7389:int;
      
      private var _otherUserName:String;
      
      public function _SafeCls_3785()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7389 = param1.readInteger();
         _otherUserName = param1.readString();
         return true;
      }
      
      public function get reason() : int
      {
         return _SafeStr_7389;
      }
      
      public function get otherUserName() : String
      {
         return _otherUserName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3785 = "_-N2B"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafeStr_7389 = "_-O2E"
 * @identifier _SafeStr_10575 = "_-N2g"
 * @identifier _SafeStr_11555 = "_-aR"
 */
