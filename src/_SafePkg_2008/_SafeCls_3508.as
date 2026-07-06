package _SafePkg_2008
{
   import _SafePkg_2064._SafeCls_3137;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3508 extends MessageEvent
   {
      
      public function _SafeCls_3508(param1:Function)
      {
         super(param1,_SafeCls_3137);
      }
      
      public function get globalId() : String
      {
         return (this._SafeStr_4545 as _SafeCls_3137).globalId;
      }
      
      public function get convertedId() : int
      {
         return (this._SafeStr_4545 as _SafeCls_3137).convertedId;
      }
      
      public function getParser() : _SafeCls_3137
      {
         return _SafeStr_4545 as _SafeCls_3137;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3137 = "_-oi"
 * @identifier _SafeCls_3508 = "_-72U"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
