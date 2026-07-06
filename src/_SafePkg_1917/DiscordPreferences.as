package _SafePkg_1917
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class DiscordPreferences
   {
      
      private var _SafeStr_9087:int;
      
      private var _SafeStr_9467:Boolean;
      
      private var _SafeStr_10118:Boolean;
      
      private var _SafeStr_9828:Boolean;
      
      private var _SafeStr_9430:Boolean;
      
      public function DiscordPreferences(param1:int, param2:Boolean, param3:Boolean, param4:Boolean, param5:Boolean)
      {
         super();
         _SafeStr_9087 = param1;
         _SafeStr_9467 = param2;
         _SafeStr_10118 = param3;
         _SafeStr_9828 = param4;
         _SafeStr_9430 = param5;
      }
      
      public static function readFromData(param1:IMessageDataWrapper) : DiscordPreferences
      {
         var _loc5_:int = param1.readInteger();
         var _loc4_:Boolean = param1.readBoolean();
         var _loc3_:Boolean = param1.readBoolean();
         var _loc2_:Boolean = param1.readBoolean();
         var _loc6_:Boolean = param1.readBoolean();
         return new DiscordPreferences(_loc5_,_loc4_,_loc3_,_loc2_,_loc6_);
      }
      
      public function get version() : int
      {
         return _SafeStr_9087;
      }
      
      public function get showHabbo() : Boolean
      {
         return _SafeStr_9467;
      }
      
      public function get shareActivity() : Boolean
      {
         return _SafeStr_10118;
      }
      
      public function get hideInHiddenRooms() : Boolean
      {
         return _SafeStr_9828;
      }
      
      public function get allowJoining() : Boolean
      {
         return _SafeStr_9430;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_1917 = "_-lu"
 * @identifier _SafeStr_9087 = "_-AT"
 * @identifier _SafeStr_9430 = "_-X29"
 * @identifier _SafeStr_9467 = "_-hE"
 * @identifier _SafeStr_9828 = "_-P"
 * @identifier _SafeStr_10118 = "_-C1E"
 */
