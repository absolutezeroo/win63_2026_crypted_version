package com.sulake.habbo.ui.widget.infostand
{
   import flash.utils.Dictionary;
   
   public class CommandConfiguration
   {
      
      private var _SafeStr_9941:Array;
      
      private var _SafeStr_7263:Dictionary;
      
      public function CommandConfiguration(param1:Array, param2:Array)
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         _SafeStr_7263 = new Dictionary();
         super();
         _SafeStr_9941 = param1;
         while(_loc3_ < param2.length)
         {
            _loc4_ = int(param2[_loc3_]);
            _SafeStr_7263[_loc4_] = true;
            _loc3_++;
         }
      }
      
      public function get allCommandIds() : Array
      {
         return _SafeStr_9941;
      }
      
      public function isEnabled(param1:int) : Boolean
      {
         return _SafeStr_7263[param1] != null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_7263 = "_-GC"
 * @identifier _SafeStr_9941 = "_-90"
 */
