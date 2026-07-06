package _SafePkg_4149
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class HumanThrowsSnowballAtHumanEventData extends SnowWarGameEventData
   {
      
      private var _SafeStr_9121:int;
      
      private var _SafeStr_8959:int;
      
      private var _SafeStr_4807:int;
      
      public function HumanThrowsSnowballAtHumanEventData(param1:int)
      {
         super(param1);
      }
      
      public function get humanGameObjectId() : int
      {
         return _SafeStr_9121;
      }
      
      public function get targetHumanGameObjectId() : int
      {
         return _SafeStr_8959;
      }
      
      public function get trajectory() : int
      {
         return _SafeStr_4807;
      }
      
      override public function parse(param1:IMessageDataWrapper) : void
      {
         _SafeStr_9121 = param1.readInteger();
         _SafeStr_8959 = param1.readInteger();
         _SafeStr_4807 = param1.readInteger();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4149 = "_-M1n"
 * @identifier _SafeStr_4807 = "_-L1x"
 * @identifier _SafeStr_8959 = "_-n1M"
 * @identifier _SafeStr_9121 = "_-NC"
 */
