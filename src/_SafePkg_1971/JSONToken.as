package _SafePkg_1971
{
   public final class JSONToken
   {
      
      internal static const token:JSONToken = new JSONToken();
      
      public var type:int;
      
      public var value:Object;
      
      public function JSONToken(param1:int = -1, param2:Object = null)
      {
         super();
         this.type = param1;
         this.value = param2;
      }
      
      internal static function create(param1:int = -1, param2:Object = null) : JSONToken
      {
         token.type = param1;
         token.value = param2;
         return token;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_1971 = "_-31o"
 */
