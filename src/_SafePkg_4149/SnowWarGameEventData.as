package _SafePkg_4149
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class SnowWarGameEventData
   {
      
      public static const _SafeStr_11320:int = 1;
      
      public static const _SafeStr_10740:int = 2;
      
      public static const _SafeStr_11083:int = 3;
      
      public static const _SafeStr_10563:int = 4;
      
      public static const _SafeStr_11057:int = 7;
      
      public static const _SafeStr_11042:int = 8;
      
      public static const _SafeStr_11065:int = 11;
      
      public static const _SafeStr_11538:int = 12;
      
      private var _SafeStr_4872:int;
      
      public function SnowWarGameEventData(param1:int)
      {
         super();
         _SafeStr_4872 = param1;
      }
      
      public static function create(param1:int) : SnowWarGameEventData
      {
         switch(param1 - 1)
         {
            case 0:
               return new HumanLeftGameEventData(param1);
            case 1:
               return new NewMoveTargetEventData(param1);
            case 2:
               return new HumanThrowsSnowballAtHumanEventData(param1);
            case 3:
               return new HumanThrowsSnowballAtPositionEventData(param1);
            case 6:
               return new HumanStartsToMakeASnowballEventData(param1);
            case 7:
               return new CreateSnowballEventData(param1);
            case 10:
               return new MachineCreatesSnowballEventData(param1);
            case 11:
               return new HumanGetsSnowballsFromMachineEventData(param1);
            default:
               return null;
         }
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_4149 = "_-M1n"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_10563 = "_-91u"
 * @identifier _SafeStr_10740 = "_-21c"
 * @identifier _SafeStr_11042 = "_-s1E"
 * @identifier _SafeStr_11057 = "_-Vo"
 * @identifier _SafeStr_11065 = "_-sH"
 * @identifier _SafeStr_11083 = "_-B2"
 * @identifier _SafeStr_11320 = "_-O1f"
 * @identifier _SafeStr_11538 = "_-51Y"
 */
