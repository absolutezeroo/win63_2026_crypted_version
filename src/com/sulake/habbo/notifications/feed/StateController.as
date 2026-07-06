package com.sulake.habbo.notifications.feed
{
   public class StateController
   {
      
      private var _SafeStr_7700:Boolean;
      
      private var _isGameMode:Boolean;
      
      private var _SafeStr_6499:int = 0;
      
      private var _SafeStr_6553:int = 1;
      
      public function StateController()
      {
         super();
      }
      
      private function isActive() : Boolean
      {
         return _SafeStr_7700 && !_isGameMode;
      }
      
      public function setEnabled(param1:Boolean) : int
      {
         _SafeStr_7700 = param1;
         if(!isActive())
         {
            return requestState(0);
         }
         return setVisible();
      }
      
      public function setGameMode(param1:Boolean) : int
      {
         _isGameMode = param1;
         if(!isActive())
         {
            return requestState(0);
         }
         return setVisible();
      }
      
      public function currentState() : int
      {
         return _SafeStr_6499;
      }
      
      public function requestState(param1:int) : int
      {
         if(!isActive())
         {
            _SafeStr_6553 = param1;
            return _SafeStr_6499;
         }
         _SafeStr_6499 = param1;
         _SafeStr_6553 = param1;
         return _SafeStr_6499;
      }
      
      private function setVisible() : int
      {
         var _loc1_:int = _SafeStr_6553;
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
         }
         _SafeStr_6499 = _loc1_;
         _SafeStr_6553 = _loc1_;
         return _loc1_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6499 = "_-P2q"
 * @identifier _SafeStr_6553 = "_-v1s"
 * @identifier _SafeStr_7700 = "_-p1B"
 */
