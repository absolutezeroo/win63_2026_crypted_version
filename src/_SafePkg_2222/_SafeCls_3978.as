package _SafePkg_2222
{
   import _SafePkg_1737._SafeCls_4210;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3978 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3978(param1:Function)
      {
         super(param1,_SafeCls_4210);
      }
      
      public function getParser() : _SafeCls_4210
      {
         return _SafeStr_4545 as _SafeCls_4210;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3978 = "_-CR"
 * @identifier _SafeCls_4210 = "_-B1w"
 * @identifier _SafePkg_1737 = "_-82O"
 * @identifier _SafePkg_2222 = "_-21q"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
