package _SafePkg_2265
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   import com.sulake.habbo.communication.messages.parser.game.snowwar.data.GameObjectsData;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2264 implements IMessageParser
   {
      
      private var _SafeStr_4750:GameObjectsData;
      
      private var _SafeStr_6884:int;
      
      private var _SafeStr_7865:String;
      
      private var _SafeStr_6279:int;
      
      public function _SafeCls_2264()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_6884 = param1.readInteger();
         _SafeStr_7865 = param1.readString();
         _SafeStr_6279 = param1.readInteger();
         _SafeStr_4750 = new GameObjectsData(param1);
         return true;
      }
      
      public function get gameObjects() : GameObjectsData
      {
         return _SafeStr_4750;
      }
      
      public function get gameType() : int
      {
         return _SafeStr_6884;
      }
      
      public function get roomType() : String
      {
         return _SafeStr_7865;
      }
      
      public function get countDown() : int
      {
         return _SafeStr_6279;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2264 = "_-U2B"
 * @identifier _SafePkg_2265 = "_-nu"
 * @identifier _SafeStr_4750 = "_-S2z"
 * @identifier _SafeStr_6279 = "_-T1J"
 * @identifier _SafeStr_6884 = "_-Y1G"
 * @identifier _SafeStr_7865 = "_-f5"
 */
