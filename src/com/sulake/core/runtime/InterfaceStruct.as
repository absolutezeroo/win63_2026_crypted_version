package com.sulake.core.runtime
{
   import flash.utils.getQualifiedClassName;
   
   internal final class InterfaceStruct implements _SafeCls_47
   {
      
      private var _SafeStr_7359:IID;
      
      private var _iis:String;
      
      private var _SafeStr_4616:IUnknown;
      
      private var _references:uint;
      
      public function InterfaceStruct(param1:IID, param2:IUnknown)
      {
         super();
         _SafeStr_7359 = param1;
         _iis = getQualifiedClassName(_SafeStr_7359);
         _SafeStr_4616 = param2;
         _references = 0;
      }
      
      public function get iid() : IID
      {
         return _SafeStr_7359;
      }
      
      public function get iis() : String
      {
         return _iis;
      }
      
      public function get unknown() : IUnknown
      {
         return _SafeStr_4616;
      }
      
      public function get references() : uint
      {
         return _references;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4616 == null;
      }
      
      public function dispose() : void
      {
         _SafeStr_7359 = null;
         _iis = null;
         _SafeStr_4616 = null;
         _references = 0;
      }
      
      public function reserve() : uint
      {
         return ++_references;
      }
      
      public function release() : uint
      {
         return references > 0 ? --_references : 0;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4616 = "_-X25"
 * @identifier _SafeStr_7359 = "_-si"
 */
