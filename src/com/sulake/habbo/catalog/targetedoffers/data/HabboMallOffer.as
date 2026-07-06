package com.sulake.habbo.catalog.targetedoffers.data
{
   public class HabboMallOffer
   {
      
      private var _SafeStr_9365:int;
      
      private var _SafeStr_7608:String;
      
      private var _SafeStr_5263:String;
      
      private var _highlight:String;
      
      private var _description:String;
      
      private var _SafeStr_4899:String;
      
      private var _smallImageUrl:String;
      
      private var _SafeStr_7563:int;
      
      public function HabboMallOffer(param1:Object)
      {
         super();
         _SafeStr_9365 = parseInt(param1.targetedOfferId);
         _SafeStr_7608 = param1.identifier;
         _SafeStr_5263 = param1.header;
         _highlight = param1.highlight;
         _description = param1.description;
         _SafeStr_4899 = param1.imageUrl;
         _smallImageUrl = param1.smallImageUrl;
         _SafeStr_7563 = parseInt(param1.trackingStateCode);
      }
      
      public function get targetedOfferId() : int
      {
         return _SafeStr_9365;
      }
      
      public function get identifier() : String
      {
         return _SafeStr_7608;
      }
      
      public function get title() : String
      {
         return _SafeStr_5263;
      }
      
      public function get highlight() : String
      {
         return _highlight;
      }
      
      public function get description() : String
      {
         return _description;
      }
      
      public function get imageUrl() : String
      {
         return _SafeStr_4899;
      }
      
      public function get smallImageUrl() : String
      {
         return _smallImageUrl;
      }
      
      public function get trackingState() : int
      {
         return _SafeStr_7563;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4899 = "_-D11"
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_7563 = "_-H2Y"
 * @identifier _SafeStr_7608 = "_-626"
 * @identifier _SafeStr_9365 = "_-F1O"
 */
