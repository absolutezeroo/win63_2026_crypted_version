package _SafePkg_2037
{
   import _SafePkg_2643._SafeCls_4115;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3105 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3105(param1:Function)
      {
         super(param1,_SafeCls_4115);
      }
      
      public function getParser() : _SafeCls_4115
      {
         return _SafeStr_4545 as _SafeCls_4115;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3105 = "_-v1E"
 * @identifier _SafeCls_4115 = "_-z0"
 * @identifier _SafePkg_2037 = "_-02n"
 * @identifier _SafePkg_2643 = "_-32t"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
