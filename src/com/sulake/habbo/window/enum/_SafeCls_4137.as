package com.sulake.habbo.window.enum
{
   public class _SafeCls_4137
   {
      
      public static const _SafeStr_11214:String = "up, left";
      
      public static const UP_CENTER:String = "up, center";
      
      public static const UP_RIGHT:String = "up, right";
      
      public static const DOWN_LEFT:String = "down, left";
      
      public static const DOWN_CENTER:String = "down, center";
      
      public static const DOWN_RIGHT:String = "down, right";
      
      public static const _SafeStr_10597:String = "left, top";
      
      public static const _SafeStr_11635:String = "left, middle";
      
      public static const LEFT_BOTTOM:String = "left, bottom";
      
      public static const _SafeStr_10657:String = "right, top";
      
      public static const _SafeStr_11608:String = "right, middle";
      
      public static const RIGHT_BOTTOM:String = "right, bottom";
      
      public static const _SafeStr_10286:String = "up";
      
      public static const DOWN:String = "down";
      
      public static const _SafeStr_10087:String = "left";
      
      public static const RIGHT:String = "right";
      
      public static const _SafeStr_11588:String = "minimum";
      
      public static const _SafeStr_11119:String = "middle";
      
      public static const MAXIMUM:String = "maximum";
      
      public static const ALL:Array = ["up, left","up, center","up, right","down, left","down, center","down, right","left, top","left, middle","left, bottom","right, top","right, middle","right, bottom"];
      
      public function _SafeCls_4137()
      {
         super();
      }
      
      public static function directionFromPivot(param1:String) : String
      {
         return param1.substr(0,param1.indexOf(","));
      }
      
      public static function positionFromPivot(param1:String) : String
      {
         switch(param1)
         {
            case "up, left":
            case "down, left":
            case "left, top":
            case "right, top":
               return "minimum";
            case "up, right":
            case "down, right":
            case "left, bottom":
            case "right, bottom":
               return "maximum";
            default:
               return "middle";
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4137 = "_-m1r"
 * @identifier _SafeStr_10087 = "_-jc"
 * @identifier _SafeStr_10286 = "_-c1X"
 * @identifier _SafeStr_10597 = "_-8x"
 * @identifier _SafeStr_10657 = "_-v10"
 * @identifier _SafeStr_11119 = "_-vC"
 * @identifier _SafeStr_11214 = "_-B1b"
 * @identifier _SafeStr_11588 = "_-72v"
 * @identifier _SafeStr_11608 = "_-B2W"
 * @identifier _SafeStr_11635 = "_-211"
 */
