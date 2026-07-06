package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3623
   {
      
      private var _groupId:int;
      
      private var _groupName:String;
      
      private var _badgeCode:String;
      
      private var _primaryColor:String;
      
      private var _secondaryColor:String;
      
      private var _SafeStr_9138:Boolean;
      
      private var _SafeStr_5889:int;
      
      private var _SafeStr_8813:Boolean;
      
      public function _SafeCls_3623(param1:IMessageDataWrapper)
      {
         super();
         _groupId = param1.readInteger();
         _groupName = param1.readString();
         _badgeCode = param1.readString();
         _primaryColor = param1.readString();
         _secondaryColor = param1.readString();
         _SafeStr_9138 = param1.readBoolean();
         _SafeStr_5889 = param1.readInteger();
         _SafeStr_8813 = param1.readBoolean();
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
      
      public function get primaryColor() : String
      {
         return _primaryColor;
      }
      
      public function get secondaryColor() : String
      {
         return _secondaryColor;
      }
      
      public function get favourite() : Boolean
      {
         return _SafeStr_9138;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function get hasForum() : Boolean
      {
         return _SafeStr_8813;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3623 = "_-Q17"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_8813 = "_-K17"
 * @identifier _SafeStr_9138 = "_-V2G"
 */
