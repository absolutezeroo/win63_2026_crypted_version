package _SafePkg_2656
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   public class TreasureHuntWinnerInfo
   {
      
      private var _SafeStr_7659:String;
      
      private var _SafeStr_5971:int;
      
      private var _userName:String;
      
      private var _SafeStr_9505:String;
      
      private var _SafeStr_9871:String;
      
      public function TreasureHuntWinnerInfo(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_7659 = param1.readString();
         _SafeStr_5971 = param1.readInteger();
         _userName = param1.readString();
         _SafeStr_9505 = param1.readString();
         _SafeStr_9871 = param1.readString();
      }
      
      public function get huntId() : String
      {
         return _SafeStr_7659;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get userName() : String
      {
         return _userName;
      }
      
      public function get userFigure() : String
      {
         return _SafeStr_9505;
      }
      
      public function get userGender() : String
      {
         return _SafeStr_9871;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2656 = "_-42J"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7659 = "_-Ek"
 * @identifier _SafeStr_9505 = "_-J21"
 * @identifier _SafeStr_9871 = "_-R1P"
 */
