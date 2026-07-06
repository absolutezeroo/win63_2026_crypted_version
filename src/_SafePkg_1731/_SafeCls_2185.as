package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2185
   {
      
      public static const TYPE_REGULAR:int = 0;
      
      public static const TYPE_EXCLUSIVE:int = 1;
      
      public static const _SafeStr_10368:int = 2;
      
      public static const TYPE_LARGE:int = 3;
      
      public static const _SafeStr_10346:int = 4;
      
      public static const _SafeStr_11713:int = 0;
      
      public static const _SafeStr_11726:int = 1;
      
      public static const _SafeStr_10211:int = 2;
      
      private var _groupId:int;
      
      private var _SafeStr_8596:Boolean;
      
      private var _SafeStr_4778:int;
      
      private var _groupName:String;
      
      private var _description:String;
      
      private var _badgeCode:String;
      
      private var _SafeStr_6722:int = -1;
      
      private var _roomName:String = "";
      
      private var _status:int;
      
      private var _SafeStr_9850:int;
      
      private var _SafeStr_9138:Boolean;
      
      private var _SafeStr_9179:String;
      
      private var _SafeStr_7624:Boolean;
      
      private var _isAdmin:Boolean;
      
      private var _ownerName:String;
      
      private var _SafeStr_9051:Boolean;
      
      private var _SafeStr_10112:Boolean;
      
      private var _SafeStr_10080:Boolean;
      
      private var _SafeStr_9269:int;
      
      public function _SafeCls_2185(param1:IMessageDataWrapper)
      {
         super();
         _groupId = param1.readInteger();
         _SafeStr_8596 = param1.readBoolean();
         _SafeStr_4778 = param1.readInteger();
         _groupName = param1.readString();
         _description = param1.readString();
         _badgeCode = param1.readString();
         _SafeStr_6722 = param1.readInteger();
         _roomName = param1.readString();
         _status = param1.readInteger();
         _SafeStr_9850 = param1.readInteger();
         _SafeStr_9138 = param1.readBoolean();
         _SafeStr_9179 = param1.readString();
         _SafeStr_7624 = param1.readBoolean();
         _isAdmin = param1.readBoolean();
         _ownerName = param1.readString();
         _SafeStr_9051 = param1.readBoolean();
         _SafeStr_10080 = param1.readBoolean();
         _SafeStr_9269 = param1.readInteger();
         _SafeStr_10112 = param1.readBoolean();
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get isGuild() : Boolean
      {
         return _SafeStr_8596;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get roomName() : String
      {
         return _roomName;
      }
      
      public function get status() : int
      {
         return _status;
      }
      
      public function get totalMembers() : int
      {
         return _SafeStr_9850;
      }
      
      public function get favourite() : Boolean
      {
         return _SafeStr_9138;
      }
      
      public function get creationDate() : String
      {
         return _SafeStr_9179;
      }
      
      public function get isOwner() : Boolean
      {
         return _SafeStr_7624;
      }
      
      public function get isAdmin() : Boolean
      {
         return _isAdmin;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get openDetails() : Boolean
      {
         return _SafeStr_9051;
      }
      
      public function get membersCanDecorate() : Boolean
      {
         return _SafeStr_10080;
      }
      
      public function get pendingMemberCount() : int
      {
         return _SafeStr_9269;
      }
      
      public function get hasBoard() : Boolean
      {
         return _SafeStr_10112;
      }
      
      public function get joiningAllowed() : Boolean
      {
         return _status == 0 && (_SafeStr_4778 == 0 || _SafeStr_4778 == 4);
      }
      
      public function get requestMembershipAllowed() : Boolean
      {
         return _status == 0 && _SafeStr_4778 == 1;
      }
      
      public function get leaveAllowed() : Boolean
      {
         return _SafeStr_8596 && !_SafeStr_7624 && _status == 1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2185 = "_-R1x"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_7624 = "_-b22"
 * @identifier _SafeStr_8596 = "_-k1u"
 * @identifier _SafeStr_9051 = "_-c1Z"
 * @identifier _SafeStr_9138 = "_-V2G"
 * @identifier _SafeStr_9179 = "_-L1d"
 * @identifier _SafeStr_9269 = "_-j16"
 * @identifier _SafeStr_9850 = "_-R2c"
 * @identifier _SafeStr_10080 = "_-U2W"
 * @identifier _SafeStr_10112 = "_-cK"
 * @identifier _SafeStr_10211 = "_-R2G"
 * @identifier _SafeStr_10346 = "_-zW"
 * @identifier _SafeStr_10368 = "_-L2k"
 * @identifier _SafeStr_11713 = "_-QO"
 * @identifier _SafeStr_11726 = "_-7c"
 */
