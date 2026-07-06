package com.sulake.habbo.ui.widget.camera
{
   import flash.display.BitmapData;
   
   public class CameraSlotData
   {
      
      public var image:BitmapData;
      
      private var _SafeStr_6343:Date;
      
      public var isEmpty:Boolean;
      
      public function CameraSlotData()
      {
         super();
      }
      
      public function setDate(param1:Date) : void
      {
         _SafeStr_6343 = param1;
      }
      
      public function get dateString() : String
      {
         return _SafeStr_6343.date + "/" + (_SafeStr_6343.month + 1) + "/" + _SafeStr_6343.getFullYear() + " " + _SafeStr_6343.getHours() + ":" + addLeadingZero(_SafeStr_6343.getMinutes());
      }
      
      private function addLeadingZero(param1:int) : String
      {
         var _loc2_:String = param1.toString();
         if(_loc2_.length == 1)
         {
            _loc2_ = "0" + _loc2_;
         }
         return _loc2_;
      }
      
      public function getDateTimestamp() : int
      {
         return _SafeStr_6343.time;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6343 = "_-g1S"
 */
