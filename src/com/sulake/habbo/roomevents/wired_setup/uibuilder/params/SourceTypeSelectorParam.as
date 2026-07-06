package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   import com.sulake.habbo.roomevents.wired_setup.inputsources._SafeCls_2977;
   
   public class SourceTypeSelectorParam
   {
      
      private var _SafeStr_8282:Array;
      
      private var _SafeStr_9217:int;
      
      private var _SafeStr_4791:_SafeCls_2977;
      
      public function SourceTypeSelectorParam(param1:Array, param2:_SafeCls_2977, param3:int = 0)
      {
         super();
         _SafeStr_8282 = param1;
         _SafeStr_9217 = param3;
         _SafeStr_4791 = param2;
      }
      
      public function get ids() : Array
      {
         return _SafeStr_8282;
      }
      
      public function get currentSelection() : int
      {
         return _SafeStr_9217;
      }
      
      public function get listener() : _SafeCls_2977
      {
         return _SafeStr_4791;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_2977 = "_-11A"
 * @identifier _SafeStr_4791 = "_-E21"
 * @identifier _SafeStr_8282 = "_-wK"
 * @identifier _SafeStr_9217 = "_-x9"
 */
