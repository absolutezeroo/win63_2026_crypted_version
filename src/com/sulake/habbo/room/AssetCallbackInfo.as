package com.sulake.habbo.room
{
   public class AssetCallbackInfo
   {
      
      private var _SafeStr_4872:int;
      
      private var _listeners:Vector.<_SafeCls_1739>;
      
      public function AssetCallbackInfo(param1:int)
      {
         super();
         this._SafeStr_4872 = param1;
         this._listeners = new Vector.<_SafeCls_1739>();
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function get listeners() : Vector.<_SafeCls_1739>
      {
         return _listeners;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeStr_4872 = "_-fR"
 */
