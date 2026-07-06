package com.sulake.habbo.friendlist.domain
{
   import _SafePkg_1764._SafeCls_2033;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   
   public class FriendRequest implements _SafeCls_47
   {
      
      public static const STATE_OPEN:int = 1;
      
      public static const STATE_ACCEPTED:int = 2;
      
      public static const STATE_DECLINED:int = 3;
      
      public static const STATE_FAILED:int = 4;
      
      private var _SafeStr_7451:int;
      
      private var _requesterName:String;
      
      private var _SafeStr_9582:int;
      
      private var _SafeStr_4597:int = 1;
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      public function FriendRequest(param1:_SafeCls_2033)
      {
         super();
         _SafeStr_7451 = param1.requestId;
         _requesterName = param1.requesterName;
         _SafeStr_9582 = param1.requesterUserId;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _disposed = true;
         if(view != null)
         {
            view.destroy();
            view = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get requestId() : int
      {
         return _SafeStr_7451;
      }
      
      public function get requesterName() : String
      {
         return _requesterName;
      }
      
      public function get requesterUserId() : int
      {
         return _SafeStr_9582;
      }
      
      public function get view() : _SafeCls_1828
      {
         return _SafeStr_4550;
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function set view(param1:_SafeCls_1828) : void
      {
         _SafeStr_4550 = param1;
      }
      
      public function set state(param1:int) : void
      {
         _SafeStr_4597 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2033 = "_-S2o"
 * @identifier _SafePkg_1764 = "_-x1I"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_7451 = "_-uW"
 * @identifier _SafeStr_9582 = "_-B1D"
 */
