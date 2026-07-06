package com.sulake.habbo.advertisement
{
   public class AdImageRequest
   {
      
      private var _SafeStr_6722:int;
      
      private var _SafeStr_4841:int;
      
      private var _SafeStr_8829:int;
      
      private var _SafeStr_9195:String;
      
      private var _SafeStr_9787:String;
      
      public function AdImageRequest(param1:int, param2:String = null, param3:String = null, param4:int = -1, param5:int = -1)
      {
         super();
         _SafeStr_6722 = param1;
         _SafeStr_4841 = param4;
         _SafeStr_8829 = param5;
         _SafeStr_9195 = param2;
         _SafeStr_9787 = param3;
      }
      
      public function get roomId() : int
      {
         return _SafeStr_6722;
      }
      
      public function get objectId() : int
      {
         return _SafeStr_4841;
      }
      
      public function get objectCategory() : int
      {
         return _SafeStr_8829;
      }
      
      public function get imageURL() : String
      {
         return _SafeStr_9195;
      }
      
      public function get clickURL() : String
      {
         return _SafeStr_9787;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4841 = "_-jU"
 * @identifier _SafeStr_6722 = "_-eY"
 * @identifier _SafeStr_8829 = "_-r1z"
 * @identifier _SafeStr_9195 = "_-h1Z"
 * @identifier _SafeStr_9787 = "_-22k"
 */
