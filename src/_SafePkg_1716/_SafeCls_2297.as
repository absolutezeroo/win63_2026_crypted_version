package _SafePkg_1716
{
   import _SafePkg_1714._SafeCls_1713;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2297 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2297(param1:Function)
      {
         super(param1,_SafeCls_1713);
      }
      
      public function getParser() : _SafeCls_1713
      {
         return this._SafeStr_4545 as _SafeCls_1713;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1713 = "_-I1Z"
 * @identifier _SafeCls_2297 = "_-X2J"
 * @identifier _SafePkg_1714 = "_-H1u"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
