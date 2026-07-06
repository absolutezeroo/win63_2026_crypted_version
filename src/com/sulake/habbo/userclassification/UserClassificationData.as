package com.sulake.habbo.userclassification
{
   public class UserClassificationData
   {
      
      public static var _SafeStr_11498:uint = 1;
      
      public static var NEW_USER_CLASSIFICATION:uint = 2;
      
      public static var _SafeStr_11577:uint = 3;
      
      public static var PAYING_USER_CLASSIFICATION:uint = 4;
      
      private var _SafeStr_5971:int;
      
      private var _username:String;
      
      private var _SafeStr_8501:String;
      
      public function UserClassificationData(param1:int, param2:String, param3:String)
      {
         super();
         _SafeStr_5971 = param1;
         _username = param2;
         _SafeStr_8501 = param3;
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function get username() : String
      {
         return _username;
      }
      
      public function get classType() : String
      {
         return _SafeStr_8501;
      }
      
      public function toString() : String
      {
         return "[" + _SafeStr_5971 + ", " + _username + "] [" + _SafeStr_8501 + "]";
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_8501 = "_-u1u"
 * @identifier _SafeStr_11498 = "_-Pr"
 * @identifier _SafeStr_11577 = "_-N1O"
 */
