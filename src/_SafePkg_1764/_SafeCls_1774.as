package _SafePkg_1764
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1774
   {
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      private var _SafeStr_4645:int;
      
      private var _SafeStr_7958:Boolean;
      
      private var _SafeStr_7996:Boolean;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_7619:int;
      
      private var _SafeStr_7860:String;
      
      private var _SafeStr_7699:String;
      
      private var _realName:String;
      
      private var _SafeStr_10252:String;
      
      private var _SafeStr_7767:Boolean;
      
      private var _SafeStr_8326:Boolean;
      
      private var _SafeStr_8157:Boolean;
      
      private var _relationshipStatus:int;
      
      public function _SafeCls_1774(param1:IMessageDataWrapper)
      {
         super();
         this._SafeStr_4872 = param1.readInteger();
         this._name = param1.readString();
         this._SafeStr_4645 = param1.readInteger();
         this._SafeStr_7958 = param1.readBoolean();
         this._SafeStr_7996 = param1.readBoolean();
         this._SafeStr_5551 = param1.readString();
         this._SafeStr_7619 = param1.readInteger();
         this._SafeStr_7860 = param1.readString();
         this._realName = param1.readString();
         this._SafeStr_10252 = param1.readString();
         this._SafeStr_7767 = param1.readBoolean();
         this._SafeStr_8326 = param1.readBoolean();
         this._SafeStr_8157 = param1.readBoolean();
         this._relationshipStatus = param1.readShort();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get gender() : int
      {
         return _SafeStr_4645;
      }
      
      public function get online() : Boolean
      {
         return _SafeStr_7958;
      }
      
      public function get followingAllowed() : Boolean
      {
         return _SafeStr_7996;
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_7619;
      }
      
      public function get motto() : String
      {
         return _SafeStr_7860;
      }
      
      public function get lastAccess() : String
      {
         return _SafeStr_7699;
      }
      
      public function get realName() : String
      {
         return _realName;
      }
      
      public function get facebookId() : String
      {
         return _SafeStr_10252;
      }
      
      public function get persistedMessageUser() : Boolean
      {
         return _SafeStr_7767;
      }
      
      public function get vipMember() : Boolean
      {
         return _SafeStr_8326;
      }
      
      public function get pocketHabboUser() : Boolean
      {
         return _SafeStr_8157;
      }
      
      public function get relationshipStatus() : int
      {
         return _relationshipStatus;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1774 = "_-Jd"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_7619 = "_-71S"
 * @identifier _SafeStr_7699 = "_-K24"
 * @identifier _SafeStr_7767 = "_-21p"
 * @identifier _SafeStr_7860 = "_-i6"
 * @identifier _SafeStr_7958 = "_-G1d"
 * @identifier _SafeStr_7996 = "_-j0"
 * @identifier _SafeStr_8157 = "_-F13"
 * @identifier _SafeStr_8326 = "_-22q"
 * @identifier _SafeStr_10252 = "_-a2y"
 */
