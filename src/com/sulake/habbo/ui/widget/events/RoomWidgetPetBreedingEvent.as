package com.sulake.habbo.ui.widget.events
{
   public class RoomWidgetPetBreedingEvent extends RoomWidgetUpdateEvent
   {
      
      public static const _SafeStr_11365:int = 0;
      
      public static const _SafeStr_11263:int = 1;
      
      public static const TYPE_ACCEPT:int = 2;
      
      public static const TYPE_REQUEST:int = 3;
      
      public static const PET_BREEDING:String = "RWPPBE_PET_BREEDING_";
      
      private var _SafeStr_4597:int;
      
      private var _SafeStr_8802:int;
      
      private var _SafeStr_9500:int;
      
      public function RoomWidgetPetBreedingEvent(param1:Boolean = false, param2:Boolean = false)
      {
         super("RWPPBE_PET_BREEDING_",param1,param2);
      }
      
      public function get state() : int
      {
         return _SafeStr_4597;
      }
      
      public function set state(param1:int) : void
      {
         _SafeStr_4597 = param1;
      }
      
      public function get ownPetId() : int
      {
         return _SafeStr_8802;
      }
      
      public function set ownPetId(param1:int) : void
      {
         _SafeStr_8802 = param1;
      }
      
      public function get otherPetId() : int
      {
         return _SafeStr_9500;
      }
      
      public function set otherPetId(param1:int) : void
      {
         _SafeStr_9500 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4597 = "_-F12"
 * @identifier _SafeStr_8802 = "_-p1g"
 * @identifier _SafeStr_9500 = "_-Yo"
 * @identifier _SafeStr_11263 = "_-22V"
 * @identifier _SafeStr_11365 = "_-11c"
 */
