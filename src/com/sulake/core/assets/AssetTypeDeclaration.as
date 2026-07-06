package com.sulake.core.assets
{
   public class AssetTypeDeclaration
   {
      
      private var _SafeStr_9141:String;
      
      private var _SafeStr_9309:Class;
      
      private var _SafeStr_9708:Class;
      
      private var _fileTypes:Array;
      
      public function AssetTypeDeclaration(param1:String, param2:Class, param3:Class = null, ... rest)
      {
         super();
         _SafeStr_9141 = param1;
         _SafeStr_9309 = param2;
         _SafeStr_9708 = param3;
         if(rest == null)
         {
            _fileTypes = [];
         }
         else
         {
            _fileTypes = rest;
         }
      }
      
      public function get mimeType() : String
      {
         return _SafeStr_9141;
      }
      
      public function get assetClass() : Class
      {
         return _SafeStr_9309;
      }
      
      public function get loaderClass() : Class
      {
         return _SafeStr_9708;
      }
      
      public function get fileTypes() : Array
      {
         return _fileTypes;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_9141 = "_-dm"
 * @identifier _SafeStr_9309 = "_-X2e"
 * @identifier _SafeStr_9708 = "_-D23"
 */
