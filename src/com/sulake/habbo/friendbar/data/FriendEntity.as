package com.sulake.habbo.friendbar.data
{
   public class FriendEntity implements _SafeCls_2753
   {
      
      private static var ROLLING_LOG_EVENT_ID:int = 0;
      
      private var _SafeStr_4872:int;
      
      private var _name:String;
      
      private var _SafeStr_4645:int;
      
      private var _SafeStr_7958:Boolean;
      
      private var _allowFollow:Boolean;
      
      private var _SafeStr_5551:String;
      
      private var _SafeStr_7619:int;
      
      private var _SafeStr_7860:String;
      
      private var _SafeStr_7699:String;
      
      private var _realName:String;
      
      private var _notifications:Vector.<_SafeCls_3113>;
      
      private var _SafeStr_9687:int = -1;
      
      public function FriendEntity(param1:int, param2:String, param3:String, param4:String, param5:int, param6:Boolean, param7:Boolean, param8:String, param9:int, param10:String)
      {
         super();
         _SafeStr_4872 = param1;
         _name = param2;
         _realName = param3;
         _SafeStr_7860 = param4;
         _SafeStr_4645 = param5;
         _SafeStr_7958 = param6;
         _allowFollow = param7;
         _SafeStr_5551 = param8;
         _SafeStr_7619 = param9;
         _SafeStr_7699 = param10;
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
      
      public function get allowFollow() : Boolean
      {
         return _allowFollow;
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
      
      public function get logEventId() : int
      {
         return _SafeStr_9687;
      }
      
      public function get notifications() : Vector.<_SafeCls_3113>
      {
         if(!_notifications)
         {
            _notifications = new Vector.<_SafeCls_3113>();
         }
         return _notifications;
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
      
      public function set allowFollow(param1:Boolean) : void
      {
         _allowFollow = param1;
      }
      
      public function set figure(param1:String) : void
      {
         _SafeStr_5551 = param1;
      }
      
      public function set categoryId(param1:int) : void
      {
         _SafeStr_7619 = param1;
      }
      
      public function set motto(param1:String) : void
      {
         _SafeStr_7860 = param1;
      }
      
      public function set lastAccess(param1:String) : void
      {
         _SafeStr_7699 = param1;
      }
      
      public function set realName(param1:String) : void
      {
         _realName = param1;
      }
      
      public function set logEventId(param1:int) : void
      {
         _SafeStr_9687 = param1;
      }
      
      public function getNextLogEventId() : int
      {
         return ++ROLLING_LOG_EVENT_ID;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2753 = "_-A2N"
 * @identifier _SafeCls_3113 = "_-67"
 * @identifier _SafeStr_4645 = "_-E1j"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_7619 = "_-71S"
 * @identifier _SafeStr_7699 = "_-K24"
 * @identifier _SafeStr_7860 = "_-i6"
 * @identifier _SafeStr_7958 = "_-G1d"
 * @identifier _SafeStr_9687 = "_-y1k"
 */
