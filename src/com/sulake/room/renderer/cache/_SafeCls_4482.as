package com.sulake.room.renderer.cache
{
   import com.sulake.room.renderer.utils._SafeCls_4195;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_4482
   {
      
      private var _bitmapData:_SafeCls_4195 = null;
      
      private var _name:String = "";
      
      private var _SafeStr_5346:int = 0;
      
      public function _SafeCls_4482(param1:_SafeCls_4195, param2:String)
      {
         super();
         _bitmapData = param1;
         _name = param2;
         if(param1 != null)
         {
            param1.addReference();
            _SafeStr_5346 = _bitmapData.width * _bitmapData.height * 4;
         }
      }
      
      public function get bitmapData() : _SafeCls_4195
      {
         return _bitmapData;
      }
      
      public function get memUsage() : int
      {
         return _SafeStr_5346;
      }
      
      public function get useCount() : int
      {
         if(_bitmapData == null)
         {
            return 0;
         }
         return _bitmapData.referenceCount;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function set bitmapData(param1:_SafeCls_4195) : void
      {
         if(_bitmapData == param1)
         {
            return;
         }
         if(_bitmapData != null)
         {
            _bitmapData.dispose();
         }
         _bitmapData = param1;
         if(_bitmapData != null)
         {
            _bitmapData.addReference();
            _SafeStr_5346 = _bitmapData.width * _bitmapData.height * 4;
         }
         else
         {
            _SafeStr_5346 = 0;
         }
      }
      
      public function dispose() : void
      {
         if(_bitmapData != null)
         {
            _bitmapData.dispose();
            _bitmapData = null;
         }
         _SafeStr_5346 = 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4195 = "_-s15"
 * @identifier _SafeCls_4482 = "_-D1t"
 * @identifier _SafeStr_5346 = "_-Ne"
 */
