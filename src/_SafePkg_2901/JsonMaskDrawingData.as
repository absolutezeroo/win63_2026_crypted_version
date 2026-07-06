package _SafePkg_2901
{
   [SecureSWF(rename="false")]
   public class JsonMaskDrawingData
   {
      
      private var _name:String;
      
      private var _SafeStr_5184:JsonPoint;
      
      private var _flipH:Boolean;
      
      private var _flipV:Boolean;
      
      public function JsonMaskDrawingData(param1:String, param2:JsonPoint, param3:Boolean, param4:Boolean)
      {
         super();
         this._name = param1;
         this._SafeStr_5184 = param2;
         this._flipH = param3;
         this._flipV = param4;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get location() : JsonPoint
      {
         return _SafeStr_5184;
      }
      
      public function get flipH() : Boolean
      {
         return _flipH;
      }
      
      public function get flipV() : Boolean
      {
         return _flipV;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2901 = "_-jO"
 * @identifier _SafeStr_5184 = "_-KX"
 */
