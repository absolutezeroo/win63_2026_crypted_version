package com.sulake.habbo.session.furniture
{
   public class FurnitureData implements _SafeCls_2302
   {
      
      public static const _SafeStr_10769:String = "i";
      
      public static const _SafeStr_11554:String = "s";
      
      private var _SafeStr_4778:String;
      
      private var _SafeStr_4872:int;
      
      private var _className:String;
      
      private var _hasIndexedColor:Boolean;
      
      private var _SafeStr_9976:int;
      
      private var _SafeStr_9050:int;
      
      private var _SafeStr_9539:int;
      
      private var _SafeStr_9510:int;
      
      private var _SafeStr_9323:int;
      
      private var _colours:Array;
      
      private var _localizedName:String;
      
      private var _description:String;
      
      private var _SafeStr_9851:String;
      
      private var _SafeStr_9402:int;
      
      private var _SafeStr_8993:int;
      
      private var _customParams:String;
      
      private var _SafeStr_4689:int;
      
      private var _SafeStr_9958:String;
      
      private var _purchaseCouldBeUsedForBuyout:Boolean;
      
      private var _rentCouldBeUsedForBuyout:Boolean;
      
      private var _SafeStr_9060:Boolean;
      
      private var _fullName:String;
      
      private var _SafeStr_9169:Boolean;
      
      private var _SafeStr_10074:Boolean;
      
      private var _SafeStr_9755:Boolean;
      
      private var _SafeStr_9525:Boolean;
      
      private var _SafeStr_4970:Number;
      
      private var _SafeStr_9540:Boolean;
      
      private var _SafeStr_10145:String;
      
      private var _SafeStr_8827:int;
      
      private var _SafeStr_8241:Boolean;
      
      private var _SafeStr_8102:Boolean;
      
      public function FurnitureData(param1:String, param2:int, param3:String, param4:String, param5:String, param6:String, param7:int, param8:int, param9:int, param10:int, param11:Array, param12:Boolean, param13:int, param14:String, param15:int, param16:Boolean, param17:int, param18:Boolean, param19:Boolean, param20:String, param21:int, param22:String, param23:Boolean, param24:Boolean, param25:Boolean, param26:Boolean, param27:Number, param28:Boolean, param29:String, param30:int, param31:Boolean, param32:Boolean)
      {
         super();
         _SafeStr_4778 = param1;
         _SafeStr_4872 = param2;
         _fullName = param3;
         _className = param4;
         _SafeStr_9050 = param7;
         _SafeStr_9539 = param8;
         _SafeStr_9510 = param9;
         _SafeStr_9323 = param10;
         _colours = param11;
         _hasIndexedColor = param12;
         _SafeStr_9976 = param13;
         _localizedName = param5;
         _description = param6;
         _SafeStr_9851 = param14;
         _SafeStr_9402 = param15;
         _purchaseCouldBeUsedForBuyout = param16;
         _SafeStr_8993 = param17;
         _rentCouldBeUsedForBuyout = param18;
         _customParams = param20;
         _SafeStr_4689 = param21;
         _SafeStr_9958 = param22;
         _SafeStr_9060 = param19;
         _SafeStr_9169 = param23;
         _SafeStr_10074 = param24;
         _SafeStr_9755 = param25;
         _SafeStr_9525 = param26;
         _SafeStr_4970 = param27;
         _SafeStr_9540 = param28;
         _SafeStr_10145 = param29;
         _SafeStr_8827 = param30;
         _SafeStr_8241 = param31;
         _SafeStr_8102 = param32;
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get className() : String
      {
         return _className;
      }
      
      public function get fullName() : String
      {
         return _fullName;
      }
      
      public function get hasIndexedColor() : Boolean
      {
         return _hasIndexedColor;
      }
      
      public function get colourIndex() : int
      {
         return _SafeStr_9976;
      }
      
      public function get revision() : int
      {
         return _SafeStr_9050;
      }
      
      public function get tileSizeX() : int
      {
         return _SafeStr_9539;
      }
      
      public function get tileSizeY() : int
      {
         return _SafeStr_9510;
      }
      
      public function get tileSizeZ() : int
      {
         return _SafeStr_9323;
      }
      
      public function get colours() : Array
      {
         return _colours;
      }
      
      public function get localizedName() : String
      {
         return _localizedName;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function get adUrl() : String
      {
         return _SafeStr_9851;
      }
      
      public function get purchaseOfferId() : int
      {
         return _SafeStr_9402;
      }
      
      public function get bcOfferId() : int
      {
         return _SafeStr_8827;
      }
      
      public function get customParams() : String
      {
         return _customParams;
      }
      
      public function get category() : int
      {
         return _SafeStr_4689;
      }
      
      public function get furniDataCategory() : String
      {
         return _SafeStr_9958;
      }
      
      public function set className(param1:String) : void
      {
         _className = param1;
      }
      
      public function get rentOfferId() : int
      {
         return _SafeStr_8993;
      }
      
      public function get purchaseCouldBeUsedForBuyout() : Boolean
      {
         return _purchaseCouldBeUsedForBuyout;
      }
      
      public function get rentCouldBeUsedForBuyout() : Boolean
      {
         return _rentCouldBeUsedForBuyout;
      }
      
      public function get availableForBuildersClub() : Boolean
      {
         return _SafeStr_9060;
      }
      
      public function get canStandOn() : Boolean
      {
         return _SafeStr_9169;
      }
      
      public function get canSitOn() : Boolean
      {
         return _SafeStr_10074;
      }
      
      public function get canLayOn() : Boolean
      {
         return _SafeStr_9755;
      }
      
      public function get canPutStuffOn() : Boolean
      {
         return _SafeStr_9525;
      }
      
      public function get height() : Number
      {
         return _SafeStr_4970;
      }
      
      public function get isExternalImageType() : Boolean
      {
         return _className.indexOf("external_image") != -1;
      }
      
      public function get excludedFromDynamic() : Boolean
      {
         return _SafeStr_9540;
      }
      
      public function get furniLine() : String
      {
         return _SafeStr_10145;
      }
      
      public function get tradeable() : Boolean
      {
         return _SafeStr_8241;
      }
      
      public function get recyclable() : Boolean
      {
         return _SafeStr_8102;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2302 = "_-Mf"
 * @identifier _SafeStr_4689 = "_-2N"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_8102 = "_-31s"
 * @identifier _SafeStr_8241 = "_-J1f"
 * @identifier _SafeStr_8827 = "_-e1U"
 * @identifier _SafeStr_8993 = "_-v1r"
 * @identifier _SafeStr_9050 = "_-z1t"
 * @identifier _SafeStr_9060 = "_-j1J"
 * @identifier _SafeStr_9169 = "_-aN"
 * @identifier _SafeStr_9323 = "_-5H"
 * @identifier _SafeStr_9402 = "_-p1X"
 * @identifier _SafeStr_9510 = "_-E2g"
 * @identifier _SafeStr_9525 = "_-Vj"
 * @identifier _SafeStr_9539 = "_-Da"
 * @identifier _SafeStr_9540 = "_-I1C"
 * @identifier _SafeStr_9755 = "_-WF"
 * @identifier _SafeStr_9851 = "_-OL"
 * @identifier _SafeStr_9958 = "_-R2A"
 * @identifier _SafeStr_9976 = "_-K1g"
 * @identifier _SafeStr_10074 = "_-S29"
 * @identifier _SafeStr_10145 = "_-R2U"
 * @identifier _SafeStr_10769 = "_-S2L"
 * @identifier _SafeStr_11554 = "_-41M"
 */
