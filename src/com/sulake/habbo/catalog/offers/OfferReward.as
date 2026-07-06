package com.sulake.habbo.catalog.offers
{
   public class OfferReward
   {
      
      private var _name:String;
      
      private var _SafeStr_8064:String;
      
      private var _SafeStr_5613:int;
      
      public function OfferReward(param1:String, param2:String, param3:int)
      {
         super();
         _name = param1;
         _SafeStr_8064 = param2;
         _SafeStr_5613 = param3;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get contentType() : String
      {
         return _SafeStr_8064;
      }
      
      public function get classId() : int
      {
         return _SafeStr_5613;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5613 = "_-P2z"
 * @identifier _SafeStr_8064 = "_-RD"
 */
