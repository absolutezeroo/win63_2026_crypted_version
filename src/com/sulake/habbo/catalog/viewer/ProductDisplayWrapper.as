package com.sulake.habbo.catalog.viewer
{
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public class ProductDisplayWrapper implements IProductDisplayInfo
   {
      
      private var _SafeStr_7822:_SafeCls_1970;
      
      public function ProductDisplayWrapper(param1:_SafeCls_1970)
      {
         super();
         _SafeStr_7822 = param1;
      }
      
      public static function isSupported(param1:String) : Boolean
      {
         return param1 == "chat_style" || param1 == "r";
      }
      
      public function get productTypeId() : int
      {
         switch(_SafeStr_7822.productType)
         {
            case "chat_style":
               return 9;
            case "r":
               return 6;
            default:
               return 0;
         }
      }
      
      public function get itemTypeId() : String
      {
         return _SafeStr_7822.extraParam;
      }
      
      public function get petFigureString() : String
      {
         return "";
      }
      
      public function get botFigureString() : String
      {
         return _SafeStr_7822.extraParam;
      }
      
      public function get figureSetIds() : Vector.<int>
      {
         return undefined;
      }
      
      public function get extraData() : String
      {
         return "";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1970 = "_-YI"
 * @identifier _SafeStr_7822 = "_-R24"
 */
