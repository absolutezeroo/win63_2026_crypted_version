package com.sulake.habbo.window.utils
{
   import _SafePkg_2010._SafeCls_3203;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   
   public class ElementPointerHandler
   {
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_8589:_SafeCls_3203;
      
      public function ElementPointerHandler(param1:HabboWindowManagerComponent)
      {
         super();
         _windowManager = param1;
         if(_windowManager.communication != null)
         {
            _SafeStr_8589 = new _SafeCls_3203(onElementPointerMessage);
            _windowManager.communication.addHabboConnectionMessageEvent(_SafeStr_8589);
         }
      }
      
      private function onElementPointerMessage(param1:_SafeCls_3203) : void
      {
         var _loc2_:String = param1.getParser().key;
         if(_loc2_ == null || _loc2_ == "")
         {
            _windowManager.hideHint();
         }
         else
         {
            _windowManager.showHint(_loc2_);
         }
      }
      
      public function dispose() : void
      {
         if(_windowManager.communication != null)
         {
            _windowManager.communication.removeHabboConnectionMessageEvent(_SafeStr_8589);
         }
         _windowManager = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3203 = "_-g1F"
 * @identifier _SafePkg_2010 = "_-21O"
 * @identifier _SafeStr_8589 = "_-C2J"
 */
