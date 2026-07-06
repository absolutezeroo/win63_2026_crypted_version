package _SafePkg_2651
{
   import _SafePkg_2405._SafeCls_2649;
   import _SafePkg_2184._SafeCls_4400;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2650 implements _SafeCls_2649
   {
      
      private var _SafeStr_7431:int;
      
      private var _SafeStr_8112:Boolean;
      
      private var _SafeStr_7108:int;
      
      private var _SafeStr_5296:String;
      
      private var _SafeStr_9225:int;
      
      private var _SafeStr_9134:int;
      
      private var _SafeStr_4689:int;
      
      private var _SafeStr_6565:IStuffData;
      
      private var _SafeStr_7590:int;
      
      private var _SafeStr_6731:int;
      
      private var _SafeStr_8139:int;
      
      private var _creationMonth:int;
      
      private var _SafeStr_8262:int;
      
      private var _SafeStr_9283:Boolean;
      
      private var _SafeStr_8191:int;
      
      private var _flatId:int;
      
      private var _SafeStr_7679:Boolean;
      
      private var _SafeStr_7081:Boolean;
      
      public function _SafeCls_2650(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_7108 = param1.readInteger();
         _SafeStr_5296 = param1.readString().toUpperCase();
         _SafeStr_9225 = param1.readInteger();
         _SafeStr_9134 = param1.readInteger();
         _SafeStr_4689 = param1.readInteger();
         _SafeStr_9283 = param1.readBoolean();
         _SafeStr_6565 = _SafeCls_4400.parseStuffData(param1);
         _SafeStr_6731 = -1;
         _SafeStr_7431 = getTimer();
         _SafeStr_7081 = false;
         _SafeStr_8139 = param1.readInteger();
         _creationMonth = param1.readInteger();
         _SafeStr_8262 = param1.readInteger();
         _SafeStr_7590 = itemType == "S" ? param1.readInteger() : -1;
         _flatId = -1;
         _SafeStr_7679 = false;
         _SafeStr_8112 = _SafeStr_5296 == "I";
      }
      
      public function get itemId() : int
      {
         return _SafeStr_7108;
      }
      
      public function get itemType() : String
      {
         return _SafeStr_5296;
      }
      
      public function get roomItemId() : int
      {
         return _SafeStr_9225;
      }
      
      public function get itemTypeId() : int
      {
         return _SafeStr_9134;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_6565;
      }
      
      public function get extra() : int
      {
         return _SafeStr_7590;
      }
      
      public function get secondsToExpiration() : int
      {
         return _SafeStr_6731;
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
      
      public function get isGroupable() : Boolean
      {
         return _SafeStr_9283;
      }
      
      public function get songId() : int
      {
         return _SafeStr_7590;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get isRented() : Boolean
      {
         return _SafeStr_7679;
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
      
      public function get isRecyclable() : Boolean
      {
         return true;
      }
      
      public function get isTradeable() : Boolean
      {
         return true;
      }
      
      public function get isSellable() : Boolean
      {
         return true;
      }
      
      public function get slotId() : String
      {
         return null;
      }
      
      public function get isExternalImageFurni() : Boolean
      {
         return _SafeStr_5296.indexOf("external_image") != -1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2649 = "_-X23"
 * @identifier _SafeCls_2650 = "_-X12"
 * @identifier _SafeCls_4400 = "_-S25"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafePkg_2405 = "_-Mm"
 * @identifier _SafePkg_2651 = "_-vf"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_5296 = "_-W19"
 * @identifier _SafeStr_6565 = "_-C1q"
 * @identifier _SafeStr_6731 = "_-IM"
 * @identifier _SafeStr_7081 = "_-t1h"
 * @identifier _SafeStr_7108 = "_-Q9"
 * @identifier _SafeStr_7431 = "_-S1N"
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_7679 = "_-LV"
 * @identifier _SafeStr_8112 = "_-O0"
 * @identifier _SafeStr_8139 = "_-F2R"
 * @identifier _SafeStr_8191 = "_-G1R"
 * @identifier _SafeStr_8262 = "_-y13"
 * @identifier _SafeStr_9134 = "_-T13"
 * @identifier _SafeStr_9225 = "_-93"
 * @identifier _SafeStr_9283 = "_-B8"
 */
