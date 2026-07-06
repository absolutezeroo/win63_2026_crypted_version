package com.sulake.habbo.catalog.recycler
{
   import com.sulake.habbo.window.widgets.IProductDisplayInfo;
   
   public class RecycleRewardDisplayWrapper implements IProductDisplayInfo
   {
      
      private var _SafeStr_4977:String;
      
      private var _SafeStr_7671:int;
      
      public function RecycleRewardDisplayWrapper(param1:String, param2:int)
      {
         super();
         _SafeStr_4977 = param1;
         _SafeStr_7671 = param2;
      }
      
      public function get productTypeId() : int
      {
         switch(_SafeStr_4977)
         {
            case "chat_style":
               return 9;
            case "i":
               return 0;
            case "s":
               return 1;
            default:
               return -1;
         }
      }
      
      public function get itemTypeId() : String
      {
         return String(_SafeStr_7671);
      }
      
      public function get petFigureString() : String
      {
         return "";
      }
      
      public function get botFigureString() : String
      {
         return "";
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
 * @identifier _SafeStr_4977 = "_-3U"
 * @identifier _SafeStr_7671 = "_-nf"
 */
