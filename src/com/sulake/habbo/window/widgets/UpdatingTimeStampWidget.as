package com.sulake.habbo.window.widgets
{
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.habbo.utils.FriendlyTime;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   
   public class UpdatingTimeStampWidget implements _SafeCls_3145
   {
      
      public static const TYPE:String = "updating_timestamp";
      
      private static const UPDATE_TIMER:Timer = new Timer(60000);
      
      UPDATE_TIMER.start();
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:ILabelWindow;
      
      private var _SafeStr_7149:Number;
      
      public function UpdatingTimeStampWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _windowManager.create("",12,100,16,new Rectangle()) as ILabelWindow;
         _SafeStr_4667.textColor = 5592405;
         _SafeStr_4738.rootWindow = _SafeStr_4667;
         UPDATE_TIMER.addEventListener("timer",onTimerTick);
         reset();
      }
      
      public function reset() : void
      {
         _SafeStr_7149 = new Date().getTime();
         onTimerTick();
      }
      
      public function get properties() : Array
      {
         return [];
      }
      
      public function set properties(param1:Array) : void
      {
      }
      
      public function set align(param1:String) : void
      {
         _SafeStr_4667.defaultTextFormat.align = param1;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            UPDATE_TIMER.removeEventListener("timer",onTimerTick);
            if(_SafeStr_4667 != null)
            {
               _SafeStr_4667.dispose();
               _SafeStr_4667 = null;
            }
            if(_SafeStr_4738 != null)
            {
               _SafeStr_4738.rootWindow = null;
               _SafeStr_4738 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function get timeStamp() : Number
      {
         return _SafeStr_7149;
      }
      
      public function set timeStamp(param1:Number) : void
      {
         _SafeStr_7149 = param1;
         onTimerTick();
      }
      
      private function onTimerTick(param1:TimerEvent = null) : void
      {
         if(_disposed || !_SafeStr_4667 || !_windowManager || !_windowManager.localization)
         {
            return;
         }
         _SafeStr_4667.caption = FriendlyTime.getFriendlyTime(_windowManager.localization,(new Date().getTime() - Math.abs(_SafeStr_7149)) / 1000,".ago",1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3145 = "_-q1G"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_7149 = "_-s1b"
 */
