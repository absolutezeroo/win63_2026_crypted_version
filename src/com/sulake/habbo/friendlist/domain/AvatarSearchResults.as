package com.sulake.habbo.friendlist.domain
{
   import _SafePkg_1764._SafeCls_3334;
   import flash.utils.Dictionary;
   
   public class AvatarSearchResults
   {
      
      private var _SafeStr_5299:_SafeCls_2216;
      
      private var _SafeStr_5023:Array;
      
      private var _others:Array;
      
      private var _SafeStr_8584:Dictionary = new Dictionary();
      
      public function AvatarSearchResults(param1:_SafeCls_2216)
      {
         super();
         _SafeStr_5299 = param1;
      }
      
      public function getResult(param1:int) : _SafeCls_3334
      {
         for each(var _loc3_ in _SafeStr_5023)
         {
            if(_loc3_.avatarId == param1)
            {
               return _loc3_;
            }
         }
         for each(var _loc2_ in _others)
         {
            if(_loc2_.avatarId == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function searchReceived(param1:Array, param2:Array) : void
      {
         _SafeStr_5023 = param1;
         _others = param2;
         _SafeStr_5299.view.refreshList();
      }
      
      public function get friends() : Array
      {
         return _SafeStr_5023;
      }
      
      public function get others() : Array
      {
         return _others;
      }
      
      public function setFriendRequestSent(param1:int) : void
      {
         _SafeStr_8584[param1] = "yes";
      }
      
      public function isFriendRequestSent(param1:int) : Boolean
      {
         return _SafeStr_8584[param1] != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2216 = "_-1C"
 * @identifier _SafeCls_3334 = "_-z14"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_5023 = "_-72B"
 * @identifier _SafeStr_5299 = "_-q18"
 * @identifier _SafeStr_8584 = "_-NL"
 */
