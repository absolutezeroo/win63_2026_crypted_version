package _SafePkg_1976
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.quest._SafeCls_4396;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2772 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2772(param1:Function)
      {
         super(param1,_SafeCls_4396);
      }
      
      public function getParser() : _SafeCls_4396
      {
         return this._SafeStr_4545 as _SafeCls_4396;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2772 = "_-W2c"
 * @identifier _SafeCls_4396 = "_-9R"
 * @identifier _SafePkg_1976 = "_-E5"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
