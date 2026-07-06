package _SafePkg_1716
{
   import com.sulake.core.communication.messages.IMessageDataWrapper;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2311
   {
      
      public static const PRODUCT_TYPE_ITEM:String = "i";
      
      public static const PRODUCT_TYPE_STUFF:String = "s";
      
      public static const PRODUCT_TYPE_EFFECT:String = "e";
      
      public static const PRODUCT_TYPE_BADGE:String = "b";
      
      public static const _SafeStr_11465:String = "cl";
      
      private var _SafeStr_4977:String;
      
      private var _SafeStr_9783:int;
      
      private var _SafeStr_5176:String;
      
      private var _SafeStr_7356:int;
      
      private var _SafeStr_8505:Boolean;
      
      private var _SafeStr_9023:int;
      
      private var _SafeStr_7907:int;
      
      public function _SafeCls_2311(param1:IMessageDataWrapper)
      {
         super();
         _SafeStr_4977 = param1.readString();
         var _loc2_:String = _SafeStr_4977;
         if("b" !== _loc2_)
         {
            _SafeStr_9783 = param1.readInteger();
            _SafeStr_5176 = param1.readString();
            _SafeStr_7356 = param1.readInteger();
            _SafeStr_8505 = param1.readBoolean();
            if(_SafeStr_8505)
            {
               _SafeStr_9023 = param1.readInteger();
               _SafeStr_7907 = param1.readInteger();
            }
         }
         else
         {
            _SafeStr_5176 = param1.readString();
            _SafeStr_7356 = 1;
         }
      }
      
      public function get productType() : String
      {
         return _SafeStr_4977;
      }
      
      public function get furniClassId() : int
      {
         return _SafeStr_9783;
      }
      
      public function get extraParam() : String
      {
         return _SafeStr_5176;
      }
      
      public function get productCount() : int
      {
         return _SafeStr_7356;
      }
      
      public function get uniqueLimitedItem() : Boolean
      {
         return _SafeStr_8505;
      }
      
      public function get uniqueLimitedItemSeriesSize() : int
      {
         return _SafeStr_9023;
      }
      
      public function get uniqueLimitedItemsLeft() : int
      {
         return _SafeStr_7907;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2311 = "_-9x"
 * @identifier _SafePkg_1716 = "_-WU"
 * @identifier _SafeStr_4977 = "_-3U"
 * @identifier _SafeStr_5176 = "_-oM"
 * @identifier _SafeStr_7356 = "_-K1N"
 * @identifier _SafeStr_7907 = "_-a2L"
 * @identifier _SafeStr_8505 = "_-JW"
 * @identifier _SafeStr_9023 = "_-L2T"
 * @identifier _SafeStr_9783 = "_-42f"
 * @identifier _SafeStr_11465 = "_-V2c"
 */
