package com.sulake.habbo.tracking
{
   import _SafePkg_2176._SafeCls_2802;
   import com.sulake.core.utils.debug.GarbageMonitor;
   import flash.external.ExternalInterface;
   import flash.system.Capabilities;
   import flash.system.System;
   import flash.utils.getTimer;
   
   public class PerformanceTracker
   {
      
      private var _SafeStr_5069:int = 0;
      
      private var _SafeStr_5359:Number = 0;
      
      private var _SafeStr_7080:String = "";
      
      private var _SafeStr_8428:String = "";
      
      private var _SafeStr_9100:String = "";
      
      private var _SafeStr_10436:String = "";
      
      private var _SafeStr_9964:Boolean = false;
      
      private var _SafeStr_8416:GarbageMonitor = null;
      
      private var _SafeStr_7040:int = 0;
      
      private var _SafeStr_7320:int = 0;
      
      private var _lastReport:int = 0;
      
      private var _SafeStr_8134:int = 0;
      
      private var _SafeStr_10054:Number = 0;
      
      private var _habboTracking:HabboTracking;
      
      public function PerformanceTracker(param1:HabboTracking)
      {
         super();
         _habboTracking = param1;
         _SafeStr_8428 = Capabilities.version;
         _SafeStr_9100 = Capabilities.os;
         _SafeStr_9964 = Capabilities.isDebugger;
         try
         {
            _SafeStr_7080 = ExternalInterface.available ? ExternalInterface.call("window.navigator.userAgent.toString") : "unknown";
         }
         catch(e:Error)
         {
         }
         if(_SafeStr_7080 == null)
         {
            _SafeStr_7080 = "unknown";
         }
         _SafeStr_8416 = new GarbageMonitor();
         updateGarbageMonitor();
         _lastReport = getTimer();
      }
      
      private static function differenceInPercents(param1:Number, param2:Number) : Number
      {
         if(param1 == param2)
         {
            return 0;
         }
         var _loc4_:Number = param1;
         var _loc3_:Number = param2;
         if(param2 > param1)
         {
            _loc4_ = param2;
            _loc3_ = param1;
         }
         return 100 * (1 - _loc3_ / _loc4_);
      }
      
      public function get flashVersion() : String
      {
         return _SafeStr_8428;
      }
      
      public function get averageUpdateInterval() : int
      {
         return _SafeStr_5359;
      }
      
      private function updateGarbageMonitor() : Object
      {
         var _loc2_:Object = null;
         var _loc1_:Array = _SafeStr_8416.list;
         if(_loc1_ == null || _loc1_.length == 0)
         {
            _loc2_ = new GarbageTester("tester");
            _SafeStr_8416.insert(_loc2_,"tester");
            return _loc2_;
         }
         return null;
      }
      
      public function update(param1:uint, param2:int) : void
      {
         var _loc7_:Object = null;
         var _loc3_:Number = NaN;
         var _loc4_:* = 0;
         var _loc6_:Boolean = false;
         var _loc5_:Number = NaN;
         if(isGarbageMonitored)
         {
            _loc7_ = updateGarbageMonitor();
            if(_loc7_ != null)
            {
               _SafeStr_7040 = _SafeStr_7040 + 1;
               _SafeCls_51.log("Garbage collection");
            }
         }
         var _loc8_:Boolean = false;
         if(param1 > slowUpdateLimit)
         {
            _SafeStr_7320 = _SafeStr_7320 + 1;
            _loc8_ = true;
         }
         else
         {
            _SafeStr_5069 = _SafeStr_5069 + 1;
            if(_SafeStr_5069 <= 1)
            {
               _SafeStr_5359 = param1;
            }
            else
            {
               _loc3_ = _SafeStr_5069;
               _SafeStr_5359 = _SafeStr_5359 * (_loc3_ - 1) / _loc3_ + param1 / _loc3_;
            }
         }
         if(param2 - _lastReport > reportInterval * 1000 && _SafeStr_8134 < reportLimit)
         {
            _loc4_ = System.totalMemory;
            _SafeCls_51.log("*** Performance tracker: average frame rate " + 1000 / _SafeStr_5359 + "/s, system memory usage : " + _loc4_ + " bytes");
            _loc6_ = true;
            if(useDistribution && _SafeStr_8134 > 0)
            {
               _loc5_ = differenceInPercents(_SafeStr_10054,_SafeStr_5359);
               if(_loc5_ < meanDevianceLimit)
               {
                  _loc6_ = false;
               }
            }
            _lastReport = param2;
            if(_loc6_ || _loc8_)
            {
               _SafeStr_10054 = _SafeStr_5359;
               sendReport(param2);
               _SafeStr_8134 = _SafeStr_8134 + 1;
            }
         }
      }
      
      private function sendReport(param1:int) : void
      {
         var _loc4_:int = param1 / 1000;
         var _loc2_:int = System.totalMemory / 1024;
         _habboTracking.send(new _SafeCls_2802(_loc4_,_SafeStr_7080,_SafeStr_8428,_SafeStr_9100,_SafeStr_10436,_SafeStr_9964,_loc2_,-1,_SafeStr_7040,_SafeStr_5359,_SafeStr_7320));
         _SafeStr_7040 = 0;
         _SafeStr_5359 = 0;
         _SafeStr_5069 = 0;
         _SafeStr_7320 = 0;
      }
      
      private function get isGarbageMonitored() : Boolean
      {
         return _habboTracking.getBoolean("monitor.garbage.collection");
      }
      
      private function get slowUpdateLimit() : int
      {
         return _habboTracking.getInteger("performancetest.slowupdatelimit",1000);
      }
      
      private function get reportInterval() : int
      {
         return _habboTracking.getInteger("performancetest.interval",60);
      }
      
      private function get reportLimit() : int
      {
         return _habboTracking.getInteger("performancetest.reportlimit",10);
      }
      
      private function get meanDevianceLimit() : Number
      {
         return _habboTracking.propertyExists("performancetest.distribution.deviancelimit.percent") ? Number(_habboTracking.getProperty("performancetest.distribution.deviancelimit.percent")) : 10;
      }
      
      private function get useDistribution() : Boolean
      {
         return _habboTracking.getBoolean("performancetest.distribution.enabled");
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_2802 = "_-zP"
 * @identifier _SafePkg_2176 = "_-N2P"
 * @identifier _SafeStr_5069 = "_-bp"
 * @identifier _SafeStr_5359 = "_-lz"
 * @identifier _SafeStr_7040 = "_-O24"
 * @identifier _SafeStr_7080 = "_-62R"
 * @identifier _SafeStr_7320 = "_-XI"
 * @identifier _SafeStr_8134 = "_-T1S"
 * @identifier _SafeStr_8416 = "_-H17"
 * @identifier _SafeStr_8428 = "_-Ta"
 * @identifier _SafeStr_9100 = "_-41P"
 * @identifier _SafeStr_9964 = "_-72G"
 * @identifier _SafeStr_10054 = "_-d1w"
 * @identifier _SafeStr_10436 = "_-X1f"
 */
