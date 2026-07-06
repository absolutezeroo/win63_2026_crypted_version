package com.sulake.habbo.ui.widget.infostand
{
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.ui.widget.events.RoomWidgetFurniInfoUpdateEvent;
   import flash.display.BitmapData;
   
   public class InfoStandFurniData
   {
      
      private var _SafeStr_4872:int = 0;
      
      private var _SafeStr_4689:int = 0;
      
      private var _name:String = "";
      
      private var _description:String = "";
      
      private var _SafeStr_4582:BitmapData;
      
      private var _SafeStr_5613:int;
      
      private var _SafeStr_9402:int = -1;
      
      private var _SafeStr_5176:String = "";
      
      private var _SafeStr_6565:IStuffData = null;
      
      private var _groupId:int;
      
      private var _SafeStr_5889:int = 0;
      
      private var _ownerName:String = "";
      
      private var _SafeStr_8993:int = -1;
      
      private var _SafeStr_9060:Boolean = false;
      
      private var _SafeStr_8827:int = -1;
      
      private var _SafeStr_8241:Boolean;
      
      public function InfoStandFurniData()
      {
         super();
      }
      
      public function set id(param1:int) : void
      {
         _SafeStr_4872 = param1;
      }
      
      public function set category(param1:int) : void
      {
         _SafeStr_4689 = param1;
      }
      
      public function set name(param1:String) : void
      {
         _name = param1;
      }
      
      public function set description(param1:String) : void
      {
         _description = param1;
      }
      
      public function set image(param1:BitmapData) : void
      {
         _SafeStr_4582 = param1;
      }
      
      public function set classId(param1:int) : void
      {
         _SafeStr_5613 = param1;
      }
      
      public function set purchaseOfferId(param1:int) : void
      {
         _SafeStr_9402 = param1;
      }
      
      public function set bcOfferId(param1:int) : void
      {
         _SafeStr_8827 = param1;
      }
      
      public function set extraParam(param1:String) : void
      {
         _SafeStr_5176 = param1;
      }
      
      public function set stuffData(param1:IStuffData) : void
      {
         _SafeStr_6565 = param1;
      }
      
      public function set groupId(param1:int) : void
      {
         _groupId = param1;
      }
      
      public function set ownerId(param1:int) : void
      {
         _SafeStr_5889 = param1;
      }
      
      public function set ownerName(param1:String) : void
      {
         _ownerName = param1;
      }
      
      public function set availableForBuildersClub(param1:Boolean) : void
      {
         _SafeStr_9060 = param1;
      }
      
      public function set tradeable(param1:Boolean) : void
      {
         _SafeStr_8241 = param1;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function get classId() : int
      {
         return _SafeStr_5613;
      }
      
      public function get image() : BitmapData
      {
         return _SafeStr_4582;
      }
      
      public function get purchaseOfferId() : int
      {
         return _SafeStr_9402;
      }
      
      public function get bcOfferId() : int
      {
         return _SafeStr_8827;
      }
      
      public function get extraParam() : String
      {
         return _SafeStr_5176;
      }
      
      public function get stuffData() : IStuffData
      {
         return _SafeStr_6565;
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function get ownerId() : int
      {
         return _SafeStr_5889;
      }
      
      public function get ownerName() : String
      {
         return _ownerName;
      }
      
      public function get rentOfferId() : int
      {
         return _SafeStr_8993;
      }
      
      public function set rentOfferId(param1:int) : void
      {
         _SafeStr_8993 = param1;
      }
      
      public function get availableForBuildersClub() : Boolean
      {
         return _SafeStr_9060;
      }
      
      public function get tradeable() : Boolean
      {
         return _SafeStr_8241;
      }
      
      public function setData(param1:RoomWidgetFurniInfoUpdateEvent) : void
      {
         id = param1.id;
         category = param1.category;
         name = param1.name;
         description = param1.description;
         image = param1.image;
         purchaseOfferId = param1.purchaseOfferId;
         extraParam = param1.extraParam;
         stuffData = param1.stuffData;
         groupId = param1.groupId;
         ownerName = param1.ownerName;
         ownerId = param1.ownerId;
         rentOfferId = param1.rentOfferId;
         availableForBuildersClub = param1.availableForBuildersClub;
         classId = param1.classId;
         bcOfferId = param1.bcOfferId;
         tradeable = param1.tradeable;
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
 * @identifier _SafeStr_8241 = "_-J1f"
 * @identifier _SafeStr_8827 = "_-e1U"
 * @identifier _SafeStr_8993 = "_-v1r"
 * @identifier _SafeStr_9060 = "_-j1J"
 * @identifier _SafeStr_9402 = "_-p1X"
 */
