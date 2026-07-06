package com.sulake.core.utils
{
   import com.sulake.core._SafeCls_48;
   import flash.system.System;
   import flash.utils.getTimer;
   import flash.utils.setTimeout;
   
   public class _SafeCls_309
   {
      
      private static var _softPurgeTriggerMegaBytes:uint = 300;
      
      private static var _hardPurgeTriggerMegaBytes:uint = 400;
      
      private static var _SafeStr_6254:uint = 60000;
      
      private static var _SafeStr_5444:Boolean = false;
      
      public function _SafeCls_309()
      {
         super();
      }
      
      public static function get softPurgeTriggerMegaBytes() : uint
      {
         return _softPurgeTriggerMegaBytes;
      }
      
      public static function set softPurgeTriggerMegaBytes(param1:uint) : void
      {
         _softPurgeTriggerMegaBytes = param1;
      }
      
      public static function get hardPurgeTriggerMegaBytes() : uint
      {
         return _hardPurgeTriggerMegaBytes;
      }
      
      public static function set hardPurgeTriggerMegaBytes(param1:uint) : void
      {
         _hardPurgeTriggerMegaBytes = Math.max(param1,_softPurgeTriggerMegaBytes);
      }
      
      public static function get frequencyMilliSeconds() : uint
      {
         return _SafeStr_6254;
      }
      
      public static function set frequencyMilliSeconds(param1:uint) : void
      {
         _SafeStr_6254 = param1;
      }
      
      public static function get isRunning() : Boolean
      {
         return _SafeStr_5444;
      }
      
      protected static function get isMemoryDataAvailable() : Boolean
      {
         return _SafeCls_2321.majorVersion > 10 || _SafeCls_2321.majorVersion == 10 && _SafeCls_2321.majorRevision >= 1;
      }
      
      public static function start() : void
      {
         if(!_SafeStr_5444)
         {
            if(!isMemoryDataAvailable)
            {
               _SafeStr_6254 *= 2;
               _softPurgeTriggerMegaBytes = 0;
               _hardPurgeTriggerMegaBytes = 2147483647;
            }
            setTimeout(onInterval,_SafeStr_6254);
            _SafeStr_5444 = true;
         }
      }
      
      public static function stop() : void
      {
         if(_SafeStr_5444)
         {
            _SafeStr_5444 = false;
         }
      }
      
      public static function trigger() : void
      {
         var _loc2_:int = 0;
         var _loc3_:Number = NaN;
         var _loc1_:Object = System;
         var _loc4_:Number = isMemoryDataAvailable ? (_loc1_.totalMemory - _loc1_.freeMemory) / 1024 / 1024 : softPurgeTriggerMegaBytes + 1;
         if(_loc4_ > softPurgeTriggerMegaBytes)
         {
            _loc2_ = getTimer();
            _SafeCls_48.purge();
            _loc3_ = isMemoryDataAvailable ? (_loc1_.totalMemory - _loc1_.freeMemory) / 1024 / 1024 : 0;
            if(_loc3_ > _hardPurgeTriggerMegaBytes)
            {
               triggerGC();
            }
         }
      }
      
      public static function triggerGC() : void
      {
         System.pauseForGCIfCollectionImminent(0.25);
      }
      
      private static function onInterval() : void
      {
         if(_SafeStr_5444)
         {
            trigger();
            setTimeout(onInterval,_SafeStr_6254);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_48 = "_-YQ"
 * @identifier _SafeCls_309 = "_-se"
 * @identifier _SafeCls_2321 = "_-t1g"
 * @identifier _SafeStr_5444 = "_-62Y"
 * @identifier _SafeStr_6254 = "_-A1O"
 */
