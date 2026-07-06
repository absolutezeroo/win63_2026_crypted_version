package com.sulake.room.renderer
{
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.utils.RoomGeometry;
   import flash.utils.getTimer;
   
   [SecureSWF(rename="true")]
   public class _SafeCls_2253 implements IRoomRenderer, _SafeCls_2252
   {
      
      private var _SafeStr_4940:_SafeCls_481;
      
      private var _canvases:_SafeCls_481;
      
      private var _SafeStr_4617:_SafeCls_50;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_8957:String = null;
      
      public function _SafeCls_2253(param1:_SafeCls_50)
      {
         super();
         _SafeStr_4940 = new _SafeCls_481();
         _canvases = new _SafeCls_481();
         if(param1 != null)
         {
            _SafeStr_4617 = param1;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get roomObjectVariableAccurateZ() : String
      {
         return _SafeStr_8957;
      }
      
      public function set roomObjectVariableAccurateZ(param1:String) : void
      {
         _SafeStr_8957 = param1;
      }
      
      public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:_SafeCls_3073 = null;
         if(disposed)
         {
            return;
         }
         if(_canvases != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _canvases.length)
            {
               _loc1_ = _canvases.getWithIndex(_loc2_) as _SafeCls_3073;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _canvases.dispose();
            _canvases = null;
         }
         if(_SafeStr_4940 != null)
         {
            _SafeStr_4940.dispose();
            _SafeStr_4940 = null;
         }
         if(_SafeStr_4617 != null)
         {
            _SafeStr_4617 = null;
         }
         _disposed = true;
      }
      
      public function reset() : void
      {
         _SafeStr_4940.reset();
      }
      
      public function getRoomObjectIdentifier(param1:IRoomObject) : String
      {
         if(param1 != null)
         {
            return String(param1.getInstanceId());
         }
         return null;
      }
      
      public function feedRoomObject(param1:IRoomObject) : void
      {
         if(param1 == null)
         {
            return;
         }
         _SafeStr_4940.add(getRoomObjectIdentifier(param1),param1);
      }
      
      public function removeRoomObject(param1:IRoomObject) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_3073 = null;
         var _loc4_:String = getRoomObjectIdentifier(param1);
         _SafeStr_4940.remove(_loc4_);
         _loc3_ = 0;
         while(_loc3_ < _canvases.length)
         {
            _loc2_ = _canvases.getWithIndex(_loc3_) as _SafeCls_3073;
            if(_loc2_ != null)
            {
               _loc2_.roomObjectRemoved(_loc4_);
            }
            _loc3_++;
         }
      }
      
      public function getRoomObject(param1:String) : IRoomObject
      {
         return _SafeStr_4940.getValue(param1) as IRoomObject;
      }
      
      public function getRoomObjectWithIndex(param1:int) : IRoomObject
      {
         return _SafeStr_4940.getWithIndex(param1) as IRoomObject;
      }
      
      public function getRoomObjectIdWithIndex(param1:int) : String
      {
         return _SafeStr_4940.getKey(param1) as String;
      }
      
      public function getRoomObjectCount() : int
      {
         return _SafeStr_4940.length;
      }
      
      public function render() : void
      {
         var _loc3_:int = 0;
         var _loc2_:IRoomRenderingCanvas = null;
         var _loc1_:int = getTimer();
         ErrorReportStorage.addDebugData("Canvas count",String(_canvases.length));
         _loc3_ = _canvases.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _canvases.getWithIndex(_loc3_) as IRoomRenderingCanvas;
            if(_loc2_ != null)
            {
               _loc2_.render(_loc1_);
            }
            _loc3_--;
         }
      }
      
      public function createCanvas(param1:int, param2:int, param3:int, param4:int) : IRoomRenderingCanvas
      {
         var _loc6_:RoomGeometry = null;
         var _loc5_:IRoomRenderingCanvas = _canvases.getValue(String(param1)) as IRoomRenderingCanvas;
         if(_loc5_ != null)
         {
            _loc5_.initialize(param2,param3);
            _loc6_ = _loc5_.geometry as RoomGeometry;
            if(_loc6_)
            {
               _loc6_.scale = param4;
            }
            return _loc5_;
         }
         _loc5_ = createCanvasInstance(param1,param2,param3,param4);
         _canvases.add(String(param1),_loc5_);
         return _loc5_;
      }
      
      protected function createCanvasInstance(param1:int, param2:int, param3:int, param4:int) : IRoomRenderingCanvas
      {
         return new _SafeCls_3074(this,param1,param2,param3,param4);
      }
      
      public function getCanvas(param1:int) : IRoomRenderingCanvas
      {
         return _canvases.getValue(String(param1)) as IRoomRenderingCanvas;
      }
      
      public function disposeCanvas(param1:int) : Boolean
      {
         var _loc2_:_SafeCls_3073 = _canvases.remove(String(param1)) as _SafeCls_3073;
         if(_loc2_ != null)
         {
            _loc2_.dispose();
         }
         return false;
      }
      
      public function update(param1:uint) : void
      {
         var _loc3_:int = 0;
         var _loc2_:_SafeCls_3073 = null;
         render();
         _loc3_ = _canvases.length - 1;
         while(_loc3_ >= 0)
         {
            _loc2_ = _canvases.getWithIndex(_loc3_) as _SafeCls_3073;
            if(_loc2_ != null)
            {
               _loc2_.update();
            }
            _loc3_--;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2252 = "_-M1q"
 * @identifier _SafeCls_2253 = "_-o1u"
 * @identifier _SafeCls_3073 = "_-M1P"
 * @identifier _SafeCls_3074 = "_-A2E"
 * @identifier _SafeStr_4617 = "_-Q15"
 * @identifier _SafeStr_4940 = "_-vS"
 * @identifier _SafeStr_8957 = "_-x1M"
 */
