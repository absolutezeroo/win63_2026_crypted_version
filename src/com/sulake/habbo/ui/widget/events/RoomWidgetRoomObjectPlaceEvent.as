package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRoomObjectPlaceEvent extends RoomWidgetRoomObjectUpdateEvent
   {
      
      public static const _SafeStr_11623:String = "RWROUE_OBJECT_PLACED";
      
      private var _SafeStr_8549:String = "";
      
      private var _SafeStr_4555:Number = 0;
      
      private var _SafeStr_4557:Number = 0;
      
      private var _SafeStr_4713:Number = 0;
      
      private var _SafeStr_4615:int = 0;
      
      private var _placedInRoom:Boolean = false;
      
      private var _SafeStr_9554:Boolean = false;
      
      private var _placedOnWall:Boolean = false;
      
      private var _SafeStr_9184:String = null;
      
      private var _SafeStr_9546:String = null;
      
      public function RoomWidgetRoomObjectPlaceEvent(param1:String, param2:int, param3:int, param4:int, param5:String, param6:Number, param7:Number, param8:Number, param9:int, param10:Boolean, param11:Boolean, param12:Boolean, param13:String, param14:String, param15:Boolean = false, param16:Boolean = false)
      {
         super(param1,param2,param3,param4,param15,param16);
         _SafeStr_8549 = param5;
         _SafeStr_4555 = param6;
         _SafeStr_4557 = param7;
         _SafeStr_4713 = param8;
         _SafeStr_4615 = param9;
         _placedInRoom = param10;
         _SafeStr_9554 = param11;
         _placedOnWall = param12;
         _SafeStr_9184 = param13;
         _SafeStr_9546 = param14;
      }
      
      public function get wallLocation() : String
      {
         return _SafeStr_8549;
      }
      
      public function get x() : Number
      {
         return _SafeStr_4555;
      }
      
      public function get y() : Number
      {
         return _SafeStr_4557;
      }
      
      public function get z() : Number
      {
         return _SafeStr_4713;
      }
      
      public function get direction() : int
      {
         return _SafeStr_4615;
      }
      
      public function get placedInRoom() : Boolean
      {
         return _placedInRoom;
      }
      
      public function get placedOnFloor() : Boolean
      {
         return _SafeStr_9554;
      }
      
      public function get placedOnWall() : Boolean
      {
         return _placedOnWall;
      }
      
      public function get instanceData() : String
      {
         return _SafeStr_9184;
      }
      
      public function get placementSource() : String
      {
         return _SafeStr_9546;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4713 = "_-x1l"
 * @identifier _SafeStr_8549 = "_-B2F"
 * @identifier _SafeStr_9184 = "_-m11"
 * @identifier _SafeStr_9546 = "_-t1z"
 * @identifier _SafeStr_9554 = "_-R1t"
 * @identifier _SafeStr_11623 = "_-F1f"
 */
