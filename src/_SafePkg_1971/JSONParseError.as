package _SafePkg_1971
{
   public class JSONParseError extends Error
   {
      
      private var _SafeStr_5184:int;
      
      private var _text:String;
      
      public function JSONParseError(param1:String = "", param2:int = 0, param3:String = "")
      {
         super(param1);
         name = "JSONParseError";
         _SafeStr_5184 = param2;
         _text = param3;
      }
      
      public function get location() : int
      {
         return _SafeStr_5184;
      }
      
      public function get text() : String
      {
         return _text;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_1971 = "_-31o"
 * @identifier _SafeStr_5184 = "_-KX"
 */
