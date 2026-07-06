package com.sulake.habbo.catalog.purse
{
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.utils._SafeCls_481;
   
   public class _SafeCls_1938
   {
      
      public static const DUCKET:int = 0;
      
      public static const _SafeStr_10950:int = 3;
      
      public static const _SafeStr_10863:int = 5;
      
      public static const CREDITS:int = 7;
      
      public static const SEASONAL_1:int = 101;
      
      public static const SEASONAL_2:int = 102;
      
      public static const SEASONAL_3:int = 103;
      
      public static const SEASONAL_4:int = 104;
      
      public static const SEASONAL_5:int = 105;
      
      public static const NO_OP_1:int = 1;
      
      public static const NO_OP_2:int = 2;
      
      public static const NO_OP_4:int = 4;
      
      public static const SILVER:int = 1000;
      
      public static const _SafeStr_10561:int = 1001;
      
      private static const _SafeStr_8489:_SafeCls_481 = createSeasonalCurrencyIconMap();
      
      public function _SafeCls_1938()
      {
         super();
      }
      
      private static function createSeasonalCurrencyIconMap() : _SafeCls_481
      {
         var _loc1_:_SafeCls_481 = new _SafeCls_481();
         _loc1_.add("snowflakes",[27,27]);
         _loc1_.add("horseshoes",[31,30]);
         _loc1_.add("nuts",[39,38]);
         _loc1_.add("stars",[45,44]);
         _loc1_.add("clouds",[46,47]);
         _loc1_.add("plain_pumpkins",[49,50]);
         _loc1_.add("seashells",[55,55]);
         _loc1_.add("flowers",[59,58]);
         _loc1_.add("candy",[61,60]);
         _loc1_.add("popsicles",[63,62]);
         _loc1_.add("golden_fishes",[65,64]);
         _loc1_.add("balloons",[67,66]);
         _loc1_.add("pumpkins",[69,68]);
         _loc1_.add("easter_eggs",[73,72]);
         _loc1_.add("truffles",[75,74]);
         _loc1_.add("blue_balloons",[77,76]);
         _loc1_.add("mushrooms",[79,78]);
         _loc1_.add("acorn",[81,80]);
         _loc1_.add("coconuts",[83,82]);
         return _loc1_;
      }
      
      public static function values() : Array
      {
         return [0,101,102,103,104,105,1,2,4];
      }
      
      public static function getIconStyleFor(param1:int, param2:_SafeCls_49, param3:Boolean, param4:Boolean = false) : int
      {
         var _loc5_:String = null;
         var _loc6_:Array = null;
         if(param1 == -1 || param1 == 7)
         {
            return param3 ? 34 : 35;
         }
         if(param1 == 0)
         {
            return param3 ? 32 : 33;
         }
         if(param1 == 3)
         {
            return param3 ? 36 : 37;
         }
         if(param1 == 5)
         {
            if(param2.getBoolean("diamonds.enabled"))
            {
               return param3 ? 41 : 42;
            }
            return param3 ? 53 : 54;
         }
         if(param1 == 1000)
         {
            return param3 ? 56 : 57;
         }
         if(param1 == 1001)
         {
            return param3 ? 70 : 71;
         }
         if(isSeasonal(param1))
         {
            _loc5_ = param2.getProperty("seasonalcurrency.id." + param1);
            if(_SafeStr_8489.hasKey(_loc5_))
            {
               _loc6_ = _SafeStr_8489.getValue(_loc5_);
               return param3 ? _loc6_[1] : _loc6_[0];
            }
         }
         var _loc7_:String = "currencyiconstyle." + (param3 ? "big" : "small") + "." + param1 + (param4 ? ".combo" : "");
         return param2.getInteger(_loc7_,0);
      }
      
      public static function isVisible(param1:int) : Boolean
      {
         if([1,2,4].indexOf(param1) != 1)
         {
            return false;
         }
         return true;
      }
      
      public static function isSeasonal(param1:int) : Boolean
      {
         return param1 >= 101 && param1 <= 105;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1938 = "_-O17"
 * @identifier _SafeStr_8489 = "_-SZ"
 * @identifier _SafeStr_10561 = "_-SV"
 * @identifier _SafeStr_10863 = "_-229"
 * @identifier _SafeStr_10950 = "_-P2m"
 */
