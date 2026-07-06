package com.sulake.habbo.session
{
   import _SafePkg_2037._SafeCls_2036;
   import _SafePkg_2643._SafeCls_2642;
   import com.sulake.core.communication.messages.IMessageEvent;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.habbo.session.events.PerksUpdatedEvent;
   import flash.utils.Dictionary;
   
   public class PerkManager implements _SafeCls_47
   {
      
      private var _SafeStr_6382:Boolean = false;
      
      private var _sessionDataManager:SessionDataManager;
      
      private var _perkAllowancesMessageEvent:IMessageEvent;
      
      private var _SafeStr_5621:Dictionary = new Dictionary();
      
      public function PerkManager(param1:SessionDataManager)
      {
         super();
         _sessionDataManager = param1;
         if(_sessionDataManager.communication)
         {
            _perkAllowancesMessageEvent = _sessionDataManager.communication.addHabboConnectionMessageEvent(new _SafeCls_2036(onPerkAllowances));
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
         if(_SafeStr_5621)
         {
            for(var _loc1_ in _SafeStr_5621)
            {
               delete _SafeStr_5621[_loc1_];
            }
            _SafeStr_5621 = null;
         }
         if(_sessionDataManager.communication)
         {
            _sessionDataManager.communication.removeHabboConnectionMessageEvent(_perkAllowancesMessageEvent);
         }
         _perkAllowancesMessageEvent = null;
         _sessionDataManager = null;
      }
      
      public function get isReady() : Boolean
      {
         return _SafeStr_6382;
      }
      
      public function isPerkAllowed(param1:String) : Boolean
      {
         return param1 in _SafeStr_5621 && _SafeStr_5621[param1].isAllowed;
      }
      
      public function getPerkErrorMessage(param1:String) : String
      {
         var _loc2_:_SafeCls_2642 = _SafeStr_5621[param1];
         return _loc2_ != null ? _loc2_.errorMessage : "";
      }
      
      private function onPerkAllowances(param1:_SafeCls_2036) : void
      {
         for each(var _loc2_ in param1.getParser().getPerks())
         {
            _SafeStr_5621[_loc2_.code] = _loc2_;
         }
         _SafeStr_6382 = true;
         _sessionDataManager.events.dispatchEvent(new PerksUpdatedEvent());
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_2036 = "_-z1A"
 * @identifier _SafeCls_2642 = "_-Rt"
 * @identifier _SafePkg_2037 = "_-02n"
 * @identifier _SafePkg_2643 = "_-32t"
 * @identifier _SafeStr_5621 = "_-L2e"
 * @identifier _SafeStr_6382 = "_-52V"
 */
