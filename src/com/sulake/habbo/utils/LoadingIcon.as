package com.sulake.habbo.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window.components.IIconWindow;
   import flash.events.Event;
   import flash.utils.Timer;
   
   public class LoadingIcon implements _SafeCls_47
   {
      
      private static const FRAMES:Array = [23,24,25,26];
      
      private var _SafeStr_4902:Timer = new Timer(160);
      
      private var _icon:IIconWindow;
      
      private var _SafeStr_6373:int;
      
      public function LoadingIcon()
      {
         super();
         _SafeStr_4902.addEventListener("timer",onTimer);
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4902)
         {
            _SafeStr_4902.removeEventListener("timer",onTimer);
            _SafeStr_4902.stop();
            _SafeStr_4902 = null;
         }
         _icon = null;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4902 == null;
      }
      
      public function setVisible(param1:IIconWindow, param2:Boolean) : void
      {
         _icon = param1;
         if(_icon == null)
         {
            return;
         }
         _icon.visible = param2;
         if(param2)
         {
            _icon.style = FRAMES[_SafeStr_6373];
            _SafeStr_4902.start();
         }
         else
         {
            _SafeStr_4902.stop();
         }
      }
      
      private function onTimer(param1:Event) : void
      {
         if(_icon == null)
         {
            return;
         }
         _SafeStr_6373 = _SafeStr_6373 + 1;
         if(_SafeStr_6373 >= FRAMES.length)
         {
            _SafeStr_6373 = 0;
         }
         _icon.style = FRAMES[_SafeStr_6373];
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4902 = "_-w7"
 * @identifier _SafeStr_6373 = "_-F1H"
 */
