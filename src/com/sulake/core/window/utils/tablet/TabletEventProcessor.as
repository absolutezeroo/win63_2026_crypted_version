package com.sulake.core.window.utils.tablet
{
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window.utils.EventProcessorState;
   import com.sulake.core.window.utils.IEventQueue;
   import com.sulake.core.window.utils.MouseEventProcessor;
   
   public class TabletEventProcessor extends MouseEventProcessor
   {
      
      private var _SafeStr_11731:String = "";
      
      public function TabletEventProcessor()
      {
         super();
      }
      
      override public function process(param1:EventProcessorState, param2:IEventQueue) : void
      {
         if(param2.length == 0)
         {
            return;
         }
         _SafeStr_4704 = param1.desktop;
         _SafeStr_4694 = param1._SafeStr_7756 as WindowController;
         _SafeStr_4767 = param1.lastClickTarget as WindowController;
         _SafeStr_4881 = param1.renderer;
         _eventTrackers = param1.eventTrackers;
         param2.begin();
         param2.end();
         param1.desktop = _SafeStr_4704;
         param1._SafeStr_7756 = _SafeStr_4694;
         param1.lastClickTarget = _SafeStr_4767;
         param1.renderer = _SafeStr_4881;
         param1.eventTrackers = _eventTrackers;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4694 = "_-Ab"
 * @identifier _SafeStr_4704 = "_-Z1j"
 * @identifier _SafeStr_4767 = "_-L18"
 * @identifier _SafeStr_4881 = "_-C1K"
 * @identifier _SafeStr_7756 = "_-216"
 * @identifier _SafeStr_11731 = "_-UB"
 */
