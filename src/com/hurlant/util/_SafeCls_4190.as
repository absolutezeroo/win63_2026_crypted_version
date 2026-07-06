package com.hurlant.util
{
   import flash.system.System;
   
   public class _SafeCls_4190
   {
      
      public function _SafeCls_4190()
      {
         super();
      }
      
      public static function gc() : void
      {
         System.pauseForGCIfCollectionImminent();
      }
      
      public static function get used() : uint
      {
         return System.totalMemory;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_4190 = "_-P2"
 */
