package com.sulake.habbo.ui.widget.events
{
   import flash.display.BitmapData;
   
   public class RoomWidgetPresentDataUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const UPDATE_PACKAGEINFO:String = "RWPDUE_PACKAGEINFO";
      
      public static const _SafeStr_10424:String = "RWPDUE_CONTENTS";
      
      public static const _SafeStr_10692:String = "RWPDUE_CONTENTS_CLUB";
      
      public static const _SafeStr_11393:String = "RWPDUE_CONTENTS_FLOOR";
      
      public static const UPDATE_CONTENTS_LANDSCAPE:String = "RWPDUE_CONTENTS_LANDSCAPE";
      
      public static const UPDATE_CONTENTS_WALLPAPER:String = "RWPDUE_CONTENTS_WALLPAPER";
      
      public static const UPDATE_CONTENTS_IMAGE:String = "RWPDUE_CONTENTS_IMAGE";
      
      private var _SafeStr_4841:int = -1;
      
      private var _SafeStr_5613:int = 0;
      
      private var _SafeStr_5296:String = "";
      
      private var _text:String;
      
      private var _SafeStr_4593:Boolean;
      
      private var _SafeStr_9190:BitmapData;
      
      private var _purchaserName:String;
      
      private var _SafeStr_9478:String;
      
      private var _SafeStr_4731:int = -1;
      
      private var _SafeStr_5481:String = "";
      
      private var _placedInRoom:Boolean;
      
      private var _SafeStr_7084:Boolean;
      
      public function RoomWidgetPresentDataUpdateEvent(param1:String, param2:int, param3:String, param4:Boolean = false, param5:BitmapData = null, param6:String = null, param7:String = null, param8:Boolean = false, param9:Boolean = false, param10:* = false)
      {
         super(param1,param8,param9);
         _SafeStr_4841 = param2;
         _text = param3;
         _SafeStr_4593 = param4;
         _SafeStr_9190 = param5;
         _purchaserName = param6;
         _SafeStr_9478 = param7;
         _SafeStr_7084 = param10;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get classId() : int
      {
         return _SafeStr_5613;
      }
      
      public function set classId(param1:int) : void
      {
         _SafeStr_5613 = param1;
      }
      
      public function get itemType() : String
      {
         return _SafeStr_5296;
      }
      
      public function set itemType(param1:String) : void
      {
         _SafeStr_5296 = param1;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get controller() : Boolean
      {
         return _SafeStr_4593;
      }
      
      public function get iconBitmapData() : BitmapData
      {
         return _SafeStr_9190;
      }
      
      public function get purchaserName() : String
      {
         return _purchaserName;
      }
      
      public function get purchaserFigure() : String
      {
         return _SafeStr_9478;
      }
      
      public function get placedItemId() : int
      {
         return _SafeStr_4731;
      }
      
      public function set placedItemId(param1:int) : void
      {
         _SafeStr_4731 = param1;
      }
      
      public function get placedInRoom() : Boolean
      {
         return _placedInRoom;
      }
      
      public function set placedInRoom(param1:Boolean) : void
      {
         _placedInRoom = param1;
      }
      
      public function get placedItemType() : String
      {
         return _SafeStr_5481;
      }
      
      public function set placedItemType(param1:String) : void
      {
         _SafeStr_5481 = param1;
      }
      
      public function get trustedSender() : Boolean
      {
         return _SafeStr_7084;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4593 = "_-Z2z"
 * @identifier _SafeStr_4731 = "_-ks"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_5296 = "_-W19"
 * @identifier _SafeStr_5481 = "_-71x"
 * @identifier _SafeStr_5613 = "_-P2z"
 * @identifier _SafeStr_7084 = "_-Q1R"
 * @identifier _SafeStr_9190 = "_-D2f"
 * @identifier _SafeStr_9478 = "_-71f"
 * @identifier _SafeStr_10424 = "_-g1X"
 * @identifier _SafeStr_10692 = "_-UT"
 * @identifier _SafeStr_11393 = "_-D2S"
 */
