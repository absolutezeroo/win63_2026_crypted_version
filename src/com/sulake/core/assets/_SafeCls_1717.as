package com.sulake.core.assets
{
   import com.sulake.core._SafeCls_48;
   import com.sulake.core.runtime._SafeCls_64;
   
   public class _SafeCls_1717 implements _SafeCls_64
   {
      
      private var _SafeStr_5438:Vector.<ILazyAsset> = new Vector.<ILazyAsset>();
      
      private var _SafeStr_5444:Boolean = false;
      
      private var _disposed:Boolean = false;
      
      public function _SafeCls_1717()
      {
         super();
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _SafeCls_48.instance.removeUpdateReceiver(this);
            _SafeStr_5438 = null;
            _SafeStr_5444 = false;
            _disposed = true;
         }
      }
      
      public function push(param1:ILazyAsset) : void
      {
         if(param1)
         {
            _SafeStr_5438.push(param1);
            if(!_SafeStr_5444)
            {
               _SafeCls_48.instance.registerUpdateReceiver(this,2);
               _SafeStr_5444 = true;
            }
         }
      }
      
      public function flush() : void
      {
         for each(var _loc1_ in _SafeStr_5438)
         {
            if(!_loc1_.disposed)
            {
               _loc1_.prepareLazyContent();
            }
         }
         _SafeStr_5438 = new Vector.<ILazyAsset>();
         if(_SafeStr_5444)
         {
            _SafeCls_48.instance.removeUpdateReceiver(this);
            _SafeStr_5444 = false;
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:ILazyAsset = _SafeStr_5438.shift();
         if(!_loc2_)
         {
            if(_SafeStr_5444)
            {
               _SafeCls_48.instance.removeUpdateReceiver(this);
               _SafeStr_5444 = false;
            }
         }
         else if(!_loc2_.disposed)
         {
            _loc2_.prepareLazyContent();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1717 = "_-F1E"
 * @identifier _SafeStr_5438 = "_-Iy"
 * @identifier _SafeStr_5444 = "_-62Y"
 */
