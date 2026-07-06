package com.sulake.habbo.room.object.visualization.room.rasterizer.basic
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.room.utils.IRoomGeometry;
   
   public class Plane
   {
      
      private var _SafeStr_5316:_SafeCls_481;
      
      private var _sizes:Array = [];
      
      private var _SafeStr_6259:PlaneVisualization = null;
      
      private var _SafeStr_8737:int = -1;
      
      public function Plane()
      {
         super();
         _SafeStr_5316 = new _SafeCls_481();
      }
      
      public function isStatic(param1:int) : Boolean
      {
         return true;
      }
      
      public function dispose() : void
      {
         var _loc1_:PlaneVisualization = null;
         var _loc2_:int = 0;
         if(_SafeStr_5316 != null)
         {
            _loc1_ = null;
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_5316.length)
            {
               _loc1_ = _SafeStr_5316.getWithIndex(_loc2_) as PlaneVisualization;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_5316.dispose();
            _SafeStr_5316 = null;
         }
         _SafeStr_6259 = null;
         _sizes = null;
      }
      
      public function clearCache() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PlaneVisualization = null;
         _loc2_ = 0;
         while(_loc2_ < _SafeStr_5316.length)
         {
            _loc1_ = _SafeStr_5316.getWithIndex(_loc2_) as PlaneVisualization;
            if(_loc1_ != null)
            {
               _loc1_.clearCache();
            }
            _loc2_++;
         }
      }
      
      public function createPlaneVisualization(param1:int, param2:int, param3:IRoomGeometry) : PlaneVisualization
      {
         if(_SafeStr_5316.getValue(String(param1)) != null)
         {
            return null;
         }
         var _loc4_:PlaneVisualization = new PlaneVisualization(param1,param2,param3);
         _SafeStr_5316.add(String(param1),_loc4_);
         _sizes.push(param1);
         _sizes.sort();
         return _loc4_;
      }
      
      private function getSizeIndex(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:* = 0;
         _loc3_ = 1;
         while(_loc3_ < _sizes.length)
         {
            if(_sizes[_loc3_] > param1)
            {
               if(_sizes[_loc3_] - param1 < param1 - _sizes[_loc3_ - 1])
               {
                  _loc2_ = _loc3_;
               }
               break;
            }
            _loc2_ = _loc3_;
            _loc3_++;
         }
         return _loc2_;
      }
      
      protected function getPlaneVisualization(param1:int) : PlaneVisualization
      {
         if(param1 == _SafeStr_8737)
         {
            return _SafeStr_6259;
         }
         var _loc2_:int = getSizeIndex(param1);
         if(_loc2_ < _sizes.length)
         {
            _SafeStr_6259 = _SafeStr_5316.getValue(String(_sizes[_loc2_])) as PlaneVisualization;
         }
         else
         {
            _SafeStr_6259 = null;
         }
         _SafeStr_8737 = param1;
         return _SafeStr_6259;
      }
      
      public function getLayers() : Array
      {
         return getPlaneVisualization(_SafeStr_8737).getLayers();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_5316 = "_-C1T"
 * @identifier _SafeStr_6259 = "_-a2Y"
 * @identifier _SafeStr_8737 = "_-318"
 */
