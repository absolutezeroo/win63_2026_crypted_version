package com.sulake.habbo.ui.widget.events
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RoomWidgetRoomViewUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const ROOM_VIEW_SIZE_CHANGED:String = "RWRVUE_ROOM_VIEW_SIZE_CHANGED";
      
      public static const ROOM_VIEW_SCALE_CHANGED:String = "RWRVUE_ROOM_VIEW_SCALE_CHANGED";
      
      public static const ROOM_VIEW_POSITION_CHANGED:String = "RWRVUE_ROOM_VIEW_POSITION_CHANGED";
      
      private var _SafeStr_8767:Rectangle;
      
      private var _SafeStr_8397:Point;
      
      private var _SafeStr_4751:Number = 0;
      
      public function RoomWidgetRoomViewUpdateEvent(param1:String, param2:Rectangle = null, param3:Point = null, param4:Number = 0, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_8767 = param2;
         _SafeStr_8397 = param3;
         _SafeStr_4751 = param4;
      }
      
      public function get rect() : Rectangle
      {
         if(_SafeStr_8767 != null)
         {
            return _SafeStr_8767.clone();
         }
         return null;
      }
      
      public function get positionDelta() : Point
      {
         if(_SafeStr_8397 != null)
         {
            return _SafeStr_8397.clone();
         }
         return null;
      }
      
      public function get scale() : Number
      {
         return _SafeStr_4751;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_8397 = "_-H1k"
 * @identifier _SafeStr_8767 = "_-21I"
 */
