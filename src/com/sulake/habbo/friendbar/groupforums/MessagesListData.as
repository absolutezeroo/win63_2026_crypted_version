package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_3561;
   import flash.utils.Dictionary;
   
   public class MessagesListData
   {
      
      private var _SafeStr_4866:int;
      
      private var _SafeStr_4957:int;
      
      private var _totalMessages:int;
      
      private var _messages:Array;
      
      private var _SafeStr_8482:Dictionary;
      
      public function MessagesListData(param1:int, param2:int, param3:int, param4:Array)
      {
         var _loc5_:int = 0;
         var _loc6_:_SafeCls_3561 = null;
         super();
         _SafeStr_4866 = param1;
         _SafeStr_4957 = param3;
         _totalMessages = param2;
         _messages = param4;
         _SafeStr_8482 = new Dictionary();
         _loc5_ = 0;
         while(_loc5_ < param4.length)
         {
            _loc6_ = param4[_loc5_];
            _SafeStr_8482[_loc6_.messageId] = _loc6_;
            _loc5_++;
         }
      }
      
      public function get threadId() : int
      {
         return _SafeStr_4866;
      }
      
      public function get startIndex() : int
      {
         return _SafeStr_4957;
      }
      
      public function get totalMessages() : int
      {
         return _totalMessages;
      }
      
      public function get messages() : Array
      {
         return _messages;
      }
      
      public function get messagesById() : Dictionary
      {
         return _SafeStr_8482;
      }
      
      public function get size() : int
      {
         return _messages.length;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3561 = "_-01E"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4866 = "_-rM"
 * @identifier _SafeStr_4957 = "_-L12"
 * @identifier _SafeStr_8482 = "_-Ia"
 */
