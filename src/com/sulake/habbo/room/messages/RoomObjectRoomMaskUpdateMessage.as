package com.sulake.habbo.room.messages
{
   import com.sulake.room.messages.RoomObjectUpdateMessage;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   public class RoomObjectRoomMaskUpdateMessage extends RoomObjectUpdateMessage
   {
      
      public static const ADD_MASK:String = "RORMUM_ADD_MASK";
      
      public static const REMOVE_MASK:String = "RORMUM_REMOVE_MASK";
      
      public static const MASK_TYPE_DOOR:String = "door";
      
      public static const MASK_CATEGORY_WINDOW:String = "window";
      
      public static const MASK_CATEGORY_HOLE:String = "hole";
      
      private var _SafeStr_4778:String = "";
      
      private var _SafeStr_8941:String = "";
      
      private var _SafeStr_9968:String = "";
      
      private var _SafeStr_9803:Vector3d = null;
      
      private var _SafeStr_9072:String = "window";
      
      public function RoomObjectRoomMaskUpdateMessage(param1:String, param2:String, param3:String = null, param4:IVector3d = null, param5:String = "window")
      {
         super(null,null);
         _SafeStr_4778 = param1;
         _SafeStr_8941 = param2;
         _SafeStr_9968 = param3;
         if(param4 != null)
         {
            _SafeStr_9803 = new Vector3d(param4.x,param4.y,param4.z);
         }
         _SafeStr_9072 = param5;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get maskId() : String
      {
         return _SafeStr_8941;
      }
      
      public function get maskType() : String
      {
         return _SafeStr_9968;
      }
      
      public function get maskLocation() : IVector3d
      {
         return _SafeStr_9803;
      }
      
      public function get maskCategory() : String
      {
         return _SafeStr_9072;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_8941 = "_-g1B"
 * @identifier _SafeStr_9072 = "_-h1t"
 * @identifier _SafeStr_9803 = "_-Jj"
 * @identifier _SafeStr_9968 = "_-d1g"
 */
