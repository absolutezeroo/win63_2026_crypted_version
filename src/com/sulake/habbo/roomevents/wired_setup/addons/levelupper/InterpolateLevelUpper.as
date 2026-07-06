package com.sulake.habbo.roomevents.wired_setup.addons.levelupper
{
   import com.sulake.core.utils._SafeCls_481;
   
   public class InterpolateLevelUpper extends AbstractLevelUpConfig
   {
      
      private var _SafeStr_7230:_SafeCls_481;
      
      public function InterpolateLevelUpper(param1:_SafeCls_481)
      {
         super();
         this._SafeStr_7230 = generateTree(param1);
      }
      
      private static function generateTree(param1:_SafeCls_481) : _SafeCls_481
      {
         var _loc3_:int = 0;
         var _loc4_:_SafeCls_481 = new _SafeCls_481();
         _loc4_.add(0,1);
         for each(var _loc2_ in param1.getKeys())
         {
            _loc3_ = param1.getValue(_loc2_);
            _loc4_.add(_loc3_,_loc2_);
         }
         return _loc4_;
      }
      
      override public function xpForLevel(param1:int) : Number
      {
         var _loc5_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc6_:Number = NaN;
         var _loc8_:int = 0;
         if(param1 <= 1)
         {
            return 0;
         }
         var _loc4_:int = 0;
         for each(var _loc7_ in _SafeStr_7230.getKeys())
         {
            _loc5_ = _SafeStr_7230.getValue(_loc7_);
            if(_loc5_ == param1)
            {
               return _loc7_;
            }
            if(_loc5_ > param1)
            {
               _loc2_ = _SafeStr_7230.getValue(getLowerEntryKey(_loc7_));
               _loc3_ = int(getLowerEntryKey(_loc7_));
               _loc9_ = _loc5_ - _loc2_;
               _loc10_ = _loc7_ - _loc3_;
               _loc6_ = _loc10_ / _loc9_;
               _loc8_ = param1 - _loc2_;
               return _loc3_ + int(_loc6_ * _loc8_);
            }
            _loc4_ = _loc7_;
         }
         return _loc4_;
      }
      
      override public function get maxLevel() : int
      {
         return _SafeStr_7230[int(getLowerEntryKey(2147483647))];
      }
      
      private function getLowerEntryKey(param1:int) : Object
      {
         var _loc2_:Object = null;
         for each(var _loc3_ in _SafeStr_7230.getKeys())
         {
            if(_loc3_ < param1 && (_loc2_ == null || _loc3_ > _loc2_))
            {
               _loc2_ = _loc3_;
            }
         }
         return _loc2_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_7230 = "_-dn"
 */
