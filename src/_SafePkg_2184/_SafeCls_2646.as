package _SafePkg_2184
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.core.communication.messages.IMessageParser;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2646 implements IMessageParser
   {
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_5898:String;
      
      private var _customInfo:String;
      
      private var _achievementScore:int;
      
      private var _SafeStr_7874:int = -1;
      
      public function _SafeCls_2646()
      {
         super();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get sex() : String
      {
         return _SafeStr_5898;
      }
      
      public function get customInfo() : String
      {
         return _customInfo;
      }
      
      public function get achievementScore() : int
      {
         return _achievementScore;
      }
      
      public function get badgesRank() : int
      {
         return _SafeStr_7874;
      }
      
      public function flush() : Boolean
      {
         _SafeStr_4872 = 0;
         _SafeStr_5551 = "";
         _SafeStr_5898 = "";
         _customInfo = "";
         _SafeStr_7874 = -1;
         return true;
      }
      
      public function parse(param1:IMessageDataWrapper) : Boolean
      {
         var _loc3_:int = 0;
         _SafeStr_4872 = param1.readInteger();
         _SafeStr_5551 = param1.readString();
         _SafeStr_5898 = param1.readString();
         _customInfo = param1.readString();
         _achievementScore = param1.readInteger();
         param1.readString();
         var _loc2_:int = param1.readInteger();
         _loc3_ = 0;
         while(_loc3_ < _loc2_)
         {
            param1.readInteger();
            param1.readInteger();
            param1.readInteger();
            _loc3_++;
         }
         _SafeStr_7874 = param1.readInteger();
         if(_SafeStr_5898)
         {
            _SafeStr_5898 = _SafeStr_5898.toUpperCase();
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2646 = "_-B1m"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5898 = "_-Cl"
 * @identifier _SafeStr_7874 = "_-Y2e"
 */
