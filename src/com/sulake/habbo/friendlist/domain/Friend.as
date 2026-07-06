package com.sulake.habbo.friendlist.domain
{
   import _SafePkg_1764._SafeCls_1774;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.friendlist._SafeCls_1760;
   import flash.display.BitmapData;
   
   public class Friend implements _SafeCls_1760, _SafeCls_47
   {
      
      public static const GENDER_FEMALE:int = "F".charCodeAt(0);
      
      public static const GENDER_MALE:int = "M".charCodeAt(0);
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      private var _SafeStr_4645:int;
      
      private var _SafeStr_7958:Boolean;
      
      private var _SafeStr_7996:Boolean;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_7860:String;
      
      private var _SafeStr_7699:String;
      
      private var _SafeStr_7619:int;
      
      private var _selected:Boolean;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_4973:BitmapData;
      
      private var _realName:String;
      
      private var _SafeStr_7767:Boolean;
      
      private var _SafeStr_8157:Boolean;
      
      private var _SafeStr_8326:Boolean;
      
      private var _relationshipStatus:int;
      
      public function Friend(param1:_SafeCls_1774)
      {
         super();
         if(param1 == null)
         {
            return;
         }
         _SafeStr_4872 = param1.id;
         _name = param1.name;
         _SafeStr_4645 = param1.gender;
         _SafeStr_7958 = param1.online;
         _SafeStr_7996 = param1.followingAllowed && param1.online;
         _SafeStr_5551 = param1.figure;
         _SafeStr_7860 = param1.motto;
         _SafeStr_7699 = param1.lastAccess;
         _SafeStr_7619 = 0;
         _realName = param1.realName;
         _SafeStr_7767 = param1.persistedMessageUser;
         _SafeStr_8326 = param1.vipMember;
         _SafeStr_8157 = param1.pocketHabboUser;
         _relationshipStatus = param1.relationshipStatus;
         _SafeCls_51.log("Creating friend: " + id + ", " + name + ", " + gender + ", " + online + ", " + followingAllowed + ", " + figure + ", " + categoryId);
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_4973 != null)
         {
            _SafeStr_4973.dispose();
            _SafeStr_4973 = null;
         }
         _disposed = true;
         _SafeStr_4550 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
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
      
      public function get motto() : String
      {
         return _SafeStr_7860;
      }
      
      public function get lastAccess() : String
      {
         return _SafeStr_7699;
      }
      
      public function get categoryId() : int
      {
         return _SafeStr_7619;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function get view() : _SafeCls_1828
      {
         return _SafeStr_4550;
      }
      
      public function get face() : BitmapData
      {
         return _SafeStr_4973;
      }
      
      public function get realName() : String
      {
         return _realName;
      }
      
      public function get persistedMessageUser() : Boolean
      {
         return _SafeStr_7767;
      }
      
      public function get pocketHabboUser() : Boolean
      {
         return _SafeStr_8157;
      }
      
      public function get relationshipStatus() : int
      {
         return _relationshipStatus;
      }
      
      public function get vipMember() : Boolean
      {
         return _SafeStr_8326;
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function set gender(param1:int) : void
      {
         _SafeStr_4645 = param1;
      }
      
      public function set online(param1:Boolean) : void
      {
         _SafeStr_7958 = param1;
      }
      
      public function set followingAllowed(param1:Boolean) : void
      {
         _SafeStr_7996 = param1;
      }
      
      public function set figure(param1:String) : void
      {
         _SafeStr_5551 = param1;
      }
      
      public function set motto(param1:String) : void
      {
         _SafeStr_7860 = param1;
      }
      
      public function set lastAccess(param1:String) : void
      {
         _SafeStr_7699 = param1;
      }
      
      public function set categoryId(param1:int) : void
      {
         _SafeStr_7619 = param1;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _selected = param1;
      }
      
      public function set view(param1:_SafeCls_1828) : void
      {
         _SafeStr_4550 = param1;
      }
      
      public function set face(param1:BitmapData) : void
      {
         _SafeStr_4973 = param1;
      }
      
      public function set realName(param1:String) : void
      {
         _realName = param1;
      }
      
      public function set persistedMessageUser(param1:Boolean) : void
      {
         _SafeStr_7767 = param1;
      }
      
      public function set pocketHabboUser(param1:Boolean) : void
      {
         _SafeStr_8157 = param1;
      }
      
      public function set vipMember(param1:Boolean) : void
      {
         _SafeStr_8326 = param1;
      }
      
      public function isGroupFriend() : Boolean
      {
         return _SafeStr_4872 < 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1760 = "_-f1M"
 * @identifier _SafeCls_1774 = "_-Jd"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4973 = "_-01Y"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_7619 = "_-71S"
 * @identifier _SafeStr_7699 = "_-K24"
 * @identifier _SafeStr_7767 = "_-21p"
 * @identifier _SafeStr_7860 = "_-i6"
 * @identifier _SafeStr_7958 = "_-G1d"
 * @identifier _SafeStr_7996 = "_-j0"
 * @identifier _SafeStr_8157 = "_-F13"
 * @identifier _SafeStr_8326 = "_-22q"
 */
