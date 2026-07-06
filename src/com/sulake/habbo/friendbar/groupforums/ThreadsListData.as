package com.sulake.habbo.friendbar.groupforums
{
   import _SafePkg_2470._SafeCls_3284;
   import flash.utils.Dictionary;
   
   public class ThreadsListData
   {
      
      public static const PAGE_SIZE:int = 20;
      
      private var _SafeStr_6191:int;
      
      private var _SafeStr_4957:int;
      
      private var _SafeStr_8581:Array;
      
      private var _SafeStr_8381:Dictionary;
      
      public function ThreadsListData(param1:int, param2:int, param3:Array)
      {
         var _loc4_:int = 0;
         var _loc5_:_SafeCls_3284 = null;
         super();
         _SafeStr_6191 = param1;
         _SafeStr_4957 = param2;
         _SafeStr_8581 = param3;
         _SafeStr_8381 = new Dictionary();
         _loc4_ = 0;
         while(_loc4_ < param3.length)
         {
            _loc5_ = param3[_loc4_];
            _SafeStr_8381[_loc5_.threadId] = _loc5_;
            _loc4_++;
         }
      }
      
      public function get totalThreads() : int
      {
         return _SafeStr_6191;
      }
      
      public function get startIndex() : int
      {
         return _SafeStr_4957;
      }
      
      public function get threads() : Array
      {
         return _SafeStr_8581;
      }
      
      public function get threadsById() : Dictionary
      {
         return _SafeStr_8381;
      }
      
      public function get size() : int
      {
         return _SafeStr_8581.length;
      }
      
      public function updateThread(param1:_SafeCls_3284) : Boolean
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_3284 = null;
         threadsById[param1.threadId] = param1;
         _loc3_ = 0;
         while(_loc3_ < threads.length)
         {
            _loc2_ = threads[_loc3_];
            if(_loc2_.threadId == param1.threadId)
            {
               threads[_loc3_] = param1;
               return true;
            }
            _loc3_++;
         }
         return false;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3284 = "_-j13"
 * @identifier _SafePkg_2470 = "_-91G"
 * @identifier _SafeStr_4957 = "_-L12"
 * @identifier _SafeStr_6191 = "_-o1F"
 * @identifier _SafeStr_8381 = "_-WD"
 * @identifier _SafeStr_8581 = "_-P1Z"
 */
