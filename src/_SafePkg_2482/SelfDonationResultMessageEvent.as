package _SafePkg_2482
{
   import _SafePkg_3706._SafeCls_3705;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   public class SelfDonationResultMessageEvent extends MessageEvent implements IMessageEvent
   {
      
      public function SelfDonationResultMessageEvent(param1:Function)
      {
         super(param1,_SafeCls_3705);
      }
      
      public function getParser() : _SafeCls_3705
      {
         return _SafeStr_4545 as _SafeCls_3705;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3705 = "_-Ko"
 * @identifier _SafePkg_2482 = "_-I7"
 * @identifier _SafePkg_3706 = "_-L2z"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
