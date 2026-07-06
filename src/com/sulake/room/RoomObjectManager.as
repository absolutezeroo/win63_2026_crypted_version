package com.sulake.room
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.room.object.IRoomObjectController;
   import com.sulake.room.object.RoomObject;
   
   public class RoomObjectManager implements IRoomObjectManager
   {
      
      private var _SafeStr_4940:_SafeCls_481;
      
      private var _SafeStr_5452:_SafeCls_481;
      
      public function RoomObjectManager()
      {
         super();
         _SafeStr_4940 = new _SafeCls_481();
         _SafeStr_5452 = new _SafeCls_481();
      }
      
      public function dispose() : void
      {
         reset();
         if(_SafeStr_4940 != null)
         {
            _SafeStr_4940.dispose();
            _SafeStr_4940 = null;
         }
         if(_SafeStr_5452 != null)
         {
            _SafeStr_5452.dispose();
            _SafeStr_5452 = null;
         }
      }
      
      public function createObject(param1:int, param2:uint, param3:String) : IRoomObjectController
      {
         var _loc4_:RoomObject = new RoomObject(param1,param2,param3);
         return addObject(String(param1),param3,_loc4_);
      }
      
      private function addObject(param1:String, param2:String, param3:IRoomObjectController) : IRoomObjectController
      {
         if(_SafeStr_4940.getValue(param1) != null)
         {
            param3.dispose();
            return null;
         }
         _SafeStr_4940.add(param1,param3);
         var _loc4_:_SafeCls_481 = getObjectsForType(param2);
         _loc4_.add(param1,param3);
         return param3;
      }
      
      private function getObjectsForType(param1:String, param2:Boolean = true) : _SafeCls_481
      {
         var _loc3_:_SafeCls_481 = _SafeStr_5452.getValue(param1);
         if(_loc3_ == null && param2)
         {
            _loc3_ = new _SafeCls_481();
            _SafeStr_5452.add(param1,_loc3_);
         }
         return _loc3_;
      }
      
      public function getObject(param1:int) : IRoomObjectController
      {
         return _SafeStr_4940.getValue(String(param1)) as IRoomObjectController;
      }
      
      public function getObjects() : Array
      {
         return _SafeStr_4940.getValues();
      }
      
      public function getObjectWithIndex(param1:int) : IRoomObjectController
      {
         return _SafeStr_4940.getWithIndex(param1) as IRoomObjectController;
      }
      
      public function getObjectCount() : int
      {
         return _SafeStr_4940.length;
      }
      
      public function getObjectCountForType(param1:String) : int
      {
         var _loc2_:_SafeCls_481 = getObjectsForType(param1,false);
         if(_loc2_ != null)
         {
            return _loc2_.length;
         }
         return 0;
      }
      
      public function getObjectWithIndexAndType(param1:int, param2:String) : IRoomObjectController
      {
         var _loc4_:* = null;
         var _loc3_:_SafeCls_481 = getObjectsForType(param2,false);
         if(_loc3_ != null)
         {
            return _loc3_.getWithIndex(param1) as IRoomObjectController;
         }
         return null;
      }
      
      public function disposeObject(param1:int) : Boolean
      {
         var _loc4_:String = null;
         var _loc2_:_SafeCls_481 = null;
         var _loc3_:String = String(param1);
         var _loc5_:RoomObject = _SafeStr_4940.remove(_loc3_) as RoomObject;
         if(_loc5_ != null)
         {
            _loc4_ = _loc5_.getType();
            _loc2_ = getObjectsForType(_loc4_,false);
            if(_loc2_ != null)
            {
               _loc2_.remove(_loc3_);
            }
            _loc5_.dispose();
            return true;
         }
         return false;
      }
      
      public function reset() : void
      {
         var _loc2_:int = 0;
         var _loc4_:IRoomObjectController = null;
         var _loc3_:int = 0;
         var _loc1_:_SafeCls_481 = null;
         if(_SafeStr_4940 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _SafeStr_4940.length)
            {
               _loc4_ = _SafeStr_4940.getWithIndex(_loc2_) as IRoomObjectController;
               if(_loc4_ != null)
               {
                  _loc4_.dispose();
               }
               _loc2_++;
            }
            _SafeStr_4940.reset();
         }
         if(_SafeStr_5452 != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _SafeStr_5452.length)
            {
               _loc1_ = _SafeStr_5452.getWithIndex(_loc3_) as _SafeCls_481;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc3_++;
            }
            _SafeStr_5452.reset();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4940 = "_-vS"
 * @identifier _SafeStr_5452 = "_-31t"
 */
