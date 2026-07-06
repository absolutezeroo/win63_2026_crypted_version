package _SafePkg_2643
{
   [SecureSWF(rename="true")]
   public class _SafeCls_2642
   {
      
      private var _code:String;
      
      private var _SafeStr_9289:Boolean = false;
      
      private var _SafeStr_9499:String = "";
      
      public function _SafeCls_2642()
      {
         super();
      }
      
      public function get code() : String
      {
         return _code;
      }
      
      public function set code(param1:String) : void
      {
         _code = param1;
      }
      
      public function get isAllowed() : Boolean
      {
         return _SafeStr_9289;
      }
      
      public function set isAllowed(param1:Boolean) : void
      {
         _SafeStr_9289 = param1;
      }
      
      public function get errorMessage() : String
      {
         return _SafeStr_9499;
      }
      
      public function set errorMessage(param1:String) : void
      {
         _SafeStr_9499 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2642 = "_-Rt"
 * @identifier _SafePkg_2643 = "_-32t"
 * @identifier _SafeStr_9289 = "_-KK"
 * @identifier _SafeStr_9499 = "_-F20"
 */
