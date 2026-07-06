package com.sulake.habbo.catalog.navigation
{
   public class RequestedPage
   {
      
      public static const REQUEST_TYPE_NONE:int = 0;
      
      public static const REQUEST_TYPE_ID:int = 1;
      
      public static const REQUEST_TYPE_NAME:int = 2;
      
      private var _SafeStr_6147:int;
      
      private var _SafeStr_7451:int;
      
      private var _SafeStr_8110:int;
      
      private var _requestName:String;
      
      public function RequestedPage()
      {
         super();
         _SafeStr_6147 = 0;
      }
      
      public function set requestById(param1:int) : void
      {
         _SafeStr_6147 = 1;
         _SafeStr_7451 = param1;
      }
      
      public function set requestByName(param1:String) : void
      {
         _SafeStr_6147 = 2;
         _requestName = param1;
      }
      
      public function resetRequest() : void
      {
         _SafeStr_6147 = 0;
         _SafeStr_8110 = -1;
      }
      
      public function get requestType() : int
      {
         return _SafeStr_6147;
      }
      
      public function get requestId() : int
      {
         return _SafeStr_7451;
      }
      
      public function get requestedOfferId() : int
      {
         return _SafeStr_8110;
      }
      
      public function set requestedOfferId(param1:int) : void
      {
         _SafeStr_8110 = param1;
      }
      
      public function get requestName() : String
      {
         return _requestName;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_6147 = "_-VJ"
 * @identifier _SafeStr_7451 = "_-uW"
 * @identifier _SafeStr_8110 = "_-u1l"
 */
