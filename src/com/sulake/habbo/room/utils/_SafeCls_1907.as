package com.sulake.habbo.room.utils
{
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_1907
   {
      
      private static const MOVE_SPEED_DENOMINATOR:Number = 12;
      
      private var _SafeStr_8918:int = -1;
      
      private var _SafeStr_8978:int = -2;
      
      private var _SafeStr_4871:Vector3d = null;
      
      private var _SafeStr_6588:Number = 0;
      
      private var _SafeStr_7271:Number = 0;
      
      private var _SafeStr_7652:Boolean = false;
      
      private var _SafeStr_4758:Vector3d = null;
      
      private var _SafeStr_8372:Vector3d = new Vector3d();
      
      private var _SafeStr_9927:Boolean = false;
      
      private var _SafeStr_9561:Boolean = false;
      
      private var _SafeStr_9025:Boolean = false;
      
      private var _SafeStr_10152:Boolean = false;
      
      private var _SafeStr_9912:int = 0;
      
      private var _SafeStr_8938:int = 0;
      
      private var _SafeStr_4751:int = 0;
      
      private var _SafeStr_10045:int = 0;
      
      private var _SafeStr_9934:int = 0;
      
      private var _SafeStr_7791:int = -1;
      
      private var _SafeStr_7858:Boolean = false;
      
      private var _SafeStr_8996:int;
      
      public function _SafeCls_1907()
      {
         super();
      }
      
      public function get location() : IVector3d
      {
         return _SafeStr_4758;
      }
      
      public function get targetId() : int
      {
         return _SafeStr_8918;
      }
      
      public function get targetCategory() : int
      {
         return _SafeStr_8978;
      }
      
      public function get targetObjectLoc() : IVector3d
      {
         return _SafeStr_8372;
      }
      
      public function get limitedLocationX() : Boolean
      {
         return _SafeStr_9927;
      }
      
      public function get limitedLocationY() : Boolean
      {
         return _SafeStr_9561;
      }
      
      public function get centeredLocX() : Boolean
      {
         return _SafeStr_9025;
      }
      
      public function get centeredLocY() : Boolean
      {
         return _SafeStr_10152;
      }
      
      public function get screenWd() : int
      {
         return _SafeStr_9912;
      }
      
      public function get screenHt() : int
      {
         return _SafeStr_8938;
      }
      
      public function get scale() : int
      {
         return _SafeStr_4751;
      }
      
      public function get roomWd() : int
      {
         return _SafeStr_10045;
      }
      
      public function get roomHt() : int
      {
         return _SafeStr_9934;
      }
      
      public function get geometryUpdateId() : int
      {
         return _SafeStr_7791;
      }
      
      public function get isMoving() : Boolean
      {
         if(_SafeStr_4871 != null && _SafeStr_4758 != null)
         {
            return true;
         }
         return false;
      }
      
      public function set targetId(param1:int) : void
      {
         _SafeStr_8918 = param1;
      }
      
      public function set targetObjectLoc(param1:IVector3d) : void
      {
         _SafeStr_8372.assign(param1);
      }
      
      public function set targetCategory(param1:int) : void
      {
         _SafeStr_8978 = param1;
      }
      
      public function set limitedLocationX(param1:Boolean) : void
      {
         _SafeStr_9927 = param1;
      }
      
      public function set limitedLocationY(param1:Boolean) : void
      {
         _SafeStr_9561 = param1;
      }
      
      public function set centeredLocX(param1:Boolean) : void
      {
         _SafeStr_9025 = param1;
      }
      
      public function set centeredLocY(param1:Boolean) : void
      {
         _SafeStr_10152 = param1;
      }
      
      public function set screenWd(param1:int) : void
      {
         _SafeStr_9912 = param1;
      }
      
      public function set screenHt(param1:int) : void
      {
         _SafeStr_8938 = param1;
      }
      
      public function set scale(param1:int) : void
      {
         if(_SafeStr_4751 != param1)
         {
            _SafeStr_4751 = param1;
            _SafeStr_7858 = true;
         }
      }
      
      public function set roomWd(param1:int) : void
      {
         _SafeStr_10045 = param1;
      }
      
      public function set roomHt(param1:int) : void
      {
         _SafeStr_9934 = param1;
      }
      
      public function set geometryUpdateId(param1:int) : void
      {
         _SafeStr_7791 = param1;
      }
      
      public function set target(param1:IVector3d) : void
      {
         var _loc2_:Vector3d = null;
         if(_SafeStr_4871 == null)
         {
            _SafeStr_4871 = new Vector3d();
         }
         if(_SafeStr_4871.x != param1.x || _SafeStr_4871.y != param1.y || _SafeStr_4871.z != param1.z)
         {
            _SafeStr_4871.assign(param1);
            _loc2_ = Vector3d.dif(_SafeStr_4871,_SafeStr_4758);
            _SafeStr_6588 = _loc2_.length;
            _SafeStr_7652 = true;
         }
      }
      
      public function dispose() : void
      {
         _SafeStr_4871 = null;
         _SafeStr_4758 = null;
      }
      
      public function initializeLocation(param1:IVector3d) : void
      {
         if(_SafeStr_4758 != null)
         {
            return;
         }
         _SafeStr_4758 = new Vector3d();
         _SafeStr_4758.assign(param1);
      }
      
      public function resetLocation(param1:IVector3d) : void
      {
         if(_SafeStr_4758 == null)
         {
            _SafeStr_4758 = new Vector3d();
         }
         _SafeStr_4758.assign(param1);
      }
      
      public function update(param1:uint, param2:Number) : void
      {
         var _loc4_:Vector3d = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc7_:Number = NaN;
         if(_SafeStr_8996 > 0 && _SafeStr_4871 != null && _SafeStr_4758 != null)
         {
            if(_SafeStr_7858)
            {
               _SafeStr_7858 = false;
               _SafeStr_4758 = _SafeStr_4871;
               _SafeStr_4871 = null;
               return;
            }
            _loc4_ = Vector3d.dif(_SafeStr_4871,_SafeStr_4758);
            if(_loc4_.length > _SafeStr_6588)
            {
               _SafeStr_6588 = _loc4_.length;
            }
            if(_loc4_.length <= param2)
            {
               _SafeStr_4758 = _SafeStr_4871;
               _SafeStr_4871 = null;
               _SafeStr_7271 = 0;
            }
            else
            {
               _loc5_ = Math.sin(3.141592653589793 * _loc4_.length / _SafeStr_6588);
               _loc6_ = param2 * 0.5;
               _loc3_ = _SafeStr_6588 / 12;
               _loc7_ = _loc6_ + (_loc3_ - _loc6_) * _loc5_;
               if(_SafeStr_7652)
               {
                  if(_loc7_ < _SafeStr_7271)
                  {
                     _loc7_ = _SafeStr_7271;
                     if(_loc7_ > _loc4_.length)
                     {
                        _loc7_ = _loc4_.length;
                     }
                  }
                  else
                  {
                     _SafeStr_7652 = false;
                  }
               }
               _SafeStr_7271 = _loc7_;
               _loc4_.div(_loc4_.length);
               _loc4_.mul(_loc7_);
               _SafeStr_4758 = Vector3d.sum(_SafeStr_4758,_loc4_);
            }
         }
      }
      
      public function reset() : void
      {
         _SafeStr_7791 = -1;
      }
      
      public function activateFollowing(param1:int) : void
      {
         _SafeStr_8996 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1907 = "_-B22"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_4758 = "_-fM"
 * @identifier _SafeStr_4871 = "_-Ik"
 * @identifier _SafeStr_6588 = "_-Q2g"
 * @identifier _SafeStr_7271 = "_-l1D"
 * @identifier _SafeStr_7652 = "_-12"
 * @identifier _SafeStr_7791 = "_-h1e"
 * @identifier _SafeStr_7858 = "_-Q1s"
 * @identifier _SafeStr_8372 = "_-gP"
 * @identifier _SafeStr_8918 = "_-x1w"
 * @identifier _SafeStr_8938 = "_-D2l"
 * @identifier _SafeStr_8978 = "_-I1K"
 * @identifier _SafeStr_8996 = "_-2n"
 * @identifier _SafeStr_9025 = "_-b1U"
 * @identifier _SafeStr_9561 = "_-eM"
 * @identifier _SafeStr_9912 = "_-RG"
 * @identifier _SafeStr_9927 = "_-j1N"
 * @identifier _SafeStr_9934 = "_-62o"
 * @identifier _SafeStr_10045 = "_-Nh"
 * @identifier _SafeStr_10152 = "_-Y1T"
 */
