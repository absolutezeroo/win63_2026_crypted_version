package _SafePkg_2546
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3135 implements IMessageParser
   {
      
      private var _SafeStr_7621:int;
      
      private var _SafeStr_7870:Boolean;
      
      private var _SafeStr_7970:int;
      
      private var _otherUserCanTrade:Boolean;
      
      public function _SafeCls_3135()
      {
         super();
      }
      
      public function get userID() : int
      {
         return _SafeStr_7621;
      }
      
      public function get userCanTrade() : Boolean
      {
         return _SafeStr_7870;
      }
      
      public function get otherUserID() : int
      {
         return _SafeStr_7970;
      }
      
      public function get otherUserCanTrade() : Boolean
      {
         return _otherUserCanTrade;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_7621 = -1;
         _SafeStr_7870 = false;
         _SafeStr_7970 = -1;
         _otherUserCanTrade = false;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7621 = param1.readInteger();
         _SafeStr_7870 = param1.readInteger() == 1;
         _SafeStr_7970 = param1.readInteger();
         _otherUserCanTrade = param1.readInteger() == 1;
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3135 = "_-wX"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafeStr_7621 = "_-A1e"
 * @identifier _SafeStr_7870 = "_-s1J"
 * @identifier _SafeStr_7970 = "_-3z"
 */
