package _SafePkg_3055
{
   import _SafePkg_2638._SafeCls_2979;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   public class UserGameAchievementsMessageParser implements IMessageParser
   {
      
      private var _SafeStr_7618:int;
      
      private var _SafeStr_6150:_SafeCls_2979;
      
      public function UserGameAchievementsMessageParser()
      {
         super();
      }
      
      public function flush() : Boolean
      {
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         _SafeStr_7618 = param1.readInteger();
         _SafeStr_6150 = new _SafeCls_2979();
         _SafeStr_6150.parse(param1);
         return true;
      }
      
      public function get gameTypeId() : int
      {
         return _SafeStr_7618;
      }
      
      public function get achievements() : Array
      {
         return _SafeStr_6150.achievements;
      }
      
      public function get defaultCategory() : String
      {
         return _SafeStr_6150.defaultCategory;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2979 = "_-L2I"
 * @identifier _SafePkg_2638 = "_-qk"
 * @identifier _SafePkg_3055 = "_-G1W"
 * @identifier _SafeStr_6150 = "_-C1c"
 * @identifier _SafeStr_7618 = "_-Cv"
 */
