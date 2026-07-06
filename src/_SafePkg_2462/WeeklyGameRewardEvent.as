package _SafePkg_2462
{
   import _SafePkg_4040._SafeCls_4272;
   import com.sulake.core.communication.messages.MessageEvent;
   
   public class WeeklyGameRewardEvent extends MessageEvent
   {
      
      public function WeeklyGameRewardEvent(param1:Function)
      {
         super(param1,_SafeCls_4272);
      }
      
      public function getParser() : _SafeCls_4272
      {
         return this._SafeStr_4545 as _SafeCls_4272;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4272 = "_-D1H"
 * @identifier _SafePkg_2462 = "_-SR"
 * @identifier _SafePkg_4040 = "_-U1m"
 * @identifier _SafeStr_4545 = "_-F2O"
 */
