package com.sulake.habbo.room.events
{
   import com.sulake.room.events.RoomObjectMouseEvent;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   public class RoomObjectWallMouseEvent extends RoomObjectMouseEvent
   {
      
      private var _SafeStr_4555:Number;
      
      private var _SafeStr_4557:Number;
      
      private var _SafeStr_4615:Number;
      
      private var _SafeStr_8753:Vector3d = null;
      
      private var _SafeStr_8661:Vector3d = null;
      
      private var _SafeStr_8755:Vector3d = null;
      
      public function RoomObjectWallMouseEvent(param1:String, param2:IRoomObject, param3:String, param4:IVector3d, param5:IVector3d, param6:IVector3d, param7:Number, param8:Number, param9:Number, param10:Boolean = false, param11:Boolean = false, param12:Boolean = false, param13:Boolean = false, param14:Boolean = false, param15:Boolean = false)
      {
         super(param1,param2,param3,param10,param11,param12,param13,param14,param15);
         _SafeStr_8753 = new Vector3d();
         _SafeStr_8753.assign(param4);
         _SafeStr_8661 = new Vector3d();
         _SafeStr_8661.assign(param5);
         _SafeStr_8755 = new Vector3d();
         _SafeStr_8755.assign(param6);
         _SafeStr_4555 = param7;
         _SafeStr_4557 = param8;
         _SafeStr_4615 = param9;
      }
      
      public function get wallLocation() : IVector3d
      {
         return _SafeStr_8753;
      }
      
      public function get wallWidth() : IVector3d
      {
         return _SafeStr_8661;
      }
      
      public function get wallHeight() : IVector3d
      {
         return _SafeStr_8755;
      }
      
      public function get x() : Number
      {
         return _SafeStr_4555;
      }
      
      public function get y() : Number
      {
         return _SafeStr_4557;
      }
      
      public function get direction() : Number
      {
         return _SafeStr_4615;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_8661 = "_-92f"
 * @identifier _SafeStr_8753 = "_-c1k"
 * @identifier _SafeStr_8755 = "_-P2r"
 */
