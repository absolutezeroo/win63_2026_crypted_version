package com.sulake.habbo.room.object.visualization.room.mask
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   import com.sulake.room.utils.IVector3d;
   
   public class PlaneMask
   {
      
      private var _SafeStr_5614:_SafeCls_481;
      
      private var _sizes:Array = [];
      
      private var _assetNames:_SafeCls_481;
      
      private var _SafeStr_6200:PlaneMaskVisualization = null;
      
      private var _SafeStr_8737:int = -1;
      
      public function PlaneMask()
      {
         super();
         _SafeStr_5614 = new _SafeCls_481();
         _assetNames = new _SafeCls_481();
      }
      
      public function dispose() : void
      {
         var _loc2_:PlaneMaskVisualization = null;
         var _loc1_:int = 0;
         if(_SafeStr_5614 != null)
         {
            _loc2_ = null;
            _loc1_ = 0;
            while(_loc1_ < _SafeStr_5614.length)
            {
               _loc2_ = _SafeStr_5614.getWithIndex(_loc1_) as PlaneMaskVisualization;
               if(_loc2_ != null)
               {
                  _loc2_.dispose();
               }
               _loc1_++;
            }
            _SafeStr_5614.dispose();
            _SafeStr_5614 = null;
         }
         _SafeStr_6200 = null;
         _sizes = null;
      }
      
      public function createMaskVisualization(param1:int) : PlaneMaskVisualization
      {
         if(_SafeStr_5614.getValue(String(param1)) != null)
         {
            return null;
         }
         var _loc2_:PlaneMaskVisualization = new PlaneMaskVisualization();
         _SafeStr_5614.add(String(param1),_loc2_);
         _sizes.push(param1);
         _sizes.sort();
         return _loc2_;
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
      
      protected function getMaskVisualization(param1:int) : PlaneMaskVisualization
      {
         if(param1 == _SafeStr_8737)
         {
            return _SafeStr_6200;
         }
         var _loc2_:int = getSizeIndex(param1);
         if(_loc2_ < _sizes.length)
         {
            _SafeStr_6200 = _SafeStr_5614.getValue(String(_sizes[_loc2_])) as PlaneMaskVisualization;
         }
         else
         {
            _SafeStr_6200 = null;
         }
         _SafeStr_8737 = param1;
         return _SafeStr_6200;
      }
      
      public function getGraphicAsset(param1:Number, param2:IVector3d) : _SafeCls_3904
      {
         var _loc3_:PlaneMaskVisualization = getMaskVisualization(param1);
         if(_loc3_ == null)
         {
            return null;
         }
         return _loc3_.getAsset(param2);
      }
      
      public function getAssetName(param1:int) : String
      {
         return _assetNames.getValue(param1);
      }
      
      public function setAssetName(param1:int, param2:String) : void
      {
         _assetNames.add(param1,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeStr_5614 = "_-p8"
 * @identifier _SafeStr_6200 = "_-J1K"
 * @identifier _SafeStr_8737 = "_-318"
 */
