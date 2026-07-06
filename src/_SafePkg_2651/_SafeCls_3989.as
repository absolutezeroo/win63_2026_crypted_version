package _SafePkg_2651
{
   import _SafePkg_2546._SafeCls_3634;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3989 extends MessageEvent
   {
      
      public function _SafeCls_3989(param1:Function, param2:Class)
      {
         super(param1,param2);
      }
      
      public function get userID() : int
      {
         return getParser().userID;
      }
      
      public function getParser() : _SafeCls_3634
      {
         return _SafeStr_4545 as _SafeCls_3634;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3634 = "_-w1M"
 * @identifier _SafeCls_3989 = "_-62S"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafePkg_2651 = "_-vf"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
