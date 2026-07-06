package com.sulake.habbo.ui.widget.events
{
   import flash.display.BitmapData;
   
   public class RoomWidgetPetPackageUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_10498:String = "RWOPPUE_OPEN_PET_PACKAGE_REQUESTED";
      
      public static const OPEN_PET_PACKAGE_RESULT:String = "RWOPPUE_OPEN_PET_PACKAGE_RESULT";
      
      public static const OPEN_PET_PACKAGE_UPDATE_PET_IMAGE:String = "RWOPPUE_OPEN_PET_PACKAGE_UPDATE_PET_IMAGE";
      
      private var _SafeStr_4841:int = -1;
      
      private var _SafeStr_8605:int = -1;
      
      private var _SafeStr_4582:BitmapData = null;
      
      private var _nameValidationStatus:int = 0;
      
      private var _nameValidationInfo:String = null;
      
      public function RoomWidgetPetPackageUpdateEvent(param1:String, param2:int, param3:BitmapData, param4:int, param5:String, param6:int, param7:Boolean = false, param8:Boolean = false)
      {
         super(param1,param7,param8);
         _SafeStr_4841 = param2;
         _SafeStr_4582 = param3;
         _nameValidationStatus = param4;
         _nameValidationInfo = param5;
         _SafeStr_8605 = param6;
      }
      
      public function get nameValidationStatus() : int
      {
         return _nameValidationStatus;
      }
      
      public function get nameValidationInfo() : String
      {
         return _nameValidationInfo;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_4582;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get typeId() : int
      {
         return _SafeStr_8605;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_8605 = "_-mJ"
 * @identifier _SafeStr_10498 = "_-o7"
 */
