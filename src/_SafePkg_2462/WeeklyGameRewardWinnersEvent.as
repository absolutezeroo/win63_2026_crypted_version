package _SafePkg_2462
{
   import _SafePkg_4040._SafeCls_4039;
   import com.sulake.core.communication.messages.MessageEvent;
   
   public class WeeklyGameRewardWinnersEvent extends MessageEvent
   {
      
      public function WeeklyGameRewardWinnersEvent(param1:Function)
      {
         super(param1,_SafeCls_4039);
      }
      
      public function getParser() : _SafeCls_4039
      {
         return this._SafeStr_4545 as _SafeCls_4039;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4039 = "_-H2I"
 * @identifier _SafePkg_2462 = "_-SR"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
