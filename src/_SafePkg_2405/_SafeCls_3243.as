package _SafePkg_2405
{
   import _SafePkg_2184._SafeCls_4400;
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   import com.sulake.habbo.room.IStuffData;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_3243 implements _SafeCls_2649
   {
      
      private static const _SafeStr_11487:String = "I";
      
      private static const _SafeStr_10866:String = "S";
      
      private var _SafeStr_7679:Boolean;
      
      private var _SafeStr_7108:int;
      
      private var _SafeStr_5296:String;
      
      private var _SafeStr_9225:int;
      
      private var _SafeStr_9134:int;
      
      private var _SafeStr_4689:int;
      
      private var _SafeStr_6565:IStuffData;
      
      private var _SafeStr_9283:Boolean;
      
      private var _SafeStr_9733:Boolean;
      
      private var _SafeStr_9001:Boolean;
      
      private var _SafeStr_9484:Boolean;
      
      private var _SafeStr_6731:int;
      
      private var _SafeStr_7590:int;
      
      private var _flatId:int;
      
      private var _SafeStr_8112:Boolean;
      
      private var _SafeStr_7081:Boolean;
      
      private var _SafeStr_7431:int;
      
      private var _SafeStr_8125:String = "";
      
      private var _SafeStr_8191:int = -1;
      
      public function _SafeCls_3243(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_7108 = param1.readInteger();
         _SafeStr_5296 = param1.readString();
         _SafeStr_9225 = param1.readInteger();
         _SafeStr_9134 = param1.readInteger();
         _SafeStr_4689 = param1.readInteger();
         _SafeStr_6565 = _SafeCls_4400.parseStuffData(param1);
         _SafeStr_9733 = param1.readBoolean();
         _SafeStr_9001 = param1.readBoolean();
         _SafeStr_9283 = param1.readBoolean();
         _SafeStr_9484 = param1.readBoolean();
         _SafeStr_6731 = param1.readInteger();
         _SafeStr_7431 = getTimer();
         if(secondsToExpiration > -1)
         {
            _SafeStr_7679 = true;
         }
         else
         {
            _SafeStr_7679 = false;
            _SafeStr_6731 = -1;
         }
         _SafeStr_7081 = param1.readBoolean();
         _flatId = param1.readInteger();
         _SafeStr_8112 = _SafeStr_5296 == "I";
         if(_SafeStr_5296 == "S")
         {
            _SafeStr_8125 = param1.readString();
            _SafeStr_7590 = param1.readInteger();
         }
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
      
      public function get isGroupable() : Boolean
      {
         return _SafeStr_9283;
      }
      
      public function get isRecyclable() : Boolean
      {
         return _SafeStr_9733;
      }
      
      public function get isTradeable() : Boolean
      {
         return _SafeStr_9001;
      }
      
      public function get isSellable() : Boolean
      {
         return _SafeStr_9484;
      }
      
      public function get secondsToExpiration() : int
      {
         return _SafeStr_6731;
      }
      
      public function get flatId() : int
      {
         return _flatId;
      }
      
      public function get slotId() : String
      {
         return _SafeStr_8125;
      }
      
      public function get songId() : int
      {
         return _SafeStr_8191;
      }
      
      public function get extra() : int
      {
         return _SafeStr_7590;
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
      
      public function get creationDay() : int
      {
         return 0;
      }
      
      public function get creationMonth() : int
      {
         return 0;
      }
      
      public function get creationYear() : int
      {
         return 0;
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
 * @identifier _SafeCls_3243 = "_-91p"
 * @identifier _SafeCls_4400 = "_-S25"
 * @identifier _SafePkg_2184 = "_-b1m"
 * @identifier _SafePkg_2405 = "_-Mm"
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
 * @identifier _SafeStr_8125 = "_-1F"
 * @identifier _SafeStr_8191 = "_-G1R"
 * @identifier _SafeStr_9001 = "_-5P"
 * @identifier _SafeStr_9134 = "_-T13"
 * @identifier _SafeStr_9225 = "_-93"
 * @identifier _SafeStr_9283 = "_-B8"
 * @identifier _SafeStr_9484 = "_-Ot"
 * @identifier _SafeStr_9733 = "_-bn"
 * @identifier _SafeStr_10866 = "_-Q5"
 * @identifier _SafeStr_11487 = "_-5p"
 */
