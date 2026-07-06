package com.sulake.room.events
{
   public class RoomSpriteMouseEvent
   {
      
      private var _SafeStr_4778:String = "";
      
      private var _SafeStr_8626:String = "";
      
      private var _SafeStr_8529:String = "";
      
      private var _SafeStr_8826:String = "";
      
      private var _SafeStr_10153:Number = 0;
      
      private var _SafeStr_9515:Number = 0;
      
      private var _SafeStr_8891:Number = 0;
      
      private var _SafeStr_8811:Number = 0;
      
      private var _ctrlKey:Boolean = false;
      
      private var _altKey:Boolean = false;
      
      private var _shiftKey:Boolean = false;
      
      private var _SafeStr_9208:Boolean = false;
      
      private var _SafeStr_9290:int = 0;
      
      private var _SafeStr_9411:int = 0;
      
      public function RoomSpriteMouseEvent(param1:String, param2:String, param3:String, param4:String, param5:Number, param6:Number, param7:Number = 0, param8:Number = 0, param9:Boolean = false, param10:Boolean = false, param11:Boolean = false, param12:Boolean = false)
      {
         super();
         _SafeStr_4778 = param1;
         _SafeStr_8626 = param2;
         _SafeStr_8529 = param3;
         _SafeStr_8826 = param4;
         _SafeStr_10153 = param5;
         _SafeStr_9515 = param6;
         _SafeStr_8891 = param7;
         _SafeStr_8811 = param8;
         _ctrlKey = param9;
         _altKey = param10;
         _shiftKey = param11;
         _SafeStr_9208 = param12;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get eventId() : String
      {
         return _SafeStr_8626;
      }
      
      public function get canvasId() : String
      {
         return _SafeStr_8529;
      }
      
      public function get spriteTag() : String
      {
         return _SafeStr_8826;
      }
      
      public function get screenX() : Number
      {
         return _SafeStr_10153;
      }
      
      public function get screenY() : Number
      {
         return _SafeStr_9515;
      }
      
      public function get localX() : Number
      {
         return _SafeStr_8891;
      }
      
      public function get localY() : Number
      {
         return _SafeStr_8811;
      }
      
      public function get ctrlKey() : Boolean
      {
         return _ctrlKey;
      }
      
      public function get altKey() : Boolean
      {
         return _altKey;
      }
      
      public function get shiftKey() : Boolean
      {
         return _shiftKey;
      }
      
      public function get buttonDown() : Boolean
      {
         return _SafeStr_9208;
      }
      
      public function get spriteOffsetX() : int
      {
         return _SafeStr_9290;
      }
      
      public function set spriteOffsetX(param1:int) : void
      {
         _SafeStr_9290 = param1;
      }
      
      public function get spriteOffsetY() : int
      {
         return _SafeStr_9411;
      }
      
      public function set spriteOffsetY(param1:int) : void
      {
         _SafeStr_9411 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_8529 = "_-Fd"
 * @identifier _SafeStr_8626 = "_-q1K"
 * @identifier _SafeStr_8811 = "_-81M"
 * @identifier _SafeStr_8826 = "_-F2S"
 * @identifier _SafeStr_8891 = "_-b1V"
 * @identifier _SafeStr_9208 = "_-D2M"
 * @identifier _SafeStr_9290 = "_-D1r"
 * @identifier _SafeStr_9411 = "_-Dr"
 * @identifier _SafeStr_9515 = "_-dx"
 * @identifier _SafeStr_10153 = "_-C2M"
 */
