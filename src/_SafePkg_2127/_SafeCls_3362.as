package _SafePkg_2127
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.collectibles._SafeCls_4207;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3362 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3362(param1:Function)
      {
         super(param1,_SafeCls_4207);
      }
      
      public function getParser() : _SafeCls_4207
      {
         return _SafeStr_4545 as _SafeCls_4207;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3362 = "_-I2t"
 * @identifier _SafeCls_4207 = "_-j15"
 * @identifier _SafePkg_2127 = "_-Mr"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
