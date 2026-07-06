package com.sulake.core.utils
{
   public class ErrorReportStorage
   {
      
      private static var _SafeStr_6042:_SafeCls_481 = new _SafeCls_481();
      
      private static var _SafeStr_6821:_SafeCls_481 = new _SafeCls_481();
      
      public function ErrorReportStorage()
      {
         super();
      }
      
      public static function getDebugData() : String
      {
         var _loc2_:int = 0;
         var _loc1_:String = "";
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_6821.length)
         {
            if(_loc2_ == 0)
            {
               _loc1_ = _SafeStr_6821.getWithIndex(_loc2_);
            }
            else
            {
               _loc1_ = _loc1_ + " ** " + _SafeStr_6821.getWithIndex(_loc2_);
            }
            _loc2_++;
         }
         if(_loc1_.length > 400)
         {
            _loc1_ = _loc1_.substr(_loc1_.length - 400);
         }
         return _loc1_;
      }
      
      public static function addDebugData(param1:String, param2:String) : void
      {
         _SafeStr_6821.remove(param1);
         _SafeStr_6821.add(param1,param2);
      }
      
      public static function setParameter(param1:String, param2:String) : void
      {
         _SafeStr_6042[param1] = param2;
      }
      
      public static function getParameter(param1:String) : String
      {
         return _SafeStr_6042[param1];
      }
      
      public static function getParameterNames() : Array
      {
         return _SafeStr_6042.getKeys();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_6042 = "_-ye"
 * @identifier _SafeStr_6821 = "_-vg"
 */
