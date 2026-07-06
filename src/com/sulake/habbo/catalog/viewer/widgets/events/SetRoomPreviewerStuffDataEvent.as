package com.sulake.habbo.catalog.viewer.widgets.events
{
   import com.sulake.habbo.room.IStuffData;
   import flash.events.Event;
   
   public class SetRoomPreviewerStuffDataEvent extends Event
   {
      
      private var _SafeStr_6565:IStuffData;
      
      public function SetRoomPreviewerStuffDataEvent(param1:IStuffData, param2:Boolean = false, param3:Boolean = false)
      {
         super("CWE_SET_PREVIEWER_STUFFDATA",param2,param3);
         _SafeStr_6565 = param1;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_6565;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6565 = "_-C1q"
 */
