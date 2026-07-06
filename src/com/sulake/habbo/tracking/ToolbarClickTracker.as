package com.sulake.habbo.tracking
{
   public class ToolbarClickTracker
   {
      
      private var _tracking:HabboTracking;
      
      private var _SafeStr_8704:int = 0;
      
      public function ToolbarClickTracker(param1:HabboTracking)
      {
         super();
         _tracking = param1;
      }
      
      public function track(param1:String) : void
      {
         if(!_tracking.getBoolean("toolbar.tracking.enabled"))
         {
            return;
         }
         _SafeStr_8704 = _SafeStr_8704 + 1;
         if(_SafeStr_8704 <= _tracking.getInteger("toolbar.tracking.max.events",100))
         {
            _tracking.trackGoogle("toolbar",param1);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_8704 = "_-Q1p"
 */
