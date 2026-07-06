package com.sulake.room.object
{
   import com.sulake.room.object.logic.IRoomObjectEventHandler;
   import com.sulake.room.object.logic.IRoomObjectMouseHandler;
   import com.sulake.room.object.visualization.IRoomObjectVisualization;
   import com.sulake.room.utils.*;
   
   public class RoomObject implements IRoomObjectController
   {
      
      private static var _SafeStr_8912:int = 0;
      
      private var _SafeStr_4872:int;
      
      private var _SafeStr_4778:String = "";
      
      private var _SafeStr_4725:Vector3d;
      
      private var _SafeStr_5422:Vector3d;
      
      private var _SafeStr_8525:Vector3d;
      
      private var _SafeStr_8376:Vector3d;
      
      private var _SafeStr_5701:Array;
      
      private var _SafeStr_4570:RoomObjectModel;
      
      private var _visualization:IRoomObjectVisualization;
      
      private var _SafeStr_5309:IRoomObjectEventHandler;
      
      private var _SafeStr_4584:int;
      
      private var _avatarLibraryAssetName:String;
      
      private var _SafeStr_8786:int = 0;
      
      private var _SafeStr_4755:Boolean = false;
      
      public function RoomObject(param1:int, param2:int, param3:String)
      {
         var _loc4_:Number = NaN;
         super();
         _SafeStr_4872 = param1;
         _SafeStr_4725 = new Vector3d();
         _SafeStr_5422 = new Vector3d();
         _SafeStr_8525 = new Vector3d();
         _SafeStr_8376 = new Vector3d();
         _SafeStr_5701 = new Array(param2);
         _loc4_ = param2 - 1;
         while(_loc4_ >= 0)
         {
            _SafeStr_5701[_loc4_] = 0;
            _loc4_--;
         }
         _SafeStr_4778 = param3;
         _SafeStr_4570 = new RoomObjectModel();
         _visualization = null;
         _SafeStr_5309 = null;
         _SafeStr_4584 = 0;
         _SafeStr_8786 = _SafeStr_8912++;
      }
      
      public function dispose() : void
      {
         _SafeStr_4725 = null;
         _SafeStr_5422 = null;
         _SafeStr_5701 = null;
         _avatarLibraryAssetName = null;
         setVisualization(null);
         setEventHandler(null);
         if(_SafeStr_4570 != null)
         {
            _SafeStr_4570.dispose();
            _SafeStr_4570 = null;
         }
      }
      
      public function setInitialized(param1:Boolean) : void
      {
         _SafeStr_4755 = param1;
      }
      
      public function isInitialized() : Boolean
      {
         return _SafeStr_4755;
      }
      
      public function getId() : int
      {
         return _SafeStr_4872;
      }
      
      public function getInstanceId() : int
      {
         return _SafeStr_8786;
      }
      
      public function getType() : String
      {
         return _SafeStr_4778;
      }
      
      public function getLocation() : IVector3d
      {
         _SafeStr_8525.assign(_SafeStr_4725);
         return _SafeStr_8525;
      }
      
      public function getDirection() : IVector3d
      {
         _SafeStr_8376.assign(_SafeStr_5422);
         return _SafeStr_8376;
      }
      
      public function getModel() : IRoomObjectModel
      {
         return _SafeStr_4570;
      }
      
      public function getModelController() : IRoomObjectModelController
      {
         return _SafeStr_4570;
      }
      
      public function getState(param1:int) : int
      {
         if(param1 >= 0 && param1 < _SafeStr_5701.length)
         {
            return _SafeStr_5701[param1];
         }
         return -1;
      }
      
      public function getVisualization() : IRoomObjectVisualization
      {
         return _visualization;
      }
      
      public function setLocation(param1:IVector3d) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_4725.x != param1.x || _SafeStr_4725.y != param1.y || _SafeStr_4725.z != param1.z)
         {
            _SafeStr_4725.x = param1.x;
            _SafeStr_4725.y = param1.y;
            _SafeStr_4725.z = param1.z;
            _SafeStr_4584 = _SafeStr_4584 + 1;
         }
      }
      
      public function setDirection(param1:IVector3d) : void
      {
         if(param1 == null)
         {
            return;
         }
         if(_SafeStr_5422.x != param1.x || _SafeStr_5422.y != param1.y || _SafeStr_5422.z != param1.z)
         {
            _SafeStr_5422.x = (param1.x % 360 + 360) % 360;
            _SafeStr_5422.y = (param1.y % 360 + 360) % 360;
            _SafeStr_5422.z = (param1.z % 360 + 360) % 360;
            _SafeStr_4584 = _SafeStr_4584 + 1;
         }
      }
      
      public function setState(param1:int, param2:int) : Boolean
      {
         if(param2 >= 0 && param2 < _SafeStr_5701.length)
         {
            if(_SafeStr_5701[param2] != param1)
            {
               _SafeStr_5701[param2] = param1;
               _SafeStr_4584 = _SafeStr_4584 + 1;
            }
            return true;
         }
         return false;
      }
      
      public function setVisualization(param1:IRoomObjectVisualization) : void
      {
         if(param1 != _visualization)
         {
            if(_visualization != null)
            {
               _visualization.dispose();
            }
            _visualization = param1;
            if(_visualization != null)
            {
               _visualization.object = this;
            }
         }
      }
      
      public function setEventHandler(param1:IRoomObjectEventHandler) : void
      {
         if(param1 == _SafeStr_5309)
         {
            return;
         }
         var _loc2_:IRoomObjectEventHandler = _SafeStr_5309;
         if(_loc2_ != null)
         {
            _SafeStr_5309 = null;
            _loc2_.object = null;
         }
         _SafeStr_5309 = param1;
         if(_SafeStr_5309 != null)
         {
            _SafeStr_5309.object = this;
         }
      }
      
      public function getEventHandler() : IRoomObjectEventHandler
      {
         return _SafeStr_5309;
      }
      
      public function getUpdateID() : int
      {
         return _SafeStr_4584;
      }
      
      public function getMouseHandler() : IRoomObjectMouseHandler
      {
         return getEventHandler();
      }
      
      public function getAvatarLibraryAssetName() : String
      {
         if(!_avatarLibraryAssetName)
         {
            _avatarLibraryAssetName = "avatar_" + getId();
         }
         return _avatarLibraryAssetName;
      }
      
      public function tearDown() : void
      {
         if(_SafeStr_5309)
         {
            _SafeStr_5309.tearDown();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_4584 = "_-Lg"
 * @identifier _SafeStr_4725 = "_-aW"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5309 = "_-Oo"
 * @identifier _SafeStr_5422 = "_-Y1J"
 * @identifier _SafeStr_5701 = "_-81a"
 * @identifier _SafeStr_8376 = "_-V17"
 * @identifier _SafeStr_8525 = "_-J1M"
 * @identifier _SafeStr_8786 = "_-t1G"
 * @identifier _SafeStr_8912 = "_-82R"
 */
