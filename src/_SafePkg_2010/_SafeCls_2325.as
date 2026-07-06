package _SafePkg_2010
{
   import _SafePkg_1810._SafeCls_3862;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2325 extends MessageEvent implements IMessageEvent
   {
      
      public function _SafeCls_2325(param1:Function)
      {
         super(param1,_SafeCls_3862);
      }
      
      public function get points() : Dictionary
      {
         return (_SafeStr_4545 as _SafeCls_3862).points;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2325 = "_-02Q"
 * @identifier _SafeCls_3862 = "_-o13"
 * @identifier _SafePkg_1810 = "_-Rz"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
