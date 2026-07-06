package com.sulake.habbo.tracking
{
   import _SafePkg_2176._SafeCls_3915;
   
   public class LagWarningLogger
   {
      
      private var _SafeStr_8659:int;
      
      private var _SafeStr_6926:int;
      
      private var _habboTracking:HabboTracking;
      
      public function LagWarningLogger(param1:HabboTracking)
      {
         super();
         _habboTracking = param1;
      }
      
      public function chatLagDetected(param1:int) : void
      {
         if(!enabled || warningInterval <= 0)
         {
            return;
         }
         _SafeStr_6926 = _SafeStr_6926 + 1;
         reportWarningsAsNeeded(param1);
      }
      
      public function update(param1:int) : void
      {
         reportWarningsAsNeeded(param1);
      }
      
      private function reportWarningsAsNeeded(param1:int) : void
      {
         var _loc2_:_SafeCls_3915 = null;
         if(_SafeStr_6926 == 0)
         {
            return;
         }
         if(_SafeStr_8659 == 0 || param1 - _SafeStr_8659 > warningInterval)
         {
            _loc2_ = new _SafeCls_3915(_SafeStr_6926);
            _habboTracking.send(_loc2_);
            _SafeStr_8659 = param1;
            _SafeStr_6926 = 0;
         }
      }
      
      private function get enabled() : Boolean
      {
         return _habboTracking.getBoolean("lagWarningLog.enabled");
      }
      
      private function get warningInterval() : int
      {
         return _habboTracking.getInteger("lagWarningLog.interval.seconds",10) * 1000;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3915 = "_-U2e"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_6926 = "_-F1a"
 * @identifier _SafeStr_8659 = "_-J2"
 */
