package _SafePkg_2651
{
   import _SafePkg_2546._SafeCls_3135;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3445 extends MessageEvent
   {
      
      public function _SafeCls_3445(param1:Function, param2:Class)
      {
         super(param1,param2);
      }
      
      public function get userID() : int
      {
         return getParser().userID;
      }
      
      public function get userCanTrade() : Boolean
      {
         return getParser().userCanTrade;
      }
      
      public function get otherUserID() : int
      {
         return getParser().otherUserID;
      }
      
      public function get otherUserCanTrade() : Boolean
      {
         return getParser().otherUserCanTrade;
      }
      
      public function getParser() : _SafeCls_3135
      {
         return _SafeStr_4545 as _SafeCls_3135;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3135 = "_-wX"
 * @identifier _SafeCls_3445 = "_-A29"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafePkg_2651 = "_-vf"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
