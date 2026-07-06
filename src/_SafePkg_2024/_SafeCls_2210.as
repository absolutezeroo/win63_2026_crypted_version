package _SafePkg_2024
{
   import _SafePkg_2933._SafeCls_3929;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2210 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2210(param1:Function)
      {
         super(param1,_SafeCls_3929);
      }
      
      public function getParser() : _SafeCls_3929
      {
         return _SafeStr_4545 as _SafeCls_3929;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2210 = "_-Zs"
 * @identifier _SafeCls_3929 = "_-029"
 * @identifier _SafePkg_2024 = "_-B2d"
 * @identifier _SafePkg_2933 = "_-L1G"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
