package _SafePkg_1721
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class SnowWarGameObjectData
   {
      
      public static const _SafeStr_11527:int = 1;
      
      public static const _SafeStr_10844:int = 2;
      
      public static const _SafeStr_10816:int = 3;
      
      public static const _SafeStr_10828:int = 4;
      
      public static const _SafeStr_11563:int = 5;
      
      protected var _SafeStr_6990:Array = [];
      
      public function SnowWarGameObjectData(param1:int, param2:int)
      {
         super();
         setVariable(0,param1);
         setVariable(1,param2);
      }
      
      public static function create(param1:int, param2:int) : SnowWarGameObjectData
      {
         switch(param1 - 1)
         {
            case 0:
               return new SnowballGameObjectData(param1,param2);
            case 1:
               return new TreeGameObjectData(param1,param2);
            case 2:
               return new SnowballPileGameObjectData(param1,param2);
            case 3:
               return new SnowballMachineGameObjectData(param1,param2);
            case 4:
               return new HumanGameObjectData(param1,param2);
            default:
               return null;
         }
      }
      
      public function get type() : int
      {
         return getVariable(0);
      }
      
      public function get id() : int
      {
         return getVariable(1);
      }
      
      public function getVariable(param1:int) : int
      {
         return _SafeStr_6990[param1];
      }
      
      protected function setVariable(param1:int, param2:int) : void
      {
         _SafeStr_6990[param1] = param2;
      }
      
      protected function parseVariables(param1:IMessageDataWrapper, param2:int) : void
      {
         var _loc3_:int = 0;
         _loc3_ = 2;
         while(_loc3_ < param2)
         {
            _SafeStr_6990.push(param1.readInteger());
            _loc3_++;
         }
      }
      
      public function parse(param1:IMessageDataWrapper) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_1721 = "_-o1H"
 * @identifier _SafeStr_6990 = "_-y1n"
 * @identifier _SafeStr_10816 = "_-k9"
 * @identifier _SafeStr_10828 = "_-Q2o"
 * @identifier _SafeStr_10844 = "_-M7"
 * @identifier _SafeStr_11527 = "_-d1O"
 * @identifier _SafeStr_11563 = "_-i1c"
 */
