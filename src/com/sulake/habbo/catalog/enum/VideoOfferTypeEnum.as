package com.sulake.habbo.catalog.enum
{
   public class VideoOfferTypeEnum
   {
      
      public static const CREDIT:VideoOfferTypeEnum = new VideoOfferTypeEnum(0);
      
      public static const SNOWWAR:VideoOfferTypeEnum = new VideoOfferTypeEnum(1);
      
      private var _SafeStr_4717:int = 0;
      
      public function VideoOfferTypeEnum(param1:int)
      {
         super();
         _SafeStr_4717 = param1;
      }
      
      public function get value() : int
      {
         return _SafeStr_4717;
      }
      
      public function equals(param1:VideoOfferTypeEnum) : Boolean
      {
         return param1 && param1._SafeStr_4717 == _SafeStr_4717;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4717 = "_-ie"
 */
