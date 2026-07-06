package _SafePkg_1759
{
   import _SafePkg_1869._SafeCls_4255;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3703 extends MessageEvent implements IMessageEvent
   {
      
      public static const _SafeStr_11604:int = 0;
      
      public static const _SafeStr_11446:int = 1;
      
      public function _SafeCls_3703(param1:Function)
      {
         super(param1,_SafeCls_4255);
      }
      
      private function getParser() : _SafeCls_4255
      {
         return this._SafeStr_4545 as _SafeCls_4255;
      }
      
      public function get outfits() : Array
      {
         return getParser().outfits;
      }
      
      public function get state() : int
      {
         return getParser().state;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3703 = "_-YX"
 * @identifier _SafeCls_4255 = "_-1H"
 * @identifier _SafePkg_1759 = "_-U1f"
 * @identifier _SafePkg_1869 = "_-DD"
 * @identifier _SafeStr_4545 = "_-F2O"
 * @identifier _SafeStr_11446 = "_-U1t"
 * @identifier _SafeStr_11604 = "_-P2Y"
 */
