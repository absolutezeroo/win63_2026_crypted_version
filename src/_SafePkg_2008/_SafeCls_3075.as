package _SafePkg_2008
{
   import _SafePkg_2064._SafeCls_4306;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3075 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3075(param1:Function)
      {
         super(param1,_SafeCls_4306);
      }
      
      public function get userName() : String
      {
         return (this._SafeStr_4545 as _SafeCls_4306).userName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3075 = "_-N1e"
 * @identifier _SafeCls_4306 = "_-4x"
 * @identifier _SafePkg_2008 = "_-G2K"
 * @identifier _SafePkg_2064 = "_-d6"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
