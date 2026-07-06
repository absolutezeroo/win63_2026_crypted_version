package com.sulake.habbo.inventory.items
{
   import _SafePkg_2405._SafeCls_2649;
   import com.sulake.habbo.room.IStuffData;
   import flash.utils.getTimer;
   
   public class FurnitureItem implements _SafeCls_2039
   {
      
      private var _SafeStr_7431:int;
      
      private var _SafeStr_8112:Boolean;
      
      private var _SafeStr_8191:int;
      
      private var _SafeStr_6301:Boolean;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_8109:int;
      
      private var _SafeStr_4689:int;
      
      private var _SafeStr_4778:int;
      
      private var _SafeStr_6565:IStuffData;
      
      private var _SafeStr_7590:Number;
      
      private var _SafeStr_8102:Boolean;
      
      private var _SafeStr_8241:Boolean;
      
      private var _SafeStr_8165:Boolean;
      
      private var _SafeStr_8354:Boolean;
      
      private var _SafeStr_6731:int;
      
      private var _SafeStr_7081:Boolean;
      
      private var _SafeStr_8139:int;
      
      private var _creationMonth:int;
      
      private var _SafeStr_8262:int;
      
      private var _SafeStr_8125:String;
      
      private var _SafeStr_7679:Boolean;
      
      private var _flatId:int;
      
      public function FurnitureItem(param1:_SafeCls_2649)
      {
         super();
         _SafeStr_4872 = param1.itemId;
         _SafeStr_4778 = param1.itemTypeId;
         _SafeStr_8109 = param1.roomItemId;
         _SafeStr_4689 = param1.category;
         _SafeStr_8165 = param1.isGroupable && !param1.isRented;
         _SafeStr_8241 = param1.isTradeable;
         _SafeStr_8102 = param1.isRecyclable;
         _SafeStr_8354 = param1.isSellable;
         _SafeStr_6565 = param1.stuffData;
         _SafeStr_7590 = param1.extra;
         _SafeStr_6731 = param1.secondsToExpiration;
         _SafeStr_7431 = param1.expirationTimeStamp;
         _SafeStr_7081 = param1.hasRentPeriodStarted;
         _SafeStr_8139 = param1.creationDay;
         _creationMonth = param1.creationMonth;
         _SafeStr_8262 = param1.creationYear;
         _SafeStr_8125 = param1.slotId;
         _SafeStr_8191 = param1.songId;
         _flatId = param1.flatId;
         _SafeStr_7679 = param1.isRented;
         _SafeStr_8112 = param1.isWallItem;
      }
      
      public function get isRented() : Boolean
      {
         return _SafeStr_7679;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get ref() : int
      {
         return _SafeStr_8109;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_6565;
      }
      
      public function set stuffData(param1:IStuffData) : void
      {
         _SafeStr_6565 = param1;
      }
      
      public function get extra() : Number
      {
         return _SafeStr_7590;
      }
      
      public function get recyclable() : Boolean
      {
         return _SafeStr_8102;
      }
      
      public function get tradeable() : Boolean
      {
         return _SafeStr_8241;
      }
      
      public function get groupable() : Boolean
      {
         return _SafeStr_8165;
      }
      
      public function get sellable() : Boolean
      {
         return _SafeStr_8354;
      }
      
      public function get secondsToExpiration() : int
      {
         if(_SafeStr_6731 == -1)
         {
            return -1;
         }
         var _loc1_:int = -1;
         if(_SafeStr_7081)
         {
            _loc1_ = _SafeStr_6731 - (getTimer() - _SafeStr_7431) / 1000;
            if(_loc1_ < 0)
            {
               _loc1_ = 0;
            }
         }
         else
         {
            _loc1_ = _SafeStr_6731;
         }
         return _loc1_;
      }
      
      public function get creationDay() : int
      {
         return _SafeStr_8139;
      }
      
      public function get creationMonth() : int
      {
         return _creationMonth;
      }
      
      public function get creationYear() : int
      {
         return _SafeStr_8262;
      }
      
      public function get slotId() : String
      {
         return _SafeStr_8125;
      }
      
      public function get songId() : int
      {
         return _SafeStr_8191;
      }
      
      public function get locked() : Boolean
      {
         return _SafeStr_6301;
      }
      
      public function set locked(param1:Boolean) : void
      {
         _SafeStr_6301 = param1;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get isWallItem() : Boolean
      {
         return _SafeStr_8112;
      }
      
      public function get hasRentPeriodStarted() : Boolean
      {
         return _SafeStr_7081;
      }
      
      public function get expirationTimeStamp() : int
      {
         return _SafeStr_7431;
      }
      
      public function update(param1:_SafeCls_2649) : void
      {
         _SafeStr_4778 = param1.itemTypeId;
         _SafeStr_8109 = param1.roomItemId;
         _SafeStr_4689 = param1.category;
         _SafeStr_8165 = param1.isGroupable && !param1.isRented;
         _SafeStr_8241 = param1.isTradeable;
         _SafeStr_8102 = param1.isRecyclable;
         _SafeStr_8354 = param1.isSellable;
         _SafeStr_6565 = param1.stuffData;
         _SafeStr_7590 = param1.extra;
         _SafeStr_6731 = param1.secondsToExpiration;
         _SafeStr_7431 = param1.expirationTimeStamp;
         _SafeStr_7081 = param1.hasRentPeriodStarted;
         _SafeStr_8139 = param1.creationDay;
         _creationMonth = param1.creationMonth;
         _SafeStr_8262 = param1.creationYear;
         _SafeStr_8125 = param1.slotId;
         _SafeStr_8191 = param1.songId;
         _flatId = param1.flatId;
         _SafeStr_7679 = param1.isRented;
         _SafeStr_8112 = param1.isWallItem;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2039 = "_-f1N"
 * @identifier _SafeCls_2649 = "_-X23"
 * @identifier _SafePkg_2405 = "_-Mm"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_6301 = "_-d1C"
 * @identifier _SafeStr_6565 = "_-C1q"
 * @identifier _SafeStr_6731 = "_-IM"
 * @identifier _SafeStr_7081 = "_-t1h"
 * @identifier _SafeStr_7431 = "_-S1N"
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_7679 = "_-LV"
 * @identifier _SafeStr_8102 = "_-31s"
 * @identifier _SafeStr_8109 = "_-z1J"
 * @identifier _SafeStr_8112 = "_-O0"
 * @identifier _SafeStr_8125 = "_-1F"
 * @identifier _SafeStr_8139 = "_-F2R"
 * @identifier _SafeStr_8165 = "_-kk"
 * @identifier _SafeStr_8191 = "_-G1R"
 * @identifier _SafeStr_8241 = "_-J1f"
 * @identifier _SafeStr_8262 = "_-y13"
 * @identifier _SafeStr_8354 = "_-pf"
 */
