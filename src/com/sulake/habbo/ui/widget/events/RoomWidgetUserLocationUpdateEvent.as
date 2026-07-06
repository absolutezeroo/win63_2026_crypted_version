package com.sulake.habbo.ui.widget.events
{
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RoomWidgetUserLocationUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const USER_LOCATION_UPDATE:String = "RWULUE_USER_LOCATION_UPDATE";
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_7010:Rectangle;
      
      private var _SafeStr_9955:Point;
      
      public function RoomWidgetUserLocationUpdateEvent(param1:int, param2:Rectangle, param3:Point, param4:Boolean = false, param5:Boolean = false)
      {
         super("RWULUE_USER_LOCATION_UPDATE",param4,param5);
         _SafeStr_5971 = param1;
         _SafeStr_7010 = param2;
         _SafeStr_9955 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get rectangle() : Rectangle
      {
         return _SafeStr_7010;
      }
      
      public function get screenLocation() : Point
      {
         return _SafeStr_9955;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_7010 = "_-Y2K"
 * @identifier _SafeStr_9955 = "_-z19"
 */
