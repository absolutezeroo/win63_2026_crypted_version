package com.sulake.core.assets
{
   import com.sulake.core.assets.loaders._SafeCls_1896;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime.events.EventDispatcherWrapper;
   
   public class AssetLoaderStruct extends EventDispatcherWrapper implements _SafeCls_47
   {
      
      private var _SafeStr_6157:_SafeCls_1896;
      
      private var _assetName:String;
      
      public function AssetLoaderStruct(param1:String, param2:_SafeCls_1896)
      {
         super();
         _assetName = param1;
         _SafeStr_6157 = param2;
      }
      
      public function get assetName() : String
      {
         return _assetName;
      }
      
      public function get assetLoader() : _SafeCls_1896
      {
         return _SafeStr_6157;
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_6157 != null)
            {
               if(!_SafeStr_6157.disposed)
               {
                  _SafeStr_6157.dispose();
                  _SafeStr_6157 = null;
               }
            }
            super.dispose();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1896 = "_-r1B"
 * @identifier _SafeStr_6157 = "_-J0"
 */
