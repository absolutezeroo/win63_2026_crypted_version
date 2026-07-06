package com.sulake.habbo.catalog.viewer.widgets.bundlepurchaseinfodisplay
{
   public class ExtraInfoItemData
   {
      
      public static const TYPE_PROMO:int = 0;
      
      public static const TYPE_BUNDLES_INFO_SCREEN:int = 1;
      
      public static const _SafeStr_11302:int = 2;
      
      public static const TYPE_BONUS_BADGE:int = 3;
      
      public static const _SafeStr_11722:int = 4;
      
      public static const TYPE_RESET_MESSAGE:int = 5;
      
      private var _SafeStr_4778:int;
      
      private var _text:String;
      
      private var _SafeStr_5777:int;
      
      private var _SafeStr_7308:int;
      
      private var _SafeStr_10116:int;
      
      private var _SafeStr_9997:int;
      
      private var _SafeStr_8384:int;
      
      private var _SafeStr_9703:int;
      
      private var _SafeStr_8852:int;
      
      private var _badgeCode:String;
      
      private var _achievementCode:String;
      
      public function ExtraInfoItemData(param1:int, param2:String = "")
      {
         super();
         _SafeStr_4778 = param1;
         _text = param2;
      }
      
      public function set text(param1:String) : void
      {
         _text = param1;
      }
      
      public function set quantity(param1:int) : void
      {
         _SafeStr_5777 = param1;
      }
      
      public function set activityPointType(param1:int) : void
      {
         _SafeStr_7308 = param1;
      }
      
      public function set discountPriceCredits(param1:int) : void
      {
         _SafeStr_10116 = param1;
      }
      
      public function set discountPriceActivityPoints(param1:int) : void
      {
         _SafeStr_9997 = param1;
      }
      
      public function set priceCredits(param1:int) : void
      {
         _SafeStr_8384 = param1;
      }
      
      public function set priceActivityPoints(param1:int) : void
      {
         _SafeStr_9703 = param1;
      }
      
      public function set priceSilver(param1:int) : void
      {
         _SafeStr_8852 = param1;
      }
      
      public function set badgeCode(param1:String) : void
      {
         _badgeCode = param1;
      }
      
      public function set achievementCode(param1:String) : void
      {
         _achievementCode = param1;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get text() : String
      {
         return _text;
      }
      
      public function get quantity() : int
      {
         return _SafeStr_5777;
      }
      
      public function get priceCredits() : int
      {
         return _SafeStr_8384;
      }
      
      public function get priceActivityPoints() : int
      {
         return _SafeStr_9703;
      }
      
      public function get activityPointType() : int
      {
         return _SafeStr_7308;
      }
      
      public function get priceSilver() : int
      {
         return _SafeStr_8852;
      }
      
      public function get badgeCode() : String
      {
         return _badgeCode;
      }
      
      public function get achievementCode() : String
      {
         return _achievementCode;
      }
      
      public function get discountPriceCredits() : int
      {
         return _SafeStr_10116;
      }
      
      public function get discountPriceActivityPoints() : int
      {
         return _SafeStr_9997;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5777 = "_-K2"
 * @identifier _SafeStr_7308 = "_-PJ"
 * @identifier _SafeStr_8384 = "_-V1h"
 * @identifier _SafeStr_8852 = "_-82i"
 * @identifier _SafeStr_9703 = "_-91K"
 * @identifier _SafeStr_9997 = "_-8o"
 * @identifier _SafeStr_10116 = "_-41O"
 * @identifier _SafeStr_11302 = "_-D2y"
 * @identifier _SafeStr_11722 = "_-O2P"
 */
