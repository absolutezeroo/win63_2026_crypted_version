package _SafePkg_2010
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3576
   {
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_6012:int;
      
      private var _SafeStr_6600:int;
      
      private var _SafeStr_9671:int;
      
      private var _SafeStr_9360:int;
      
      private var _SafeStr_9752:int;
      
      private var _SafeStr_5053:int;
      
      private var _badgeCode:String = "";
      
      private var _SafeStr_8951:String = "";
      
      private var _SafeStr_10124:int;
      
      private var _SafeStr_4689:String;
      
      private var _SafeStr_10143:Boolean;
      
      private var _SafeStr_4788:int;
      
      private var _SafeStr_7592:int;
      
      public function _SafeCls_3576(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4778 = param1.readInteger();
         _SafeStr_6012 = param1.readInteger();
         _SafeStr_5053 = param1.readInteger();
         _badgeCode = param1.readString();
         _SafeStr_6600 = param1.readInteger();
         _SafeStr_9671 = param1.readInteger();
         _SafeStr_9360 = param1.readInteger();
         _SafeStr_9752 = param1.readInteger();
         _SafeStr_10124 = param1.readInteger();
         _SafeStr_8951 = param1.readString();
         _SafeStr_4689 = param1.readString();
         _SafeStr_10143 = param1.readBoolean();
         _SafeStr_4788 = param1.readInteger();
         _SafeStr_7592 = param1.readInteger();
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get level() : int
      {
         return _SafeStr_6012;
      }
      
      public function get points() : int
      {
         return _SafeStr_6600;
      }
      
      public function get levelRewardPoints() : int
      {
         return _SafeStr_9671;
      }
      
      public function get levelRewardPointType() : int
      {
         return _SafeStr_9360;
      }
      
      public function get bonusPoints() : int
      {
         return _SafeStr_9752;
      }
      
      public function get badgeId() : int
      {
         return _SafeStr_5053;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
      
      public function get removedBadgeCode() : String
      {
         return _SafeStr_8951;
      }
      
      public function get achievementID() : int
      {
         return _SafeStr_10124;
      }
      
      public function get category() : String
      {
         return _SafeStr_4689;
      }
      
      public function get showDialogToUser() : Boolean
      {
         return _SafeStr_10143;
      }
      
      public function get ownerCount() : int
      {
         return _SafeStr_4788;
      }
      
      public function get badgeRarityId() : int
      {
         return _SafeStr_7592;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3576 = "_-z1m"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4788 = "_-G2t"
 * @identifier _SafeStr_5053 = "_-oP"
 * @identifier _SafeStr_6012 = "_-A2c"
 * @identifier _SafeStr_6600 = "_-02k"
 * @identifier _SafeStr_7592 = "_-tc"
 * @identifier _SafeStr_8951 = "_-Q1h"
 * @identifier _SafeStr_9360 = "_-zI"
 * @identifier _SafeStr_9671 = "_-P1L"
 * @identifier _SafeStr_9752 = "_-jD"
 * @identifier _SafeStr_10124 = "_-R1O"
 * @identifier _SafeStr_10143 = "_-71Q"
 */
