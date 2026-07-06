package _SafePkg_2010
{
   import _SafePkg_1810._SafeCls_2925;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2011 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2011(param1:Function)
      {
         super(param1,_SafeCls_2925);
      }
      
      public function get amount() : int
      {
         return (_SafeStr_4545 as _SafeCls_2925).amount;
      }
      
      public function get change() : int
      {
         return (_SafeStr_4545 as _SafeCls_2925).change;
      }
      
      public function get type() : int
      {
         return (_SafeStr_4545 as _SafeCls_2925).type;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2011 = "_-eI"
 * @identifier _SafeCls_2925 = "_-4e"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
