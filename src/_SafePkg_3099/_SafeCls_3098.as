package _SafePkg_3099
{
   import _SafePkg_2656._SafeCls_3955;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3098 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3098(param1:Function)
      {
         super(param1,_SafeCls_3955);
      }
      
      public function getParser() : _SafeCls_3955
      {
         return _SafeStr_4545 as _SafeCls_3955;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3098 = "_-T1Y"
 * @identifier _SafeCls_3955 = "_-dW"
 * @identifier _SafePkg_2656 = "_-42J"
 * @identifier _SafePkg_3099 = "_-iq"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
