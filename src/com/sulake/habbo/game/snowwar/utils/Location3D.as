package com.sulake.habbo.game.snowwar.utils
{
   import com.sulake.core.runtime._SafeCls_47;
   
   public class Location3D implements _SafeCls_47
   {
      
      private var _SafeStr_4555:int;
      
      private var _SafeStr_4557:int;
      
      private var _SafeStr_4713:int;
      
      private var _SafeStr_5769:Boolean = false;
      
      public function Location3D(param1:int, param2:int, param3:int)
      {
         super();
         _SafeStr_4555 = param1;
         _SafeStr_4557 = param2;
         _SafeStr_4713 = param3;
      }
      
      public static function isInDistanceStatic(param1:int, param2:int, param3:int, param4:int, param5:int) : Boolean
      {
         var _loc7_:int = param3 - param1;
         if(_loc7_ < 0)
         {
            _loc7_ = -_loc7_;
         }
         var _loc6_:int = param4 - param2;
         if(_loc6_ < 0)
         {
            _loc6_ = -_loc6_;
         }
         if(_loc6_ > param5 || _loc7_ > param5)
         {
            return false;
         }
         if(_loc7_ * _loc7_ + _loc6_ * _loc6_ < param5 * param5)
         {
            return true;
         }
         return false;
      }
      
      public function dispose() : void
      {
         _SafeStr_4555 = 0;
         _SafeStr_4557 = 0;
         _SafeStr_4713 = 0;
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get x() : int
      {
         return _SafeStr_4555;
      }
      
      public function get y() : int
      {
         return _SafeStr_4557;
      }
      
      public function get z() : int
      {
         return _SafeStr_4713;
      }
      
      public function changeLocation(param1:int, param2:int, param3:int) : void
      {
         _SafeStr_4555 = param1;
         _SafeStr_4557 = param2;
         _SafeStr_4713 = param3;
      }
      
      public function change2DLocation(param1:int, param2:int) : void
      {
         _SafeStr_4555 = param1;
         _SafeStr_4557 = param2;
      }
      
      public function changeLocationToLocation(param1:Location3D) : void
      {
         _SafeStr_4555 = param1._SafeStr_4555;
         _SafeStr_4557 = param1._SafeStr_4557;
         _SafeStr_4713 = param1._SafeStr_4713;
      }
      
      public function distanceTo(param1:Location3D) : int
      {
         var _loc2_:int = param1._SafeStr_4555 - _SafeStr_4555;
         var _loc3_:int = param1._SafeStr_4557 - _SafeStr_4557;
         var _loc4_:int = param1._SafeStr_4713 - _SafeStr_4713;
         return int(Math.abs(_loc2_) + Math.abs(_loc3_) + Math.abs(_loc4_));
      }
      
      public function directionTo(param1:Location3D) : Direction8
      {
         if(param1._SafeStr_4555 == _SafeStr_4555 && param1._SafeStr_4557 == _SafeStr_4557)
         {
            return null;
         }
         var _loc3_:int = param1._SafeStr_4555 - _SafeStr_4555;
         var _loc2_:int = param1._SafeStr_4557 - _SafeStr_4557;
         var _loc4_:int = Direction360.getAngleFromComponents(_loc3_,_loc2_);
         return Direction360.direction360ValueToDirection8(_loc4_);
      }
      
      public function equals(param1:Object) : Boolean
      {
         if(this == param1)
         {
            return true;
         }
         if(!(param1 is Location3D))
         {
            return false;
         }
         var _loc2_:Location3D = Location3D(param1);
         if(_SafeStr_4555 != _loc2_._SafeStr_4555)
         {
            return false;
         }
         if(_SafeStr_4557 != _loc2_._SafeStr_4557)
         {
            return false;
         }
         if(_SafeStr_4713 != _loc2_._SafeStr_4713)
         {
            return false;
         }
         return true;
      }
      
      public function hashCode() : int
      {
         var _loc1_:int = 0;
         _loc1_ = _SafeStr_4555;
         _loc1_ = 29 * _loc1_ + _SafeStr_4557;
         return int(29 * _loc1_ + _SafeStr_4713);
      }
      
      public function toString() : String
      {
         return "_x:" + _SafeStr_4555 + "yy:" + _SafeStr_4557 + "_zz:" + _SafeStr_4713;
      }
      
      public function isInDistance(param1:Location3D, param2:int) : Boolean
      {
         return isInDistanceStatic(_SafeStr_4555,_SafeStr_4557,param1._SafeStr_4555,param1._SafeStr_4557,param2);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4713 = "_-x1l"
 * @identifier _SafeStr_5769 = "_-P3"
 */
