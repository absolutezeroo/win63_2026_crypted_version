package com.sulake.habbo.room.object.visualization.room
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.utils.memory.SharedBitmapData;
   import com.sulake.habbo.room.object.visualization.room.mask.PlaneMask;
   import com.sulake.habbo.room.object.visualization.room.mask.PlaneMaskManager;
   import com.sulake.habbo.room.object.visualization.room.rasterizer._SafeCls_2422;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.PlaneMaterialCell;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.PlaneMaterialCellColumn;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.PlaneMaterialCellMatrix;
   import com.sulake.habbo.room.object.visualization.room.rasterizer.basic.PlaneVisualizationLayer;
   import com.sulake.habbo.room.object.visualization.room.utils.PlaneBitmapData;
   import com.sulake.habbo.room.object.visualization.room.utils.Randomizer;
   import com.sulake.habbo.utils.Canvas;
   import com.sulake.room.object.visualization.IRoomPlane;
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class RoomPlane implements IRoomPlane
   {
      
      public static const _SafeStr_11447:int = 0;
      
      public static const _SafeStr_10371:int = 1;
      
      public static const _SafeStr_10337:int = 2;
      
      public static const TYPE_LANDSCAPE:int = 3;
      
      private static var _SafeStr_9142:int = 1;
      
      private static const ZERO_POINT:Point = new Point(0,0);
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_8721:int = 0;
      
      private var _origin:Vector3d = null;
      
      private var _SafeStr_4725:Vector3d = null;
      
      private var _leftSide:Vector3d = null;
      
      private var _rightSide:Vector3d = null;
      
      private var _normal:Vector3d = null;
      
      private var _secondaryNormals:Array;
      
      private var _SafeStr_7791:int = -1;
      
      private var _SafeStr_4778:int = 0;
      
      private var _SafeStr_5659:Boolean = false;
      
      private var _bitmapData:BitmapData = null;
      
      private var _SafeStr_7953:Boolean = true;
      
      private var _offset:Point = null;
      
      private var _relativeDepth:Number = 0;
      
      private var _color:uint = 0;
      
      private var _SafeStr_6129:_SafeCls_2422 = null;
      
      private var _SafeStr_6110:PlaneMaskManager = null;
      
      private var _SafeStr_4872:String = null;
      
      private var _SafeStr_9950:int = 0;
      
      private var _SafeStr_9055:Number = 0;
      
      private var _SafeStr_9186:Number = 0;
      
      private var _SafeStr_8976:Number = 0;
      
      private var _SafeStr_9891:Number = 0;
      
      private var _textures:_SafeCls_481 = null;
      
      private var _SafeStr_5050:PlaneBitmapData = null;
      
      private var _SafeStr_6207:Boolean = false;
      
      private var _SafeStr_4913:Array;
      
      private var _SafeStr_5178:Array;
      
      private var _SafeStr_4894:Boolean = false;
      
      private var _SafeStr_4637:BitmapData = null;
      
      private var _SafeStr_4785:BitmapData = null;
      
      private var _SafeStr_6210:Array;
      
      private var _SafeStr_7184:Array;
      
      private var _SafeStr_4850:Vector3d = null;
      
      private var _SafeStr_4784:Vector3d = null;
      
      private var _SafeStr_4706:Vector3d = null;
      
      private var _SafeStr_4781:Vector3d = null;
      
      private var _width:Number = 0;
      
      private var _SafeStr_4970:Number = 0;
      
      private var _SafeStr_6445:Boolean = true;
      
      private var _extraDepth:Number = 0;
      
      private var _SafeStr_10111:Boolean = false;
      
      public function RoomPlane(param1:IVector3d, param2:IVector3d, param3:IVector3d, param4:IVector3d, param5:int, param6:Boolean, param7:Array, param8:int, param9:Number = 0, param10:Number = 0, param11:Number = 0, param12:Number = 0)
      {
         var _loc14_:int = 0;
         var _loc15_:IVector3d = null;
         var _loc13_:Vector3d = null;
         _secondaryNormals = [];
         _SafeStr_4913 = [];
         _SafeStr_5178 = [];
         _SafeStr_6210 = [];
         _SafeStr_7184 = [];
         super();
         _SafeStr_8721 = param8;
         _origin = new Vector3d();
         _origin.assign(param1);
         _SafeStr_4725 = new Vector3d();
         _SafeStr_4725.assign(param2);
         _leftSide = new Vector3d();
         _leftSide.assign(param3);
         _rightSide = new Vector3d();
         _rightSide.assign(param4);
         _normal = Vector3d.crossProduct(_leftSide,_rightSide);
         if(_normal.length > 0)
         {
            _normal.mul(1 / _normal.length);
         }
         if(param7 != null)
         {
            _loc14_ = 0;
            while(_loc14_ < param7.length)
            {
               _loc15_ = param7[_loc14_] as IVector3d;
               if(_loc15_ != null)
               {
                  _loc13_ = new Vector3d();
                  _loc13_.assign(_loc15_);
                  _secondaryNormals.push(_loc13_);
               }
               _loc14_++;
            }
         }
         _offset = new Point();
         _SafeStr_4778 = param5;
         _textures = new _SafeCls_481();
         _SafeStr_4850 = new Vector3d();
         _SafeStr_4784 = new Vector3d();
         _SafeStr_4706 = new Vector3d();
         _SafeStr_4781 = new Vector3d();
         _SafeStr_9055 = param9;
         _SafeStr_9186 = param10;
         _SafeStr_8976 = param11;
         _SafeStr_9891 = param12;
         _SafeStr_6207 = param6;
         _SafeStr_9950 = _SafeStr_9142++;
      }
      
      private static function blend(param1:uint, param2:uint) : uint
      {
         return Canvas.colorize(param2,param1 | 0xFF000000) & 0xFFFFFF;
      }
      
      public function set canBeVisible(param1:Boolean) : void
      {
         if(param1 != _SafeStr_6445)
         {
            if(!_SafeStr_6445)
            {
               resetTextureCache();
            }
            _SafeStr_6445 = param1;
         }
      }
      
      public function get canBeVisible() : Boolean
      {
         return _SafeStr_6445;
      }
      
      public function cloneBitmapData() : BitmapData
      {
         var _loc1_:BitmapData = null;
         if(visible)
         {
            if(_bitmapData != null)
            {
               try
               {
                  _loc1_ = _bitmapData.clone();
               }
               catch(e:Error)
               {
                  return null;
               }
            }
         }
         return _loc1_;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5659 && _SafeStr_6445;
      }
      
      public function get offset() : Point
      {
         return _offset;
      }
      
      public function get relativeDepth() : Number
      {
         return _relativeDepth + _extraDepth;
      }
      
      public function set extraDepth(param1:Number) : void
      {
         this._extraDepth = param1;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function set color(param1:uint) : void
      {
         _color = param1;
      }
      
      public function get type() : int
      {
         return _SafeStr_4778;
      }
      
      public function get leftSide() : IVector3d
      {
         return _leftSide;
      }
      
      public function get rightSide() : IVector3d
      {
         return _rightSide;
      }
      
      public function get location() : IVector3d
      {
         return _SafeStr_4725;
      }
      
      public function get normal() : IVector3d
      {
         return _normal;
      }
      
      public function get hasTexture() : Boolean
      {
         return _SafeStr_7953;
      }
      
      public function set hasTexture(param1:Boolean) : void
      {
         _SafeStr_7953 = param1;
      }
      
      public function set rasterizer(param1:_SafeCls_2422) : void
      {
         _SafeStr_6129 = param1;
      }
      
      public function set maskManager(param1:PlaneMaskManager) : void
      {
         _SafeStr_6110 = param1;
      }
      
      public function set id(param1:String) : void
      {
         if(param1 != _SafeStr_4872)
         {
            resetTextureCache();
            _SafeStr_4872 = param1;
         }
      }
      
      public function get uniqueId() : int
      {
         return _SafeStr_9950;
      }
      
      public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:PlaneBitmapData = null;
         if(_bitmapData != null)
         {
            _bitmapData.dispose();
            _bitmapData = null;
         }
         if(_textures != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _textures.length)
            {
               _loc1_ = _textures.getWithIndex(_loc2_) as PlaneBitmapData;
               if(_loc1_ != null)
               {
                  if(_loc1_.bitmap != null)
                  {
                     _loc1_.bitmap.dispose();
                  }
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _textures.dispose();
            _textures = null;
         }
         _SafeStr_5050 = null;
         _SafeStr_4725 = null;
         _origin = null;
         _leftSide = null;
         _rightSide = null;
         _normal = null;
         _SafeStr_6129 = null;
         _SafeStr_4850 = null;
         _SafeStr_4784 = null;
         _SafeStr_4706 = null;
         _SafeStr_4781 = null;
         _SafeStr_4913 = null;
         _SafeStr_5178 = null;
         if(_SafeStr_4637 != null)
         {
            _SafeStr_4637.dispose();
            _SafeStr_4637 = null;
         }
         if(_SafeStr_4785 != null)
         {
            _SafeStr_4785.dispose();
            _SafeStr_4785 = null;
         }
         _disposed = true;
      }
      
      public function copyBitmapData(param1:BitmapData) : BitmapData
      {
         if(visible)
         {
            if(_bitmapData != null && param1 != null)
            {
               if(_bitmapData.width == param1.width && _bitmapData.height == param1.height)
               {
                  param1.copyPixels(_bitmapData,_bitmapData.rect,ZERO_POINT);
                  return param1;
               }
            }
         }
         return null;
      }
      
      private function cacheTexture(param1:String, param2:PlaneBitmapData) : Boolean
      {
         var _loc3_:PlaneBitmapData = _textures.remove(param1) as PlaneBitmapData;
         if(_loc3_ != null)
         {
            if(param2 != null && param2.bitmap != _loc3_.bitmap)
            {
               _loc3_.bitmap.dispose();
            }
            _loc3_.dispose();
         }
         _SafeStr_5050 = param2;
         _textures.add(param1,param2);
         return true;
      }
      
      private function resetTextureCache(param1:BitmapData = null) : void
      {
         var _loc3_:int = 0;
         var _loc2_:PlaneBitmapData = null;
         if(_textures != null)
         {
            _loc3_ = 0;
            while(_loc3_ < _textures.length)
            {
               _loc2_ = _textures.getWithIndex(_loc3_) as PlaneBitmapData;
               if(_loc2_ != null)
               {
                  if(_loc2_.bitmap != null && _loc2_.bitmap != param1)
                  {
                     _loc2_.bitmap.dispose();
                  }
                  _loc2_.dispose();
               }
               _loc3_++;
            }
            _textures.reset();
         }
         _SafeStr_5050 = null;
      }
      
      private function getTextureIdentifier(param1:Number) : String
      {
         if(_SafeStr_6129 != null)
         {
            return _SafeStr_6129.getTextureIdentifier(param1,normal);
         }
         return String(param1);
      }
      
      private function needsNewTexture(param1:IRoomGeometry, param2:int) : Boolean
      {
         var _loc3_:String = null;
         if(param1 == null)
         {
            return false;
         }
         var _loc4_:PlaneBitmapData = _SafeStr_5050;
         if(_loc4_ == null)
         {
            _loc3_ = getTextureIdentifier(param1.scale);
            _loc4_ = _textures.getValue(_loc3_) as PlaneBitmapData;
         }
         updateMaskChangeStatus();
         if(_SafeStr_6445 && (_loc4_ == null || _loc4_.timeStamp >= 0 && param2 > _loc4_.timeStamp || _SafeStr_4894))
         {
            return true;
         }
         return false;
      }
      
      private function getTexture(param1:IRoomGeometry, param2:int) : BitmapData
      {
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc4_:IVector3d = null;
         var _loc6_:BitmapData = null;
         var _loc5_:BitmapData = null;
         if(param1 == null)
         {
            return null;
         }
         var _loc7_:PlaneBitmapData = null;
         var _loc3_:String = null;
         if(needsNewTexture(param1,param2))
         {
            _loc8_ = _leftSide.length * param1.scale;
            _loc9_ = _rightSide.length * param1.scale;
            _loc4_ = param1.getCoordinatePosition(_normal);
            _loc3_ = getTextureIdentifier(param1.scale);
            if(_SafeStr_5050 != null)
            {
               _loc7_ = _SafeStr_5050;
            }
            else
            {
               _loc7_ = _textures.getValue(_loc3_) as PlaneBitmapData;
            }
            _loc6_ = null;
            if(_loc7_ != null)
            {
               _loc6_ = _loc7_.bitmap;
            }
            if(_SafeStr_6129 != null)
            {
               _loc7_ = _SafeStr_6129.render(_loc6_,_SafeStr_4872,_loc8_,_loc9_,param1.scale,_loc4_,_SafeStr_7953,_SafeStr_9055,_SafeStr_9186,_SafeStr_8976,_SafeStr_9891,param2);
               if(_loc7_ != null)
               {
                  if(_loc6_ != null && _loc7_.bitmap != _loc6_)
                  {
                     _loc6_.dispose();
                  }
               }
            }
            else
            {
               _loc5_ = new BitmapData(_loc8_,_loc9_,true,0xFF000000 | _color);
               _loc7_ = new PlaneBitmapData(_loc5_,-1);
            }
            if(_loc7_ != null)
            {
               updateMask(_loc7_.bitmap,param1);
               cacheTexture(_loc3_,_loc7_);
            }
         }
         else if(_SafeStr_5050 != null)
         {
            _loc7_ = _SafeStr_5050;
         }
         else
         {
            _loc3_ = getTextureIdentifier(param1.scale);
            _loc7_ = _textures.getValue(_loc3_) as PlaneBitmapData;
         }
         if(_loc7_ != null)
         {
            _SafeStr_5050 = _loc7_;
            return _loc7_.bitmap;
         }
         return null;
      }
      
      private function resolveMasks(param1:IRoomGeometry) : PlaneDrawingData
      {
         var _loc8_:int = 0;
         var _loc10_:PlaneMask = null;
         var _loc5_:String = null;
         var _loc4_:IVector3d = null;
         var _loc11_:_SafeCls_3904 = null;
         var _loc9_:Point = null;
         if(!_SafeStr_6207)
         {
            return null;
         }
         var _loc7_:RoomPlaneBitmapMask = null;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc6_:PlaneDrawingData = new PlaneDrawingData();
         _loc8_ = 0;
         while(_loc8_ < _SafeStr_4913.length)
         {
            _loc7_ = _SafeStr_4913[_loc8_] as RoomPlaneBitmapMask;
            if(_loc7_ != null)
            {
               _loc10_ = _SafeStr_6110.getMask(_loc7_.type);
               if(_loc10_ != null)
               {
                  _loc5_ = _loc10_.getAssetName(param1.scale);
                  if(_loc5_ != null)
                  {
                     _loc4_ = param1.getCoordinatePosition(_normal);
                     _loc11_ = _loc10_.getGraphicAsset(param1.scale,_loc4_);
                     if(_loc11_ != null)
                     {
                        _loc2_ = _SafeStr_4637.width * (1 - _loc7_.leftSideLoc / _leftSide.length);
                        _loc3_ = _SafeStr_4637.height * (1 - _loc7_.rightSideLoc / _rightSide.length);
                        _loc9_ = new Point(_loc2_ + _loc11_.offsetX,_loc3_ + _loc11_.offsetY);
                        _loc6_.addMask(_loc5_,_loc9_,_loc11_.flipH,_loc11_.flipV);
                     }
                  }
               }
            }
            _loc8_++;
         }
         return _loc6_;
      }
      
      private function screenWidth(param1:IRoomGeometry) : int
      {
         var _loc2_:Point = param1.getScreenPoint(new Vector3d(0,0,0));
         var _loc3_:Point = param1.getScreenPoint(new Vector3d(0,1,0));
         return Math.round(_leftSide.length * Math.abs(_loc2_.x - _loc3_.x));
      }
      
      public function getDrawingDatas(param1:IRoomGeometry) : Array
      {
         var _loc5_:PlaneDrawingData = null;
         var _loc4_:PlaneDrawingData = null;
         var _loc11_:Array = null;
         var _loc10_:PlaneVisualizationLayer = null;
         var _loc7_:int = 0;
         var _loc2_:IVector3d = null;
         var _loc8_:PlaneMaterialCellMatrix = null;
         var _loc3_:Array = null;
         var _loc12_:String = null;
         var _loc13_:Array = [];
         if(_SafeStr_5659)
         {
            _loc5_ = null;
            try
            {
               _loc5_ = resolveMasks(param1);
               _loc11_ = _SafeStr_6129.getLayers(_SafeStr_4872);
               _loc7_ = 0;
               while(_loc7_ < _loc11_.length)
               {
                  _loc10_ = _loc11_[_loc7_] as PlaneVisualizationLayer;
                  if(_loc10_ != null)
                  {
                     if(_SafeStr_7953 && _loc10_.getMaterial() != null)
                     {
                        _loc2_ = param1.getCoordinatePosition(_normal);
                        _loc8_ = _loc10_.getMaterial().getMaterialCellMatrix(_loc2_);
                        _loc4_ = new PlaneDrawingData(_loc5_,blend(_color,_loc10_.getColor()),_loc8_.isBottomAligned());
                        Randomizer.setSeed(_SafeStr_8721);
                        for each(var _loc6_ in _loc8_.getColumns(screenWidth(param1)))
                        {
                           _loc3_ = [];
                           for each(var _loc9_ in _loc6_.getCells())
                           {
                              _loc12_ = _loc9_.getAssetName(_loc2_);
                              if(_loc12_ != null)
                              {
                                 _loc3_.push(_loc12_);
                              }
                           }
                           if(_loc3_.length > 0)
                           {
                              if(!_loc6_.isRepeated())
                              {
                                 _loc3_.push("");
                              }
                              _loc4_.addAssetColumn(_loc3_);
                           }
                        }
                        if(_loc4_.assetNameColumns.length > 0)
                        {
                           _loc13_.push(_loc4_);
                        }
                     }
                     else
                     {
                        _loc4_ = new PlaneDrawingData(_loc5_,blend(_color,_loc10_.getColor()));
                        _loc13_.push(_loc4_);
                     }
                  }
                  _loc7_++;
               }
            }
            catch(e:Error)
            {
               _SafeCls_51.log("Error in getting RoomPlane drawing data.",e);
            }
            if(_loc13_.length == 0)
            {
               _loc13_.push(new PlaneDrawingData(_loc5_,_color));
            }
         }
         return _loc13_;
      }
      
      private function addOutlines(param1:PlaneBitmapData) : void
      {
      }
      
      public function update(param1:IRoomGeometry, param2:int) : Boolean
      {
         var _loc3_:Number = NaN;
         var _loc8_:int = 0;
         var _loc4_:IVector3d = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:BitmapData = null;
         if(param1 == null || _disposed)
         {
            return false;
         }
         var _loc9_:Boolean = false;
         if(_SafeStr_7791 != param1.updateId)
         {
            _loc9_ = true;
         }
         if(!_loc9_ || !_SafeStr_6445)
         {
            if(!visible)
            {
               return false;
            }
         }
         if(_loc9_)
         {
            _SafeStr_5050 = null;
            _loc3_ = 0;
            _loc3_ = Vector3d.cosAngle(param1.directionAxis,normal);
            if(_loc3_ > -0.001)
            {
               if(_SafeStr_5659)
               {
                  _SafeStr_5659 = false;
                  return true;
               }
               return false;
            }
            _loc8_ = 0;
            while(_loc8_ < _secondaryNormals.length)
            {
               _loc3_ = Vector3d.cosAngle(param1.directionAxis,_secondaryNormals[_loc8_]);
               if(_loc3_ > -0.001)
               {
                  if(_SafeStr_5659)
                  {
                     _SafeStr_5659 = false;
                     return true;
                  }
                  return false;
               }
               _loc8_++;
            }
            updateCorners(param1);
            _loc4_ = param1.getScreenPosition(_origin);
            _loc5_ = _loc4_.z;
            _loc6_ = Math.max(_SafeStr_4850.z,_SafeStr_4784.z,_SafeStr_4706.z,_SafeStr_4781.z) - _loc5_;
            if(_SafeStr_4778 == 2)
            {
               _loc6_ -= (_SafeStr_4725.z + Math.min(0,_leftSide.z,_rightSide.z)) * 8;
            }
            if(_SafeStr_4778 == 3)
            {
               _loc6_ += 0.02;
            }
            _relativeDepth = _loc6_;
            _SafeStr_5659 = true;
            _SafeStr_7791 = param1.updateId;
         }
         if(_loc9_ || needsNewTexture(param1,param2))
         {
            if(_bitmapData == null || _width != _bitmapData.width || _SafeStr_4970 != _bitmapData.height)
            {
               if(_bitmapData != null)
               {
                  _bitmapData.dispose();
                  _bitmapData = null;
                  if(_width < 1 || _SafeStr_4970 < 1)
                  {
                     return true;
                  }
               }
               else if(_width < 1 || _SafeStr_4970 < 1)
               {
                  return false;
               }
               try
               {
                  _bitmapData = new SharedBitmapData(_width,_SafeStr_4970,true,16777215,false);
               }
               catch(e:Error)
               {
                  _bitmapData = null;
                  dispose();
               }
               if(_bitmapData == null)
               {
                  return false;
               }
               _bitmapData.lock();
            }
            else
            {
               _bitmapData.lock();
               _bitmapData.fillRect(_bitmapData.rect,16777215);
            }
            Randomizer.setSeed(_SafeStr_8721);
            _loc7_ = getTexture(param1,param2);
            if(_loc7_ != null)
            {
               renderTexture(param1,_loc7_);
               _bitmapData.unlock();
               return _loc7_ || _loc9_;
            }
            dispose();
            return false;
         }
         return false;
      }
      
      private function updateCorners(param1:IRoomGeometry) : void
      {
         _SafeStr_4850.assign(param1.getScreenPosition(_SafeStr_4725));
         _SafeStr_4784.assign(param1.getScreenPosition(Vector3d.sum(_SafeStr_4725,_rightSide)));
         _SafeStr_4706.assign(param1.getScreenPosition(Vector3d.sum(Vector3d.sum(_SafeStr_4725,_leftSide),_rightSide)));
         _SafeStr_4781.assign(param1.getScreenPosition(Vector3d.sum(_SafeStr_4725,_leftSide)));
         _offset = param1.getScreenPoint(_origin);
         _SafeStr_4850.x = Math.round(_SafeStr_4850.x);
         _SafeStr_4850.y = Math.round(_SafeStr_4850.y);
         _SafeStr_4784.x = Math.round(_SafeStr_4784.x);
         _SafeStr_4784.y = Math.round(_SafeStr_4784.y);
         _SafeStr_4706.x = Math.round(_SafeStr_4706.x);
         _SafeStr_4706.y = Math.round(_SafeStr_4706.y);
         _SafeStr_4781.x = Math.round(_SafeStr_4781.x);
         _SafeStr_4781.y = Math.round(_SafeStr_4781.y);
         _offset.x = Math.round(_offset.x);
         _offset.y = Math.round(_offset.y);
         var _loc3_:Number = Math.min(_SafeStr_4850.x,_SafeStr_4784.x,_SafeStr_4706.x,_SafeStr_4781.x);
         var _loc5_:Number = Math.max(_SafeStr_4850.x,_SafeStr_4784.x,_SafeStr_4706.x,_SafeStr_4781.x);
         var _loc2_:Number = Math.min(_SafeStr_4850.y,_SafeStr_4784.y,_SafeStr_4706.y,_SafeStr_4781.y);
         var _loc4_:Number = Math.max(_SafeStr_4850.y,_SafeStr_4784.y,_SafeStr_4706.y,_SafeStr_4781.y);
         _loc5_ -= _loc3_;
         _offset.x -= _loc3_;
         _SafeStr_4850.x -= _loc3_;
         _SafeStr_4784.x -= _loc3_;
         _SafeStr_4706.x -= _loc3_;
         _SafeStr_4781.x -= _loc3_;
         _loc4_ -= _loc2_;
         _offset.y -= _loc2_;
         _SafeStr_4850.y -= _loc2_;
         _SafeStr_4784.y -= _loc2_;
         _SafeStr_4706.y -= _loc2_;
         _SafeStr_4781.y -= _loc2_;
         _width = _loc5_;
         _SafeStr_4970 = _loc4_;
      }
      
      private function renderTexture(param1:IRoomGeometry, param2:BitmapData) : void
      {
         if(_SafeStr_4850 == null || _SafeStr_4784 == null || _SafeStr_4706 == null || _SafeStr_4781 == null || param2 == null || _bitmapData == null)
         {
            return;
         }
         var _loc8_:Number = _SafeStr_4781.x - _SafeStr_4706.x;
         var _loc10_:Number = _SafeStr_4781.y - _SafeStr_4706.y;
         var _loc4_:Number = _SafeStr_4784.x - _SafeStr_4706.x;
         var _loc3_:Number = _SafeStr_4784.y - _SafeStr_4706.y;
         if(_SafeStr_4778 == 1 || _SafeStr_4778 == 3)
         {
            if(Math.abs(_loc4_ - param2.width) <= 1)
            {
               _loc4_ = param2.width;
            }
            if(Math.abs(_loc3_ - param2.width) <= 1)
            {
               _loc3_ = param2.width;
            }
            if(Math.abs(_loc8_ - param2.height) <= 1)
            {
               _loc8_ = param2.height;
            }
            if(Math.abs(_loc10_ - param2.height) <= 1)
            {
               _loc10_ = param2.height;
            }
         }
         var _loc5_:Number = _loc4_ / param2.width;
         var _loc6_:Number = _loc3_ / param2.width;
         var _loc7_:Number = _loc8_ / param2.height;
         var _loc9_:Number = _loc10_ / param2.height;
         var _loc11_:Matrix = new Matrix();
         _loc11_.a = _loc5_;
         _loc11_.b = _loc6_;
         _loc11_.c = _loc7_;
         _loc11_.d = _loc9_;
         _loc11_.translate(_SafeStr_4706.x,_SafeStr_4706.y);
         draw(param2,_loc11_);
      }
      
      private function draw(param1:BitmapData, param2:Matrix) : void
      {
         var _loc4_:int = 0;
         var _loc7_:* = 0;
         var _loc3_:Number = NaN;
         var _loc6_:int = 0;
         var _loc5_:int = 0;
         if(_bitmapData != null)
         {
            if(param2.a == 1 && param2.d == 1 && param2.c == 0 && param2.b != 0 && Math.abs(param2.b) <= 1 && (_SafeStr_4778 == 1 || _SafeStr_4778 == 3))
            {
               _loc4_ = 0;
               _loc7_ = 0;
               _loc3_ = 0;
               _loc6_ = 0;
               if(param2.b > 0)
               {
                  param2.ty++;
               }
               _loc5_ = 0;
               while(_loc4_ < param1.width)
               {
                  _loc4_++;
                  _loc3_ += Math.abs(param2.b);
                  if(_loc3_ >= 1)
                  {
                     _bitmapData.copyPixels(param1,new Rectangle(_loc7_ + _loc6_,0,_loc4_ - _loc7_,param1.height),new Point(param2.tx + _loc7_,param2.ty + _loc5_),null,null,true);
                     _loc7_ = _loc4_;
                     if(param2.b > 0)
                     {
                        _loc5_++;
                     }
                     else
                     {
                        _loc5_--;
                     }
                     _loc3_ = 0;
                  }
               }
               if(_loc3_ > 0)
               {
                  _bitmapData.copyPixels(param1,new Rectangle(_loc7_,0,_loc4_ - _loc7_,param1.height),new Point(param2.tx + _loc7_,param2.ty + _loc5_),null,null,true);
               }
               return;
            }
            _bitmapData.draw(param1,param2,null,null,null,false);
         }
      }
      
      public function resetBitmapMasks() : void
      {
         if(_disposed)
         {
            return;
         }
         if(_SafeStr_6207)
         {
            if(_SafeStr_4913.length == 0)
            {
               return;
            }
            _SafeStr_4894 = true;
            _SafeStr_4913 = [];
         }
      }
      
      public function addBitmapMask(param1:String, param2:Number, param3:Number) : Boolean
      {
         var _loc5_:RoomPlaneBitmapMask = null;
         var _loc4_:int = 0;
         if(_SafeStr_6207)
         {
            _loc5_ = null;
            _loc4_ = 0;
            while(_loc4_ < _SafeStr_4913.length)
            {
               _loc5_ = _SafeStr_4913[_loc4_] as RoomPlaneBitmapMask;
               if(_loc5_ != null)
               {
                  if(_loc5_.type == param1 && _loc5_.leftSideLoc == param2 && _loc5_.rightSideLoc == param3)
                  {
                     return false;
                  }
               }
               _loc4_++;
            }
            _loc5_ = new RoomPlaneBitmapMask(param1,param2,param3);
            _SafeStr_4913.push(_loc5_);
            _SafeStr_4894 = true;
            return true;
         }
         return false;
      }
      
      public function resetRectangleMasks() : void
      {
         if(_SafeStr_6207)
         {
            if(_SafeStr_5178.length == 0)
            {
               return;
            }
            _SafeStr_4894 = true;
            _SafeStr_5178 = [];
         }
      }
      
      public function addRectangleMask(param1:Number, param2:Number, param3:Number, param4:Number) : Boolean
      {
         var _loc6_:RoomPlaneRectangleMask = null;
         var _loc5_:int = 0;
         if(_SafeStr_6207)
         {
            _loc6_ = null;
            _loc5_ = 0;
            while(_loc5_ < _SafeStr_5178.length)
            {
               _loc6_ = _SafeStr_5178[_loc5_] as RoomPlaneRectangleMask;
               if(_loc6_ != null)
               {
                  if(_loc6_.leftSideLoc == param1 && _loc6_.rightSideLoc == param2 && _loc6_.leftSideLength == param3 && _loc6_.rightSideLength == param4)
                  {
                     return false;
                  }
               }
               _loc5_++;
            }
            _loc6_ = new RoomPlaneRectangleMask(param1,param2,param3,param4);
            _SafeStr_5178.push(_loc6_);
            _SafeStr_4894 = true;
            return true;
         }
         return false;
      }
      
      private function updateMaskChangeStatus() : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:RoomPlaneBitmapMask = null;
         if(!_SafeStr_4894)
         {
            return;
         }
         var _loc4_:int = 0;
         var _loc6_:int = 0;
         var _loc5_:Boolean = true;
         var _loc7_:RoomPlaneBitmapMask = null;
         if(_SafeStr_4913.length == _SafeStr_6210.length)
         {
            _loc4_;
            while(_loc4_ < _SafeStr_4913.length)
            {
               _loc7_ = _SafeStr_4913[_loc4_] as RoomPlaneBitmapMask;
               if(_loc7_ != null)
               {
                  _loc2_ = false;
                  _loc6_;
                  while(_loc6_ < _SafeStr_6210.length)
                  {
                     _loc3_ = _SafeStr_6210[_loc6_] as RoomPlaneBitmapMask;
                     if(_loc3_ != null)
                     {
                        if(_loc3_.type == _loc7_.type && _loc3_.leftSideLoc == _loc7_.leftSideLoc && _loc3_.rightSideLoc == _loc7_.rightSideLoc)
                        {
                           _loc2_ = true;
                           break;
                        }
                     }
                     _loc6_++;
                  }
                  if(!_loc2_)
                  {
                     _loc5_ = false;
                     break;
                  }
               }
               _loc4_++;
            }
         }
         else
         {
            _loc5_ = false;
         }
         if(_SafeStr_5178.length > _SafeStr_7184.length)
         {
            _loc5_ = false;
         }
         if(_loc5_)
         {
            _SafeStr_4894 = false;
         }
      }
      
      private function updateMask(param1:BitmapData, param2:IRoomGeometry) : void
      {
         var _loc3_:IVector3d = null;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc7_:String = null;
         var _loc9_:int = 0;
         var _loc8_:int = 0;
         if(!_SafeStr_6207 || _SafeStr_4913.length == 0 && _SafeStr_5178.length == 0 && !_SafeStr_4894 || _SafeStr_6110 == null)
         {
            return;
         }
         if(param1 == null || param2 == null)
         {
            return;
         }
         var _loc13_:RoomPlaneBitmapMask = null;
         var _loc4_:RoomPlaneRectangleMask = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         updateMaskChangeStatus();
         var _loc12_:Number = param1.width;
         var _loc14_:Number = param1.height;
         if(_SafeStr_4637 == null || _SafeStr_4637.width != _loc12_ || _SafeStr_4637.height != _loc14_)
         {
            if(_SafeStr_4637 != null)
            {
               _SafeStr_4637.dispose();
               _SafeStr_4637 = null;
            }
            try
            {
               _SafeStr_4637 = new BitmapData(_loc12_,_loc14_,true,16777215);
            }
            catch(e:Error)
            {
               _SafeStr_4637 = null;
               return;
            }
            _SafeStr_4894 = true;
         }
         if(_SafeStr_4894)
         {
            _SafeStr_6210 = [];
            _SafeStr_7184 = [];
            if(_SafeStr_4637 != null)
            {
               _SafeStr_4637.fillRect(_SafeStr_4637.rect,16777215);
            }
            resetTextureCache(param1);
            _loc3_ = param2.getCoordinatePosition(_normal);
            _loc10_ = 0;
            _loc11_ = 0;
            _loc5_ = 0;
            while(_loc5_ < _SafeStr_4913.length)
            {
               _loc13_ = _SafeStr_4913[_loc5_] as RoomPlaneBitmapMask;
               if(_loc13_ != null)
               {
                  _loc10_ = _SafeStr_4637.width - _SafeStr_4637.width * _loc13_.leftSideLoc / _leftSide.length;
                  _loc11_ = _SafeStr_4637.height - _SafeStr_4637.height * _loc13_.rightSideLoc / _rightSide.length;
                  _loc7_ = _loc13_.type;
                  _SafeStr_6110.updateMask(_SafeStr_4637,_loc7_,param2.scale,_loc3_,_loc10_,_loc11_);
                  _SafeStr_6210.push(new RoomPlaneBitmapMask(_loc7_,_loc13_.leftSideLoc,_loc13_.rightSideLoc));
               }
               _loc5_++;
            }
            _loc6_ = 0;
            while(_loc6_ < _SafeStr_5178.length)
            {
               _loc4_ = _SafeStr_5178[_loc6_] as RoomPlaneRectangleMask;
               if(_loc4_ != null)
               {
                  _loc10_ = _SafeStr_4637.width - _SafeStr_4637.width * _loc4_.leftSideLoc / _leftSide.length;
                  _loc11_ = _SafeStr_4637.height - _SafeStr_4637.height * _loc4_.rightSideLoc / _rightSide.length;
                  _loc9_ = _SafeStr_4637.width * _loc4_.leftSideLength / _leftSide.length;
                  _loc8_ = _SafeStr_4637.height * _loc4_.rightSideLength / _rightSide.length;
                  _SafeStr_4637.fillRect(new Rectangle(_loc10_ - _loc9_,_loc11_ - _loc8_,_loc9_,_loc8_),4278190080);
                  _SafeStr_7184.push(new RoomPlaneRectangleMask(_loc4_.leftSideLength,_loc4_.rightSideLoc,_loc4_.leftSideLength,_loc4_.rightSideLength));
               }
               _loc6_++;
            }
            _SafeStr_4894 = false;
         }
         combineTextureMask(param1,_SafeStr_4637);
      }
      
      private function combineTextureMask(param1:BitmapData, param2:BitmapData) : void
      {
         if(param1 == null || param2 == null)
         {
            return;
         }
         if(_SafeStr_4785 != null && (_SafeStr_4785.width != param1.width || _SafeStr_4785.height != param1.height))
         {
            _SafeStr_4785.dispose();
            _SafeStr_4785 = null;
         }
         if(_SafeStr_4785 == null)
         {
            try
            {
               _SafeStr_4785 = new BitmapData(param1.width,param1.height,true,4294967295);
            }
            catch(e:Error)
            {
               if(_SafeStr_4785)
               {
                  _SafeStr_4785.dispose();
               }
               _SafeStr_4785 = null;
               return;
            }
         }
         _SafeStr_4785.copyChannel(param1,param1.rect,ZERO_POINT,8,1);
         _SafeStr_4785.draw(param2,null,null,"darken");
         param1.copyChannel(_SafeStr_4785,_SafeStr_4785.rect,ZERO_POINT,1,8);
      }
      
      public function get isHighlighter() : Boolean
      {
         return _SafeStr_10111;
      }
      
      public function set isHighlighter(param1:Boolean) : void
      {
         _SafeStr_10111 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_2422 = "_-X9"
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeStr_4637 = "_-2z"
 * @identifier _SafeStr_4706 = "_-B1y"
 * @identifier _SafeStr_4725 = "_-aW"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_4781 = "_-Iw"
 * @identifier _SafeStr_4784 = "_-Vy"
 * @identifier _SafeStr_4785 = "_-q1o"
 * @identifier _SafeStr_4850 = "_-vP"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4894 = "_-J2f"
 * @identifier _SafeStr_4913 = "_-J10"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_5050 = "_-21z"
 * @identifier _SafeStr_5178 = "_-L1X"
 * @identifier _SafeStr_5659 = "_-T1w"
 * @identifier _SafeStr_6110 = "_-z12"
 * @identifier _SafeStr_6129 = "_-a2b"
 * @identifier _SafeStr_6207 = "_-vb"
 * @identifier _SafeStr_6210 = "_-Wy"
 * @identifier _SafeStr_6445 = "_-Ny"
 * @identifier _SafeStr_7184 = "_-D2D"
 * @identifier _SafeStr_7791 = "_-h1e"
 * @identifier _SafeStr_7953 = "_-S2h"
 * @identifier _SafeStr_8721 = "_-T2B"
 * @identifier _SafeStr_8976 = "_-U2A"
 * @identifier _SafeStr_9055 = "_-g1U"
 * @identifier _SafeStr_9142 = "_-s1"
 * @identifier _SafeStr_9186 = "_-5b"
 * @identifier _SafeStr_9891 = "_-M15"
 * @identifier _SafeStr_9950 = "_-y1p"
 * @identifier _SafeStr_10111 = "_-y1B"
 * @identifier _SafeStr_10337 = "_-O2H"
 * @identifier _SafeStr_10371 = "_-X1o"
 * @identifier _SafeStr_11447 = "_-l6"
 */
