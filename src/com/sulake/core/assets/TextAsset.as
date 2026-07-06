package com.sulake.core.assets
{
   import flash.utils.ByteArray;
   
   public class TextAsset implements _SafeCls_1742
   {
      
      private var _disposed:Boolean = false;
      
      private var _content:String = "";
      
      private var _decl:AssetTypeDeclaration;
      
      private var _SafeStr_5520:String;
      
      public function TextAsset(param1:AssetTypeDeclaration, param2:String = null)
      {
         super();
         _decl = param1;
         _SafeStr_5520 = param2;
      }
      
      public function get url() : String
      {
         return _SafeStr_5520;
      }
      
      public function get content() : Object
      {
         return _content;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get declaration() : AssetTypeDeclaration
      {
         return _decl;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            _content = null;
            _decl = null;
            _SafeStr_5520 = null;
         }
      }
      
      public function setUnknownContent(param1:Object) : void
      {
         var _loc2_:ByteArray = null;
         if(param1 is String)
         {
            _content = param1 as String;
            return;
         }
         if(param1 is Class)
         {
            _loc2_ = new (param1 as Class)() as ByteArray;
            _content = _loc2_.readUTFBytes(_loc2_.length);
            return;
         }
         if(param1 is ByteArray)
         {
            _loc2_ = param1 as ByteArray;
            _content = _loc2_.readUTFBytes(_loc2_.length);
            return;
         }
         if(param1 is TextAsset)
         {
            _content = TextAsset(param1)._content;
            return;
         }
         _content = param1 ? param1.toString() : "";
      }
      
      public function setFromOtherAsset(param1:_SafeCls_1742) : void
      {
         if(param1 is TextAsset)
         {
            _content = TextAsset(param1)._content;
            return;
         }
         throw Error("Provided asset is not of type TextAsset!");
      }
      
      public function setParamsDesc(param1:XMLList) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeStr_5520 = "_-57"
 */
