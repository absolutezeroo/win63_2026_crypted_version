package com.sulake.habbo.session
{
   import _SafePkg_1731._SafeCls_2460;
   import _SafePkg_1731._SafeCls_2982;
   import _SafePkg_1789._SafeCls_3511;
   import _SafePkg_1789._SafeCls_2552;
   import _SafePkg_1789._SafeCls_2856;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import flash.utils.Dictionary;
   
   public class BlockedUsersManager implements _SafeCls_47
   {
      
      private var _sessionDataManager:SessionDataManager;
      
      private var _SafeStr_7971:IMessageEvent;
      
      private var _SafeStr_8213:IMessageEvent;
      
      private var _SafeStr_5642:Dictionary;
      
      public function BlockedUsersManager(param1:SessionDataManager)
      {
         super();
         _sessionDataManager = param1;
         _SafeStr_5642 = new Dictionary();
         if(_sessionDataManager.communication)
         {
            _SafeStr_7971 = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_2460(onBlockUpdate));
            _SafeStr_8213 = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_2982(onBlockList));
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
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_SafeStr_7971);
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_SafeStr_8213);
         }
         _SafeStr_7971 = null;
         _SafeStr_8213 = null;
         _sessionDataManager = null;
         _SafeStr_5642 = null;
      }
      
      public function initBlockList() : void
      {
         _sessionDataManager.send(new _SafeCls_3511());
      }
      
      private function onBlockList(param1:_SafeCls_2982) : void
      {
         _SafeStr_5642 = new Dictionary();
         var _loc2_:Array = param1.blockedUserIds;
         for each(var _loc3_ in _loc2_)
         {
            _SafeStr_5642[_loc3_] = true;
         }
      }
      
      private function onBlockUpdate(param1:_SafeCls_2460) : void
      {
         var _loc2_:int = param1.userId;
         switch(param1.result)
         {
            case 0:
               removeUserFromBlockList(_loc2_);
               _sessionDataManager.notifications.addItem("${notification.unblocked_player}","info");
               break;
            case 1:
               addUserToBlockList(_loc2_);
               _sessionDataManager.notifications.addItem("${notification.blocked_player}","info");
         }
      }
      
      private function addUserToBlockList(param1:int) : void
      {
         _SafeStr_5642[param1] = true;
      }
      
      private function removeUserFromBlockList(param1:int) : void
      {
         delete _SafeStr_5642[param1];
      }
      
      public function blockUser(param1:int) : void
      {
         _sessionDataManager.send(new _SafeCls_2856(param1));
      }
      
      public function unblockUser(param1:int) : void
      {
         _sessionDataManager.send(new _SafeCls_2552(param1));
      }
      
      public function isBlocked(param1:int) : Boolean
      {
         return _SafeStr_5642 && _SafeStr_5642[param1];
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
 * @identifier _SafeCls_2460 = "_-J1y"
 * @identifier _SafeCls_2552 = "_-X1D"
 * @identifier _SafeCls_2856 = "_-kZ"
 * @identifier _SafeCls_2982 = "_-xc"
 * @identifier _SafeCls_3511 = "_-21M"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_5642 = "_-EW"
 * @identifier _SafeStr_7971 = "_-IW"
 * @identifier _SafeStr_8213 = "_-T"
 */
