package com.sulake.habbo.ui.widget.events
{
   import com.sulake.habbo.room.IStuffData;
   import flash.display.BitmapData;
   
   public class RoomWidgetFurniInfoUpdateEvent extends RoomWidgetUpdateEvent
   {
      
      public static const FURNI:String = "RWFIUE_FURNI";
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4689:int = 0;
      
      private var _name:String = "";
      
      private var _description:String = "";
      
      private var _SafeStr_4582:BitmapData = null;
      
      private var _SafeStr_5613:int = 0;
      
      private var _SafeStr_8112:Boolean = false;
      
      private var _SafeStr_9187:Boolean = false;
      
      private var _SafeStr_7421:Boolean = false;
      
      private var _SafeStr_6868:int = 0;
      
      private var _SafeStr_9331:Boolean = false;
      
      private var _SafeStr_9024:int = -1;
      
      private var _SafeStr_10560:int = -1;
      
      private var _SafeStr_9402:int = -1;
      
      private var _SafeStr_5176:String = "";
      
      private var _SafeStr_7624:Boolean = false;
      
      private var _SafeStr_6565:IStuffData = null;
      
      private var _groupId:int = 0;
      
      private var _SafeStr_5889:int = 0;
      
      private var _ownerName:String = "";
      
      private var _SafeStr_9192:int = 0;
      
      private var _SafeStr_10709:int = -1;
      
      private var _SafeStr_8993:int = -1;
      
      private var _purchaseCouldBeUsedForBuyout:Boolean;
      
      private var _rentCouldBeUsedForBuyout:Boolean;
      
      private var _SafeStr_9060:Boolean;
      
      private var _SafeStr_9940:Boolean;
      
      private var _SafeStr_8827:int = -1;
      
      private var _SafeStr_8241:Boolean;
      
      public function RoomWidgetFurniInfoUpdateEvent(param1:String, param2:Boolean = false, param3:Boolean = false)
      {
         super(param1,param2,param3);
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function set category(param1:int) : void
      {
         _SafeStr_4689 = param1;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set description(param1:String) : void
      {
         _description = param1;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function set image(param1:BitmapData) : void
      {
         _SafeStr_4582 = param1;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_4582;
      }
      
      public function set isWallItem(param1:Boolean) : void
      {
         _SafeStr_8112 = param1;
      }
      
      public function get isWallItem() : Boolean
      {
         return _SafeStr_8112;
      }
      
      public function set isStickie(param1:Boolean) : void
      {
         _SafeStr_9187 = param1;
      }
      
      public function get isStickie() : Boolean
      {
         return _SafeStr_9187;
      }
      
      public function set isRoomOwner(param1:Boolean) : void
      {
         _SafeStr_7421 = param1;
      }
      
      public function get isRoomOwner() : Boolean
      {
         return _SafeStr_7421;
      }
      
      public function set roomControllerLevel(param1:int) : void
      {
         _SafeStr_6868 = param1;
      }
      
      public function get roomControllerLevel() : int
      {
         return _SafeStr_6868;
      }
      
      public function set isAnyRoomController(param1:Boolean) : void
      {
         _SafeStr_9331 = param1;
      }
      
      public function get isAnyRoomController() : Boolean
      {
         return _SafeStr_9331;
      }
      
      public function set expiration(param1:int) : void
      {
         _SafeStr_9024 = param1;
      }
      
      public function get expiration() : int
      {
         return _SafeStr_9024;
      }
      
      public function set purchaseOfferId(param1:int) : void
      {
         _SafeStr_9402 = param1;
      }
      
      public function get purchaseOfferId() : int
      {
         return _SafeStr_9402;
      }
      
      public function get bcOfferId() : int
      {
         return _SafeStr_8827;
      }
      
      public function set bcOfferId(param1:int) : void
      {
         _SafeStr_8827 = param1;
      }
      
      public function set extraParam(param1:String) : void
      {
         _SafeStr_5176 = param1;
      }
      
      public function get extraParam() : String
      {
         return _SafeStr_5176;
      }
      
      public function set isOwner(param1:Boolean) : void
      {
         _SafeStr_7624 = param1;
      }
      
      public function get isOwner() : Boolean
      {
         return _SafeStr_7624;
      }
      
      public function set stuffData(param1:IStuffData) : void
      {
         _SafeStr_6565 = param1;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_6565;
      }
      
      public function set groupId(param1:int) : void
      {
         _groupId = param1;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function set ownerId(param1:int) : void
      {
         _SafeStr_5889 = param1;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function set ownerName(param1:String) : void
      {
         _ownerName = param1;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function set usagePolicy(param1:int) : void
      {
         _SafeStr_9192 = param1;
      }
      
      public function get usagePolicy() : int
      {
         return _SafeStr_9192;
      }
      
      public function set rentOfferId(param1:int) : void
      {
         _SafeStr_8993 = param1;
      }
      
      public function get rentOfferId() : int
      {
         return _SafeStr_8993;
      }
      
      public function get purchaseCouldBeUsedForBuyout() : Boolean
      {
         return _purchaseCouldBeUsedForBuyout;
      }
      
      public function set purchaseCouldBeUsedForBuyout(param1:Boolean) : void
      {
         _purchaseCouldBeUsedForBuyout = param1;
      }
      
      public function get rentCouldBeUsedForBuyout() : Boolean
      {
         return _rentCouldBeUsedForBuyout;
      }
      
      public function set rentCouldBeUsedForBuyout(param1:Boolean) : void
      {
         _rentCouldBeUsedForBuyout = param1;
      }
      
      public function get availableForBuildersClub() : Boolean
      {
         return _SafeStr_9060;
      }
      
      public function set availableForBuildersClub(param1:Boolean) : void
      {
         _SafeStr_9060 = param1;
      }
      
      public function get isNft() : Boolean
      {
         return _SafeStr_9940;
      }
      
      public function set isNft(param1:Boolean) : void
      {
         _SafeStr_9940 = param1;
      }
      
      public function get classId() : int
      {
         return _SafeStr_5613;
      }
      
      public function set classId(param1:int) : void
      {
         _SafeStr_5613 = param1;
      }
      
      public function get tradeable() : Boolean
      {
         return _SafeStr_8241;
      }
      
      public function set tradeable(param1:Boolean) : void
      {
         _SafeStr_8241 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4582 = "_-k1"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5176 = "_-oM"
 * @identifier _SafeStr_5613 = "_-P2z"
 * @identifier _SafeStr_5889 = "_-9w"
 * @identifier _SafeStr_6565 = "_-C1q"
 * @identifier _SafeStr_6868 = "_-914"
 * @identifier _SafeStr_7421 = "_-72I"
 * @identifier _SafeStr_7624 = "_-b22"
 * @identifier _SafeStr_8112 = "_-O0"
 * @identifier _SafeStr_8241 = "_-J1f"
 * @identifier _SafeStr_8827 = "_-e1U"
 * @identifier _SafeStr_8993 = "_-v1r"
 * @identifier _SafeStr_9024 = "_-U1y"
 * @identifier _SafeStr_9060 = "_-j1J"
 * @identifier _SafeStr_9187 = "_-J1N"
 * @identifier _SafeStr_9192 = "_-x1p"
 * @identifier _SafeStr_9331 = "_-f10"
 * @identifier _SafeStr_9402 = "_-p1X"
 * @identifier _SafeStr_9940 = "_-4F"
 * @identifier _SafeStr_10560 = "_-a1f"
 * @identifier _SafeStr_10709 = "_-l1K"
 */
