package _SafePkg_2010
{
   import _SafePkg_1810._SafeCls_2614;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3933 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_3933(param1:Function)
      {
         super(param1,_SafeCls_2614);
      }
      
      public function get messageText() : String
      {
         return (_SafeStr_4545 as _SafeCls_2614).messageText;
      }
      
      public function getParser() : _SafeCls_2614
      {
         return _SafeStr_4545 as _SafeCls_2614;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2614 = "_-F2o"
 * @identifier _SafeCls_3933 = "_-T8"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
