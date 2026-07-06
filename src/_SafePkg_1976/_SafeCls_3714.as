package _SafePkg_1976
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_3084;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3714 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3714(param1:Function)
      {
         super(param1,_SafeCls_3084);
      }
      
      public function getParser() : _SafeCls_3084
      {
         return _SafeStr_4545 as _SafeCls_3084;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3084 = "_-YZ"
 * @identifier _SafeCls_3714 = "_-a13"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
