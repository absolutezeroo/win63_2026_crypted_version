package _SafePkg_2901
{
   [SecureSWF(rename="false")]
   public class JsonTextureColumnData
   {
      
      private var _assetNames:Array = [];
      
      public function JsonTextureColumnData()
      {
         super();
      }
      
      public function addAssetName(param1:String) : void
      {
         _assetNames.push(param1);
      }
      
      public function get assetNames() : Array
      {
         return _assetNames;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafePkg_2901 = "_-jO"
 */
