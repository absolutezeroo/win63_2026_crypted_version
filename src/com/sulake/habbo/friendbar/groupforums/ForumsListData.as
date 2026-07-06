package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_2745;
   import _SafePkg_2470._SafeCls_3303;
   
   public class ForumsListData
   {
      
      private var _listCode:int;
      
      private var _totalAmount:int;
      
      private var _SafeStr_4957:int;
      
      private var _forums:Array;
      
      public function ForumsListData(param1:_SafeCls_2745)
      {
         super();
         _listCode = param1.listCode;
         _totalAmount = param1.totalAmount;
         _SafeStr_4957 = param1.startIndex;
         _forums = param1.forums;
      }
      
      public function get listCode() : int
      {
         return _listCode;
      }
      
      public function get totalAmount() : int
      {
         return _totalAmount;
      }
      
      public function get startIndex() : int
      {
         return _SafeStr_4957;
      }
      
      public function get forums() : Array
      {
         return _forums;
      }
      
      public function get unreadForumsCount() : int
      {
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_3303 = null;
         var _loc2_:int = 0;
         _loc3_ = 0;
         while(_loc3_ < _forums.length)
         {
            _loc1_ = _forums[_loc3_];
            if(_loc1_.unreadMessages > 0)
            {
               _loc2_++;
            }
            _loc3_++;
         }
         return _loc2_;
      }
      
      public function getForumData(param1:int) : _SafeCls_3303
      {
         for each(var _loc2_ in _forums)
         {
            if(_loc2_.groupId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function updateUnreadMessages(param1:_SafeCls_3303, param2:int) : void
      {
         var _loc3_:_SafeCls_3303 = getForumData(param1.groupId);
         if(_loc3_ != null)
         {
            _loc3_.updateFrom(param1);
            _loc3_.lastReadMessageId = param2;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2745 = "_-H4"
 * @identifier _SafeCls_3303 = "_-Q2d"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4957 = "_-L12"
 */
