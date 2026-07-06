package _SafePkg_3435
{
   import _SafePkg_3525._SafeCls_3524;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.communication.messages.MessageEvent;
   
   public class NftEmeraldConvertResultMessageEvent extends MessageEvent implements IMessageEvent
   {
      
      public function NftEmeraldConvertResultMessageEvent(param1:Function)
      {
         super(param1,_SafeCls_3524);
      }
      
      public function getParser() : _SafeCls_3524
      {
         return _SafeStr_4545 as _SafeCls_3524;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3524 = "_-c1W"
 * @identifier _SafePkg_3435 = "_-r16"
 * @identifier _SafePkg_3525 = "_-GI"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
