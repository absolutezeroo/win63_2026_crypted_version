package _SafePkg_2651
{
   import _SafePkg_2546._SafeCls_2949;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3275 extends MessageEvent
   {
      
      public function _SafeCls_3275(param1:Function, param2:Class)
      {
         super(param1,param2);
      }
      
      public function get userID() : int
      {
         return getParser().userID;
      }
      
      public function get userAccepts() : Boolean
      {
         return getParser().userAccepts;
      }
      
      public function getParser() : _SafeCls_2949
      {
         return _SafeStr_4545 as _SafeCls_2949;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2949 = "_-G1N"
 * @identifier _SafeCls_3275 = "_-31Y"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafePkg_2651 = "_-vf"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
