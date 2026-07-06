package _SafePkg_3664
{
   import _SafePkg_3468._SafeCls_3503;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3663 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3663(param1:Function)
      {
         super(param1,_SafeCls_3503);
      }
      
      public function getParser() : _SafeCls_3503
      {
         return _SafeStr_4545 as _SafeCls_3503;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3503 = "_-c1z"
 * @identifier _SafeCls_3663 = "_-v1Y"
 * @identifier _SafePkg_3468 = "_-E2v"
 * @identifier _SafePkg_3664 = "_-Or"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
