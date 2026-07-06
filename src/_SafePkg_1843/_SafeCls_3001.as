package _SafePkg_1843
{
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import com.sulake.habbo.communication.messages.parser.help._SafeCls_4102;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3001 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3001(param1:Function)
      {
         super(param1,_SafeCls_4102);
      }
      
      public function getParser() : _SafeCls_4102
      {
         return _SafeStr_4545 as _SafeCls_4102;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3001 = "_-7F"
 * @identifier _SafeCls_4102 = "_-E1Y"
 * @identifier _SafePkg_1843 = "_-fE"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
