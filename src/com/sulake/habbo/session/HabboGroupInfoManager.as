package com.sulake.habbo.session
{
   import _SafePkg_1731._SafeCls_2824;
   import _SafePkg_1929._SafeCls_2030;
   import _SafePkg_1789._SafeCls_2839;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_481;
   
   public class HabboGroupInfoManager implements _SafeCls_47
   {
      
      private var _sessionDataManager:SessionDataManager;
      
      private var _badges:_SafeCls_481;
      
      private var _SafeStr_9984:IMessageEvent;
      
      private var _SafeStr_6396:IMessageEvent;
      
      public function HabboGroupInfoManager(param1:SessionDataManager)
      {
         super();
         _sessionDataManager = param1;
         _badges = new _SafeCls_481();
         if(_sessionDataManager.communication)
         {
            _SafeStr_9984 = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_2030(onRoomReady));
            _SafeStr_6396 = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_2824(onHabboGroupBadges));
         }
      }
      
      public function get disposed() : Boolean
      {
         return _sessionDataManager == null;
      }
      
      public function dispose() : void
      {
         if(disposed)
         {
            return;
         }
         if(_sessionDataManager.communication)
         {
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_SafeStr_9984);
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_SafeStr_6396);
         }
         _badges = null;
         _sessionDataManager = null;
      }
      
      private function onRoomReady(param1:IMessageEvent) : void
      {
         _sessionDataManager.send(new _SafeCls_2839());
      }
      
      private function onHabboGroupBadges(param1:_SafeCls_2824) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:_SafeCls_481 = param1.badges;
         _loc4_ = 0;
         while(_loc4_ < _loc2_.length)
         {
            _loc3_ = _loc2_.getKey(_loc4_);
            _badges.remove(_loc3_);
            _badges.add(_loc3_,_loc2_.getWithIndex(_loc4_));
            _loc4_++;
         }
      }
      
      public function getBadgeId(param1:int) : String
      {
         return _badges.getValue(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2030 = "_-rZ"
 * @identifier _SafeCls_2824 = "_-Y1"
 * @identifier _SafeCls_2839 = "_-32D"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafePkg_1929 = "_-623"
 * @identifier _SafeStr_6396 = "_-B2u"
 * @identifier _SafeStr_9984 = "_-P1f"
 */
