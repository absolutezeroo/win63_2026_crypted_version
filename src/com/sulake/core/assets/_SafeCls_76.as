package com.sulake.core.assets
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.utils._SafeCls_91;
   import flash.net.URLRequest;
   
   public interface _SafeCls_76 extends _SafeCls_47
   {
      
      function get url() : String;
      
      function get name() : String;
      
      function get isReady() : Boolean;
      
      function get numAssets() : uint;
      
      function get manifest() : XML;
      
      function get nameArray() : Array;
      
      function loadFromFile(param1:_SafeCls_91, param2:Boolean = true) : void;
      
      function loadFromResource(param1:XML, param2:Class) : Boolean;
      
      function unload() : void;
      
      function loadAssetFromFile(param1:String, param2:URLRequest, param3:String = null, param4:int = -1) : AssetLoaderStruct;
      
      function getAssetByName(param1:String) : _SafeCls_1742;
      
      function getAssetByContent(param1:Object) : _SafeCls_1742;
      
      function getAssetByIndex(param1:uint) : _SafeCls_1742;
      
      function getAssetIndex(param1:_SafeCls_1742) : int;
      
      function hasAsset(param1:String) : Boolean;
      
      function setAsset(param1:String, param2:_SafeCls_1742, param3:Boolean = true) : Boolean;
      
      function createAsset(param1:String, param2:AssetTypeDeclaration) : _SafeCls_1742;
      
      function removeAsset(param1:_SafeCls_1742) : _SafeCls_1742;
      
      function registerAssetTypeDeclaration(param1:AssetTypeDeclaration, param2:Boolean = true) : Boolean;
      
      function getAssetTypeDeclarationByMimeType(param1:String, param2:Boolean = true) : AssetTypeDeclaration;
      
      function getAssetTypeDeclarationByClass(param1:Class, param2:Boolean = true) : AssetTypeDeclaration;
      
      function getAssetTypeDeclarationByFileName(param1:String, param2:Boolean = true) : AssetTypeDeclaration;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_91 = "_-x16"
 * @identifier _SafeCls_1742 = "_-L2R"
 */
