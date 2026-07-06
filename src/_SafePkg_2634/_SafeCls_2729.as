package _SafePkg_2634
{
   import _SafePkg_2740._SafeCls_4418;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2729 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2729(param1:Function)
      {
         super(param1,_SafeCls_4418);
      }
      
      public function getParser() : _SafeCls_4418
      {
         return _SafeStr_4545 as _SafeCls_4418;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2729 = "_-L7"
 * @identifier _SafeCls_4418 = "_-wS"
 * @identifier _SafePkg_2634 = "_-AU"
 * @identifier _SafePkg_2740 = "_-q0"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
