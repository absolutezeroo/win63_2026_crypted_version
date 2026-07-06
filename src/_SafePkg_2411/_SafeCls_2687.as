package _SafePkg_2411
{
   import _SafePkg_2638._SafeCls_2979;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2687 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2687(param1:Function)
      {
         super(param1,_SafeCls_2979);
      }
      
      public function getParser() : _SafeCls_2979
      {
         return _SafeStr_4545 as _SafeCls_2979;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2687 = "_-t1c"
 * @identifier _SafeCls_2979 = "_-L2I"
 * @identifier _SafePkg_2411 = "_-82W"
 * @identifier _SafePkg_2638 = "_-qk"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
