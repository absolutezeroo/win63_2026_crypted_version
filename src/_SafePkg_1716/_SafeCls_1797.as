package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_2912;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1797 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_1797(param1:Function)
      {
         super(param1,_SafeCls_2912);
      }
      
      public function getParser() : _SafeCls_2912
      {
         return this._SafeStr_4545 as _SafeCls_2912;
      }
      
      public function get root() : _SafeCls_3551
      {
         return getParser().root;
      }
      
      public function get newAdditionsAvailable() : Boolean
      {
         return getParser().newAdditionsAvailable;
      }
      
      public function get catalogType() : String
      {
         return getParser().catalogType;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1797 = "_-62D"
 * @identifier _SafeCls_2912 = "_-P23"
 * @identifier _SafeCls_3551 = "_-7g"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
