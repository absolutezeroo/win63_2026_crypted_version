package _SafePkg_1731
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import flash.utils.Dictionary;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2096
   {
      
      private var _groupId:int;
      
      private var _groupName:String;
      
      private var _SafeStr_8901:int;
      
      private var _badgeCode:String;
      
      private var _totalEntries:int;
      
      private var _entries:Array;
      
      private var _SafeStr_9039:Boolean;
      
      private var _SafeStr_8389:int;
      
      private var _SafeStr_4726:int;
      
      private var _SafeStr_5470:int;
      
      private var _SafeStr_5423:String;
      
      private var _SafeStr_6969:Dictionary;
      
      public function _SafeCls_2096(param1:IMessageDataWrapper)
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_1983 = null;
         _SafeStr_6969 = new Dictionary();
         super();
         _groupId = param1.readInteger();
         _groupName = param1.readString();
         _SafeStr_8901 = param1.readInteger();
         _badgeCode = param1.readString();
         _totalEntries = param1.readInteger();
         _entries = [];
         var _loc2_:int = param1.readInteger();
         _loc4_ = 0;
         while(_loc4_ < _loc2_)
         {
            _loc3_ = new _SafeCls_1983(param1);
            _entries.push(_loc3_);
            _SafeStr_6969[_loc3_.userId] = _loc3_;
            _loc4_++;
         }
         _SafeStr_9039 = param1.readBoolean();
         _SafeStr_8389 = param1.readInteger();
         _SafeStr_4726 = param1.readInteger();
         _SafeStr_5470 = param1.readInteger();
         _SafeStr_5423 = param1.readString();
      }
      
      private static function removeFromArray(param1:int, param2:Array) : void
      {
         var _loc4_:int = 0;
         var _loc3_:_SafeCls_1983 = null;
         while(_loc4_ < param2.length)
         {
            _loc3_ = param2[_loc4_];
            if(_loc3_.userId == param1)
            {
               param2.splice(_loc4_,1);
            }
            else
            {
               _loc4_++;
            }
         }
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get groupName() : String
      {
         return _groupName;
      }
      
      public function get baseRoomId() : int
      {
         return _SafeStr_8901;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
      
      public function get totalEntries() : int
      {
         return _totalEntries;
      }
      
      public function get pageSize() : int
      {
         return _SafeStr_8389;
      }
      
      public function get pageIndex() : int
      {
         return _SafeStr_4726;
      }
      
      public function get searchType() : int
      {
         return _SafeStr_5470;
      }
      
      public function get entries() : Array
      {
         return _entries;
      }
      
      public function get allowedToManage() : Boolean
      {
         return _SafeStr_9039;
      }
      
      public function get userNameFilter() : String
      {
         return _SafeStr_5423;
      }
      
      public function get totalPages() : int
      {
         return Math.max(1,Math.ceil(_totalEntries / _SafeStr_8389));
      }
      
      public function update(param1:_SafeCls_1983) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_1983 = null;
         _SafeStr_6969[param1.userId] = param1;
         while(_loc3_ < _entries.length)
         {
            _loc2_ = _entries[_loc3_];
            if(_loc2_.userId == param1.userId)
            {
               _entries[_loc3_] = param1;
               return;
            }
            _loc3_++;
         }
         _entries.push(param1);
      }
      
      public function remove(param1:int) : void
      {
         removeFromArray(param1,_entries);
         delete _SafeStr_6969[param1];
      }
      
      public function getUser(param1:int) : _SafeCls_1983
      {
         return _SafeStr_6969[param1];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1983 = "_-q1F"
 * @identifier _SafeCls_2096 = "_-D20"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafeStr_4726 = "_-Qy"
 * @identifier _SafeStr_5423 = "_-E0"
 * @identifier _SafeStr_5470 = "_-I19"
 * @identifier _SafeStr_6969 = "_-PU"
 * @identifier _SafeStr_8389 = "_-79"
 * @identifier _SafeStr_8901 = "_-t11"
 * @identifier _SafeStr_9039 = "_-62T"
 */
