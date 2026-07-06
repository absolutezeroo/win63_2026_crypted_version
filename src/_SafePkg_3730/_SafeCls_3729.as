package _SafePkg_3730
{
   import _SafePkg_4026._SafeCls_4191;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3729 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3729(param1:Function)
      {
         super(param1,_SafeCls_4191);
      }
      
      public function getParser() : _SafeCls_4191
      {
         return this._SafeStr_4545 as _SafeCls_4191;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3729 = "_-Z2X"
 * @identifier _SafeCls_4191 = "_-62r"
 * @identifier _SafePkg_3730 = "_-S22"
 * @identifier _SafePkg_4026 = "_-Am"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
