package com.sulake.habbo.friendlist.domain
{
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   
   public class FriendOnlineImageListener implements _SafeCls_67
   {
      
      private var _SafeStr_4672:Friend;
      
      private var _friendCategories:FriendCategories;
      
      private var _disposed:Boolean;
      
      public function FriendOnlineImageListener(param1:Friend, param2:FriendCategories)
      {
         super();
         _SafeStr_4672 = param1;
         _friendCategories = param2;
      }
      
      public function avatarImageReady(param1:String) : void
      {
         var _loc2_:_SafeCls_1793 = null;
         if(_friendCategories != null)
         {
            _loc2_ = _friendCategories.deps.avatarManager.createAvatarImage(_SafeStr_4672.figure,"h",null,null);
            if(_loc2_ && !_loc2_.isPlaceholder())
            {
               _friendCategories.notifyFriendOnline(_SafeStr_4672,_loc2_);
            }
            else if(_loc2_ != null)
            {
               _loc2_.dispose();
            }
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_4672 = null;
         _friendCategories = null;
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeStr_4672 = "_-G"
 */
