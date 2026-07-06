package com.sulake.habbo.session
{
   import _SafePkg_1731._SafeCls_2607;
   import _SafePkg_1731._SafeCls_2829;
   import _SafePkg_1789._SafeCls_1788;
   import _SafePkg_1789._SafeCls_3861;
   import _SafePkg_1789._SafeCls_2542;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   
   public class IgnoredUsersManager implements _SafeCls_47
   {
      
      private var _sessionDataManager:SessionDataManager;
      
      private var _SafeStr_8346:IMessageEvent;
      
      private var _SafeStr_8281:IMessageEvent;
      
      private var _SafeStr_5828:Array = [];
      
      public function IgnoredUsersManager(param1:SessionDataManager)
      {
         super();
         _sessionDataManager = param1;
         if(_sessionDataManager.communication)
         {
            _SafeStr_8346 = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_2607(onIgnoreResult));
            _SafeStr_8281 = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_2829(onIgnoreList));
         }
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_sessionDataManager.communication)
         {
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_SafeStr_8346);
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_SafeStr_8281);
         }
         _SafeStr_8346 = null;
         _SafeStr_8281 = null;
         _sessionDataManager = null;
      }
      
      public function initIgnoreList() : void
      {
         _sessionDataManager.send(new _SafeCls_3861());
      }
      
      private function onIgnoreList(param1:_SafeCls_2829) : void
      {
         _SafeStr_5828 = param1.ignoredUserIds;
      }
      
      private function onIgnoreResult(param1:_SafeCls_2607) : void
      {
         var _loc2_:int = param1.userId;
         switch(param1.result)
         {
            case 1:
               addUserToIgnoreList(_loc2_);
               break;
            case 2:
               addUserToIgnoreList(_loc2_);
               _SafeStr_5828.shift();
               break;
            case 3:
               removeUserFromIgnoreList(_loc2_);
         }
      }
      
      private function addUserToIgnoreList(param1:int) : void
      {
         if(_SafeStr_5828.indexOf(param1) < 0)
         {
            _SafeStr_5828.push(param1);
         }
      }
      
      private function removeUserFromIgnoreList(param1:int) : void
      {
         var _loc2_:int = _SafeStr_5828.indexOf(param1);
         if(_loc2_ >= 0)
         {
            _SafeStr_5828.splice(_loc2_,1);
         }
      }
      
      public function ignoreUser(param1:int) : void
      {
         _sessionDataManager.send(new _SafeCls_1788(param1));
      }
      
      public function unignoreUser(param1:int) : void
      {
         _sessionDataManager.send(new _SafeCls_2542(param1));
      }
      
      public function isIgnored(param1:int) : Boolean
      {
         return _SafeStr_5828.indexOf(param1) >= 0;
      }
      
      public function get disposed() : Boolean
      {
         return _sessionDataManager == null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1788 = "_-P2x"
 * @identifier _SafeCls_2542 = "_-a11"
 * @identifier _SafeCls_2607 = "_-41B"
 * @identifier _SafeCls_2829 = "_-b1c"
 * @identifier _SafeCls_3861 = "_-V2a"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_5828 = "_-511"
 * @identifier _SafeStr_8281 = "_-m1B"
 * @identifier _SafeStr_8346 = "_-l18"
 */
