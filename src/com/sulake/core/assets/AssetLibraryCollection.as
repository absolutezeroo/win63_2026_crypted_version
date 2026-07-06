package com.sulake.core.assets
{
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   import com.sulake.core.utils._SafeCls_78;
   import com.sulake.core.utils._SafeCls_91;
   import flash.events.Event;
   import flash.net.URLRequest;
   import flash.system.ApplicationDomain;
   import flash.system.LoaderContext;
   
   public class AssetLibraryCollection extends EventDispatcherWrapper implements _SafeCls_76
   {
      
      protected var _assetLibraries:Vector.<_SafeCls_76>;
      
      protected var _SafeStr_5679:Array;
      
      protected var _SafeStr_6624:LoaderContext;
      
      protected var _SafeStr_6045:AssetLibrary;
      
      protected var _SafeStr_5159:XML;
      
      protected var _name:String;
      
      private var _SafeStr_5069:uint = 0;
      
      public function AssetLibraryCollection(param1:String)
      {
         super();
         _name = param1;
         _SafeStr_5159 = null;
         _assetLibraries = new Vector.<_SafeCls_76>();
         _SafeStr_5679 = [];
         _SafeStr_6624 = new LoaderContext(false,ApplicationDomain.currentDomain,null);
      }
      
      public function get url() : String
      {
         return "";
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get isReady() : Boolean
      {
         return _SafeStr_5679.length == 0;
      }
      
      public function get numAssets() : uint
      {
         return getNumAssets();
      }
      
      public function get nameArray() : Array
      {
         return getAssetNameArray();
      }
      
      public function get manifest() : XML
      {
         return _SafeStr_5159 ? _SafeStr_5159 : (_SafeStr_5159 = new XML());
      }
      
      public function get loaderContext() : LoaderContext
      {
         return _SafeStr_6624;
      }
      
      public function set loaderContext(param1:LoaderContext) : void
      {
         _SafeStr_6624 = param1;
      }
      
      private function get binLibrary() : _SafeCls_76
      {
         if(!_SafeStr_6045)
         {
            _SafeStr_6045 = new AssetLibrary("bin");
            _assetLibraries.splice(0,0,_SafeStr_6045);
         }
         return _SafeStr_6045;
      }
      
      public function loadFromFile(param1:_SafeCls_91, param2:Boolean = false) : void
      {
         if(loaderContext == null)
         {
            loaderContext = _SafeStr_6624;
         }
         var _loc3_:_SafeCls_76 = new AssetLibrary("lib-" + _SafeStr_5069++);
         _SafeStr_5679.push(_loc3_);
         _loc3_.loadFromFile(param1,param2);
         param1.addEventListener("LIBRARY_LOADER_EVENT_COMPLETE",loadEventHandler);
         param1.addEventListener("LIBRARY_LOADER_EVENT_ERROR",loadEventHandler);
         param1.addEventListener("LIBRARY_LOADER_EVENT_PROGRESS",loadEventHandler);
      }
      
      public function loadFromResource(param1:XML, param2:Class) : Boolean
      {
         return binLibrary.loadFromResource(param1,param2);
      }
      
      public function unload() : void
      {
         while(_SafeStr_5679.length > 0)
         {
            (_SafeStr_5679.pop() as _SafeCls_76).dispose();
         }
         while(_assetLibraries.length > 0)
         {
            (_assetLibraries.pop() as _SafeCls_76).dispose();
         }
      }
      
      override public function dispose() : void
      {
         var _loc2_:* = 0;
         var _loc1_:_SafeCls_76 = null;
         var _loc3_:* = 0;
         if(!disposed)
         {
            super.dispose();
            _loc2_ = _assetLibraries.length;
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc1_ = _assetLibraries.pop();
               _loc1_.dispose();
               _loc3_++;
            }
            _SafeStr_6045 = null;
         }
      }
      
      private function loadEventHandler(param1:_SafeCls_78) : void
      {
         var _loc3_:_SafeCls_91 = null;
         var _loc2_:_SafeCls_76 = null;
         var _loc4_:* = 0;
         if(param1.type == "LIBRARY_LOADER_EVENT_COMPLETE")
         {
            _loc3_ = param1.target as _SafeCls_91;
            _loc4_ = 0;
            while(_loc4_ < _SafeStr_5679.length)
            {
               _loc2_ = _SafeStr_5679[_loc4_] as _SafeCls_76;
               if(_loc2_.url == _loc3_.url)
               {
                  _SafeStr_5679.splice(_loc4_,1);
                  break;
               }
               _loc4_++;
            }
            _assetLibraries.push(_loc2_);
            _loc3_.removeEventListener("LIBRARY_LOADER_EVENT_COMPLETE",loadEventHandler);
            _loc3_.removeEventListener("LIBRARY_LOADER_EVENT_ERROR",loadEventHandler);
            _loc3_.removeEventListener("LIBRARY_LOADER_EVENT_PROGRESS",loadEventHandler);
            if(_SafeStr_5679.length == 0)
            {
               dispatchEvent(new Event("AssetLibraryLoaded"));
            }
         }
      }
      
      public function hasAssetLibrary(param1:String) : Boolean
      {
         for each(var _loc2_ in _assetLibraries)
         {
            if(_loc2_.name == param1)
            {
               return true;
            }
         }
         return false;
      }
      
      public function getAssetLibraryByName(param1:String) : _SafeCls_76
      {
         for each(var _loc2_ in _assetLibraries)
         {
            if(_loc2_.name == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getAssetLibraryByUrl(param1:String) : _SafeCls_76
      {
         for each(var _loc2_ in _assetLibraries)
         {
            if(_loc2_.url == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getAssetLibraryByPartialUrl(param1:String) : _SafeCls_76
      {
         for each(var _loc2_ in _assetLibraries)
         {
            if(_loc2_.url && _loc2_.url.indexOf(param1) !== -1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function addAssetLibrary(param1:_SafeCls_76) : void
      {
         if(_assetLibraries.indexOf(param1) == -1)
         {
            _assetLibraries.push(param1);
         }
      }
      
      public function removeAssetLibrary(param1:_SafeCls_76) : void
      {
         var _loc2_:int = _assetLibraries.indexOf(param1);
         if(_loc2_ >= 0)
         {
            _assetLibraries.splice(_loc2_,1);
         }
      }
      
      public function addOrReplaceAssetLibrary(param1:_SafeCls_76) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_76 = null;
         _loc3_ = 0;
         while(_loc3_ < _assetLibraries.length)
         {
            _loc2_ = _assetLibraries[_loc3_];
            if(_loc2_.name == param1.name)
            {
               _assetLibraries[_loc3_] = param1;
               return;
            }
            _loc3_++;
         }
         _assetLibraries.push(param1);
      }
      
      public function loadAssetFromFile(param1:String, param2:URLRequest, param3:String = null, param4:int = -1) : AssetLoaderStruct
      {
         return binLibrary.loadAssetFromFile(param1,param2,param3,param4);
      }
      
      public function getAssetByName(param1:String) : _SafeCls_1742
      {
         var _loc3_:_SafeCls_1742 = null;
         for each(var _loc2_ in _assetLibraries)
         {
            _loc3_ = _loc2_.getAssetByName(param1);
            if(_loc3_ != null)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function getAssetsByName(param1:String) : Array
      {
         var _loc4_:_SafeCls_1742 = null;
         var _loc2_:Array = [];
         for each(var _loc3_ in _assetLibraries)
         {
            _loc4_ = _loc3_.getAssetByName(param1);
            if(_loc4_ != null)
            {
               _loc2_.push(_loc4_);
            }
         }
         return _loc2_;
      }
      
      public function getAssetByContent(param1:Object) : _SafeCls_1742
      {
         var _loc3_:_SafeCls_1742 = null;
         for each(var _loc2_ in _assetLibraries)
         {
            _loc3_ = _loc2_.getAssetByContent(param1);
            if(_loc3_ != null)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function getAssetByIndex(param1:uint) : _SafeCls_1742
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         for each(var _loc4_ in _assetLibraries)
         {
            _loc2_ += _loc4_.numAssets;
            if(_loc2_ <= param1)
            {
               return _loc4_.getAssetByIndex(param1 - _loc3_);
            }
            _loc3_ = _loc2_;
         }
         return null;
      }
      
      public function getAssetIndex(param1:_SafeCls_1742) : int
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         for each(var _loc3_ in _assetLibraries)
         {
            _loc4_ = _loc3_.getAssetIndex(param1);
            if(_loc4_ != -1)
            {
               return _loc2_ + _loc4_;
            }
            _loc2_ += _loc3_.numAssets;
         }
         return -1;
      }
      
      public function hasAsset(param1:String) : Boolean
      {
         for each(var _loc2_ in _assetLibraries)
         {
            if(_loc2_.hasAsset(param1))
            {
               return true;
            }
         }
         return false;
      }
      
      public function setAsset(param1:String, param2:_SafeCls_1742, param3:Boolean = true) : Boolean
      {
         return binLibrary.setAsset(param1,param2,param3);
      }
      
      public function createAsset(param1:String, param2:AssetTypeDeclaration) : _SafeCls_1742
      {
         return binLibrary.createAsset(param1,param2);
      }
      
      public function removeAsset(param1:_SafeCls_1742) : _SafeCls_1742
      {
         for each(var _loc2_ in _assetLibraries)
         {
            if(_loc2_.removeAsset(param1) == param1)
            {
               return param1;
            }
         }
         return null;
      }
      
      public function registerAssetTypeDeclaration(param1:AssetTypeDeclaration, param2:Boolean = true) : Boolean
      {
         return binLibrary.registerAssetTypeDeclaration(param1,param2);
      }
      
      public function getAssetTypeDeclarationByMimeType(param1:String, param2:Boolean = true) : AssetTypeDeclaration
      {
         var _loc3_:AssetTypeDeclaration = null;
         if(param2)
         {
            return binLibrary.getAssetTypeDeclarationByMimeType(param1,true);
         }
         for each(var _loc4_ in _assetLibraries)
         {
            _loc3_ = _loc4_.getAssetTypeDeclarationByMimeType(param1,false);
            if(_loc3_ != null)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function getAssetTypeDeclarationByClass(param1:Class, param2:Boolean = true) : AssetTypeDeclaration
      {
         var _loc3_:AssetTypeDeclaration = null;
         if(param2)
         {
            return binLibrary.getAssetTypeDeclarationByClass(param1,true);
         }
         for each(var _loc4_ in _assetLibraries)
         {
            _loc3_ = _loc4_.getAssetTypeDeclarationByClass(param1,false);
            if(_loc3_ != null)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      public function getAssetTypeDeclarationByFileName(param1:String, param2:Boolean = true) : AssetTypeDeclaration
      {
         var _loc3_:AssetTypeDeclaration = null;
         if(param2)
         {
            return binLibrary.getAssetTypeDeclarationByFileName(param1,true);
         }
         for each(var _loc4_ in _assetLibraries)
         {
            _loc3_ = _loc4_.getAssetTypeDeclarationByFileName(param1,false);
            if(_loc3_ != null)
            {
               return _loc3_;
            }
         }
         return null;
      }
      
      private function getNumAssets() : uint
      {
         var _loc1_:uint = 0;
         for each(var _loc2_ in _assetLibraries)
         {
            _loc1_ += _loc2_.numAssets;
         }
         return _loc1_;
      }
      
      private function getAssetNameArray() : Array
      {
         var _loc2_:Array = [];
         for each(var _loc1_ in _assetLibraries)
         {
            _loc2_ = _loc2_.concat(_loc1_.nameArray);
         }
         return _loc2_;
      }
      
      public function getManifests() : Array
      {
         var _loc2_:Array = [];
         for each(var _loc1_ in _assetLibraries)
         {
            _loc2_.push(_loc1_.manifest);
         }
         return _loc2_;
      }
      
      private function buildManifest() : XML
      {
         var _loc3_:XML = <manifest><library></library></manifest>;
         var _loc1_:XMLList = _loc3_.child("library");
         if(_SafeStr_6045)
         {
            applyManifestNodes(_loc1_,_SafeStr_6045);
         }
         for each(var _loc2_ in _assetLibraries)
         {
            applyManifestNodes(_loc1_,_loc2_);
         }
         return _loc3_;
      }
      
      private function applyManifestNodes(param1:XMLList, param2:_SafeCls_76) : void
      {
         var _loc3_:XML = null;
         var _loc4_:XMLList = null;
         var _loc5_:XMLList = param2.manifest.library.children();
         for each(var _loc6_ in _loc5_)
         {
            _loc3_ = param1.child(_loc6_.name())[0];
            if(!_loc3_)
            {
               param1.appendChild(new XML("<" + _loc6_.name() + "/>"));
               _loc3_ = param1.child(_loc6_.name())[0];
            }
            _loc4_ = _loc6_.children();
            for each(var _loc7_ in _loc4_)
            {
               _loc3_.appendChild(_loc7_);
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_78 = "_-kK"
 * @identifier _SafeCls_91 = "_-x16"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeStr_5069 = "_-bp"
 * @identifier _SafeStr_5159 = "_-qN"
 * @identifier _SafeStr_5679 = "_-N2y"
 * @identifier _SafeStr_6045 = "_-f1F"
 * @identifier _SafeStr_6624 = "_-s1X"
 */
