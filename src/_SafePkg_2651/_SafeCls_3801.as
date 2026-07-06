package _SafePkg_2651
{
   import _SafePkg_2546._SafeCls_3573;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3801 extends MessageEvent
   {
      
      public function _SafeCls_3801(param1:Function, param2:Class)
      {
         super(param1,param2);
      }
      
      public function get firstUserID() : int
      {
         return getParser().firstUserID;
      }
      
      public function get secondUserID() : int
      {
         return getParser().secondUserID;
      }
      
      public function get firstUserNumItems() : int
      {
         return getParser().firstUserNumItems;
      }
      
      public function get secondUserNumItems() : int
      {
         return getParser().secondUserNumItems;
      }
      
      public function get firstUserNumCredits() : int
      {
         return getParser().firstUserNumCredits;
      }
      
      public function get secondUserNumCredits() : int
      {
         return getParser().secondUserNumCredits;
      }
      
      public function get firstUserItemArray() : Array
      {
         return getParser().firstUserItemArray;
      }
      
      public function get secondUserItemArray() : Array
      {
         return getParser().secondUserItemArray;
      }
      
      public function getParser() : _SafeCls_3573
      {
         return _SafeStr_4545 as _SafeCls_3573;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3573 = "_-z1l"
 * @identifier _SafeCls_3801 = "_-f1t"
 * @identifier _SafePkg_2546 = "_-ru"
 * @identifier _SafePkg_2651 = "_-vf"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
