package _SafePkg_4149
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class HumanStartsToMakeASnowballEventData extends SnowWarGameEventData
   {
      
      private var _SafeStr_9121:int;
      
      public function HumanStartsToMakeASnowballEventData(param1:int)
      {
         super(param1);
      }
      
      public function get humanGameObjectId() : int
      {
         return _SafeStr_9121;
      }
      
      override public function parse(param1:IMessageDataWrapper) : void
      {
         _SafeStr_9121 = param1.readInteger();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4149 = "_-M1n"
 * @identifier _SafeStr_9121 = "_-NC"
 */
