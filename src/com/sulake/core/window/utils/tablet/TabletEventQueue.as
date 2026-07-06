package com.sulake.core.window.utils.tablet
{
   import com.sulake.core.window.utils.GenericEventQueue;
   import flash.events.IEventDispatcher;
   import flash.geom.Point;
   
   public class TabletEventQueue extends GenericEventQueue
   {
      
      protected var _SafeStr_9028:Point;
      
      public function TabletEventQueue(param1:IEventDispatcher)
      {
         super(param1);
         _SafeStr_9028 = new Point();
      }
      
      public function get touchPosition() : Point
      {
         return _SafeStr_9028;
      }
      
      override public function dispose() : void
      {
         if(!_disposed)
         {
            super.dispose();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9028 = "_-J18"
 */
