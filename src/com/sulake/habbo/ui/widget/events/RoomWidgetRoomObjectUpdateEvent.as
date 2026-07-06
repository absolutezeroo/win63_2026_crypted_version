package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetRoomObjectUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_11548:String = "RWROUE_OBJECT_SELECTED";
      
      public static const _SafeStr_11066:String = "RWROUE_OBJECT_DESELECTED";
      
      public static const USER_REMOVED:String = "RWROUE_USER_REMOVED";
      
      public static const _SafeStr_11225:String = "RWROUE_FURNI_REMOVED";
      
      public static const _SafeStr_11044:String = "RWROUE_FURNI_ADDED";
      
      public static const USER_ADDED:String = "RWROUE_USER_ADDED";
      
      public static const OBJECT_ROLL_OVER:String = "RWROUE_OBJECT_ROLL_OVER";
      
      public static const _SafeStr_10567:String = "RWROUE_OBJECT_ROLL_OUT";
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4689:int = 0;
      
      private var _SafeStr_6722:int = 0;
      
      public function RoomWidgetRoomObjectUpdateEvent(param1:String, param2:int, param3:int, param4:int, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         _SafeStr_4872 = param2;
         _SafeStr_4689 = param3;
         _SafeStr_6722 = param4;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_10567 = "_-Oc"
 * @identifier _SafeStr_11044 = "_-K2y"
 * @identifier _SafeStr_11066 = "_-42H"
 * @identifier _SafeStr_11225 = "_-I1d"
 * @identifier _SafeStr_11548 = "_-R28"
 */
