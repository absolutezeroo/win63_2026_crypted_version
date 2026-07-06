package com.sulake.habbo.room.object
{
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   import flash.geom.Point;
   
   public class RoomWallData
   {
      
      public static var WALL_DIRECTION_VECTORS:Array = [];
      
      public static var WALL_NORMAL_VECTORS:Array = [];
      
      WALL_DIRECTION_VECTORS.push(new Vector3d(1,0,0));
      WALL_DIRECTION_VECTORS.push(new Vector3d(0,1,0));
      WALL_DIRECTION_VECTORS.push(new Vector3d(-1,0,0));
      WALL_DIRECTION_VECTORS.push(new Vector3d(0,-1,0));
      WALL_NORMAL_VECTORS.push(new Vector3d(0,1,0));
      WALL_NORMAL_VECTORS.push(new Vector3d(-1,0,0));
      WALL_NORMAL_VECTORS.push(new Vector3d(0,-1,0));
      WALL_NORMAL_VECTORS.push(new Vector3d(1,0,0));
      
      private var _corners:Array = [];
      
      private var _SafeStr_6584:Array = [];
      
      private var _directions:Array = [];
      
      private var _SafeStr_5801:Array = [];
      
      private var _SafeStr_7972:Array = [];
      
      private var _borders:Array = [];
      
      private var _hideWalls:Array = [];
      
      private var _SafeStr_7520:Array = [];
      
      private var _SafeStr_7740:Array = [];
      
      private var _addDuplicates:Boolean = false;
      
      private var _count:int = 0;
      
      public function RoomWallData()
      {
         super();
      }
      
      public function addWall(param1:Point, param2:int, param3:int, param4:Boolean, param5:Boolean) : void
      {
         if(_addDuplicates || checkIsNotDuplicate(param1,param2,param3,param4,param5))
         {
            _corners.push(param1);
            _directions.push(param2);
            _SafeStr_5801.push(param3);
            _borders.push(param4);
            _SafeStr_7972.push(param5);
            _hideWalls.push(false);
            _SafeStr_7520.push(false);
            _SafeStr_7740.push(false);
            _count = _count + 1;
         }
      }
      
      private function checkIsNotDuplicate(param1:Point, param2:int, param3:int, param4:Boolean, param5:Boolean) : Boolean
      {
         var _loc6_:int = 0;
         _loc6_ = 0;
         while(_loc6_ < _count)
         {
            if(_corners[_loc6_].x == param1.x && _corners[_loc6_].y == param1.y && _directions[_loc6_] == param2 && _SafeStr_5801[_loc6_] == param3 && _borders[_loc6_] == param4 && _SafeStr_7972[_loc6_] == param5)
            {
               return false;
            }
            _loc6_++;
         }
         return true;
      }
      
      public function get count() : int
      {
         return _count;
      }
      
      public function getCorner(param1:int) : Point
      {
         return _corners[param1];
      }
      
      public function getEndPoint(param1:int) : Point
      {
         calculateWallEndPoints();
         return _SafeStr_6584[param1];
      }
      
      public function getLength(param1:int) : int
      {
         return _SafeStr_5801[param1];
      }
      
      public function getDirection(param1:int) : int
      {
         return _directions[param1];
      }
      
      public function getBorder(param1:int) : Boolean
      {
         return _borders[param1];
      }
      
      public function getHideWall(param1:int) : Boolean
      {
         return _hideWalls[param1];
      }
      
      public function getLeftTurn(param1:int) : Boolean
      {
         return _SafeStr_7972[param1];
      }
      
      public function getManuallyLeftCut(param1:int) : Boolean
      {
         return _SafeStr_7520[param1];
      }
      
      public function getManuallyRightCut(param1:int) : Boolean
      {
         return _SafeStr_7740[param1];
      }
      
      public function setHideWall(param1:int, param2:Boolean) : void
      {
         _hideWalls[param1] = param2;
      }
      
      public function setLength(param1:int, param2:int) : void
      {
         if(param2 < _SafeStr_5801[param1])
         {
            _SafeStr_5801[param1] = param2;
            _SafeStr_7740[param1] = true;
         }
      }
      
      public function moveCorner(param1:int, param2:int) : void
      {
         var _loc3_:IVector3d = null;
         if(param2 > 0 && param2 < _SafeStr_5801[param1])
         {
            _loc3_ = WALL_DIRECTION_VECTORS[getDirection(param1)];
            _corners[param1] = _corners[param1].add(new Point(param2 * _loc3_.x,param2 * _loc3_.y));
            _SafeStr_5801[param1] -= param2;
            _SafeStr_7520[param1] = true;
         }
      }
      
      private function calculateWallEndPoints() : void
      {
         var _loc5_:int = 0;
         var _loc3_:Point = null;
         var _loc1_:Point = null;
         var _loc2_:IVector3d = null;
         var _loc4_:int = 0;
         if(_SafeStr_6584.length != count)
         {
            _SafeStr_6584 = [];
            _loc5_ = 0;
            while(_loc5_ < count)
            {
               _loc3_ = getCorner(_loc5_);
               _loc1_ = new Point(_loc3_.x,_loc3_.y);
               _loc2_ = RoomWallData.WALL_DIRECTION_VECTORS[getDirection(_loc5_)];
               _loc4_ = getLength(_loc5_);
               _loc1_.x += _loc2_.x * _loc4_;
               _loc1_.y += _loc2_.y * _loc4_;
               _SafeStr_6584.push(_loc1_);
               _loc5_++;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5801 = "_-sN"
 * @identifier _SafeStr_6584 = "_-dk"
 * @identifier _SafeStr_7520 = "_-f2"
 * @identifier _SafeStr_7740 = "_-X1u"
 * @identifier _SafeStr_7972 = "_-52w"
 */
