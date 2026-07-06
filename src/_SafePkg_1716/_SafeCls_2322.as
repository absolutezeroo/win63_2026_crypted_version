package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_3506;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2322 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2322(param1:Function)
      {
         super(param1,_SafeCls_3506);
      }
      
      public function getParser() : _SafeCls_3506
      {
         return this._SafeStr_4545 as _SafeCls_3506;
      }
      
      public function get instantlyRefreshCatalogue() : Boolean
      {
         return getParser().instantlyRefreshCatalogue;
      }
      
      public function get newFurniDataHash() : String
      {
         return getParser().newFurniDataHash;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2322 = "_-92e"
 * @identifier _SafeCls_3506 = "_-e19"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
