package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.room.utils.IRoomGeometry;
   import com.sulake.room.utils.IVector3d;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class FurniturePlane
   {
      
      private var _SafeStr_7791:int = -1;
      
      private var _SafeStr_7253:Number = 0;
      
      private var _SafeStr_9866:Number = 0;
      
      private var _SafeStr_9657:Number = 0;
      
      private var _SafeStr_7923:Number = 0;
      
      private var _origin:Vector3d = null;
      
      private var _SafeStr_4725:Vector3d = null;
      
      private var _leftSide:Vector3d = null;
      
      private var _rightSide:Vector3d = null;
      
      private var _SafeStr_5969:Vector3d = null;
      
      private var _SafeStr_6105:Vector3d = null;
      
      private var _normal:Vector3d = null;
      
      private var _SafeStr_5659:Boolean = true;
      
      private var _bitmapData:BitmapData = null;
      
      private var _textures:_SafeCls_481 = null;
      
      private var _offset:Point = null;
      
      private var _relativeDepth:Number = 0;
      
      private var _color:uint = 0;
      
      private var _SafeStr_9456:Boolean = false;
      
      private var _SafeStr_4872:String = null;
      
      private var _SafeStr_4850:Vector3d = null;
      
      private var _SafeStr_4784:Vector3d = null;
      
      private var _SafeStr_4706:Vector3d = null;
      
      private var _SafeStr_4781:Vector3d = null;
      
      private var _width:Number = 0;
      
      private var _SafeStr_4970:Number = 0;
      
      public function FurniturePlane(param1:IVector3d, param2:IVector3d, param3:IVector3d)
      {
         super();
         _origin = new Vector3d();
         _SafeStr_4725 = new Vector3d();
         _SafeStr_4725.assign(param1);
         _leftSide = new Vector3d();
         _leftSide.assign(param2);
         _rightSide = new Vector3d();
         _rightSide.assign(param3);
         _SafeStr_5969 = new Vector3d();
         _SafeStr_5969.assign(param2);
         _SafeStr_6105 = new Vector3d();
         _SafeStr_6105.assign(param3);
         _normal = Vector3d.crossProduct(_leftSide,_rightSide);
         if(_normal.length > 0)
         {
            _normal.mul(1 / _normal.length);
         }
         _offset = new Point();
         _SafeStr_4850 = new Vector3d();
         _SafeStr_4784 = new Vector3d();
         _SafeStr_4706 = new Vector3d();
         _SafeStr_4781 = new Vector3d();
         _textures = new _SafeCls_481();
      }
      
      public function get bitmapData() : BitmapData
      {
         if(_SafeStr_5659)
         {
            if(_bitmapData != null)
            {
               return _bitmapData.clone();
            }
         }
         return null;
      }
      
      public function get visible() : Boolean
      {
         return _SafeStr_5659;
      }
      
      public function get offset() : Point
      {
         return _offset;
      }
      
      public function get relativeDepth() : Number
      {
         return _relativeDepth;
      }
      
      public function get color() : uint
      {
         return _color;
      }
      
      public function set color(param1:uint) : void
      {
         _color = param1;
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
      
      public function dispose() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BitmapData = null;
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
               _loc1_ = _textures.getWithIndex(_loc2_) as BitmapData;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _textures.dispose();
            _textures = null;
         }
         _origin = null;
         _SafeStr_4725 = null;
         _leftSide = null;
         _rightSide = null;
         _SafeStr_5969 = null;
         _SafeStr_6105 = null;
         _normal = null;
         _SafeStr_4850 = null;
         _SafeStr_4784 = null;
         _SafeStr_4706 = null;
         _SafeStr_4781 = null;
      }
      
      public function setRotation(param1:Boolean) : void
      {
         if(param1 != _SafeStr_9456)
         {
            if(!param1)
            {
               _leftSide.assign(_SafeStr_5969);
               _rightSide.assign(_SafeStr_6105);
            }
            else
            {
               _leftSide.assign(_SafeStr_5969);
               _leftSide.mul(_SafeStr_6105.length / _SafeStr_5969.length);
               _rightSide.assign(_SafeStr_6105);
               _rightSide.mul(_SafeStr_5969.length / _SafeStr_6105.length);
            }
            _SafeStr_7791 = -1;
            _SafeStr_7253 -= 1;
            _SafeStr_9456 = param1;
            resetTextureCache();
         }
      }
      
      private function cacheTexture(param1:String, param2:BitmapData) : Boolean
      {
         var _loc3_:BitmapData = _textures.remove(param1) as BitmapData;
         if(_loc3_ != null && param2 != _loc3_)
         {
            _loc3_.dispose();
         }
         _textures.add(param1,param2);
         return true;
      }
      
      private function resetTextureCache() : void
      {
         var _loc2_:int = 0;
         var _loc1_:BitmapData = null;
         if(_textures != null)
         {
            _loc2_ = 0;
            while(_loc2_ < _textures.length)
            {
               _loc1_ = _textures.getWithIndex(_loc2_) as BitmapData;
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
               }
               _loc2_++;
            }
            _textures.reset();
         }
      }
      
      private function getTextureIdentifier(param1:IRoomGeometry) : String
      {
         if(param1 == null)
         {
            return null;
         }
         return String(param1.scale);
      }
      
      private function needsNewTexture(param1:IRoomGeometry) : Boolean
      {
         if(param1 == null)
         {
            return false;
         }
         var _loc2_:String = getTextureIdentifier(param1);
         var _loc3_:BitmapData = _textures.getValue(_loc2_) as BitmapData;
         if(_width > 0 && _SafeStr_4970 > 0)
         {
            if(_loc3_ == null)
            {
               return true;
            }
         }
         return false;
      }
      
      private function getTexture(param1:IRoomGeometry, param2:int) : BitmapData
      {
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc4_:IVector3d = null;
         if(param1 == null)
         {
            return null;
         }
         var _loc3_:String = getTextureIdentifier(param1);
         var _loc5_:BitmapData = null;
         if(needsNewTexture(param1))
         {
            _loc6_ = _leftSide.length * param1.scale;
            _loc7_ = _rightSide.length * param1.scale;
            if(_loc6_ < 1)
            {
               _loc6_ = 1;
            }
            if(_loc7_ < 1)
            {
               _loc7_ = 1;
            }
            _loc4_ = param1.getCoordinatePosition(_normal);
            _loc5_ = _textures.getValue(_loc3_) as BitmapData;
            if(_loc5_ == null)
            {
               _loc5_ = new BitmapData(_loc6_,_loc7_,true,0xFF000000 | _color);
               if(_loc5_ != null)
               {
                  cacheTexture(_loc3_,_loc5_);
               }
            }
         }
         else
         {
            _loc5_ = _textures.getValue(_loc3_) as BitmapData;
         }
         if(_loc5_ != null)
         {
            return _loc5_;
         }
         return null;
      }
      
      public function update(param1:IRoomGeometry, param2:int) : Boolean
      {
         var _loc6_:IVector3d = null;
         var _loc3_:Number = NaN;
         var _loc4_:IVector3d = null;
         var _loc5_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:BitmapData = null;
         if(param1 == null || _SafeStr_4725 == null && _origin != null || _leftSide == null || _rightSide == null || _normal == null)
         {
            return false;
         }
         var _loc9_:Boolean = false;
         if(param1.updateId != _SafeStr_7791)
         {
            _SafeStr_7791 = param1.updateId;
            _loc6_ = param1.direction;
            if(_loc6_ != null && (_loc6_.x != _SafeStr_7253 || _loc6_.y != _SafeStr_9866 || _loc6_.z != _SafeStr_9657 || param1.scale != _SafeStr_7923))
            {
               _SafeStr_7253 = _loc6_.x;
               _SafeStr_9866 = _loc6_.y;
               _SafeStr_9657 = _loc6_.z;
               _SafeStr_7923 = param1.scale;
               _loc9_ = true;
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
               updateCorners(param1);
               _loc4_ = param1.getScreenPosition(_origin);
               _loc5_ = _loc4_.z;
               _relativeDepth = _loc7_ = Math.max(_SafeStr_4850.z - _loc5_,_SafeStr_4784.z - _loc5_,_SafeStr_4706.z - _loc5_,_SafeStr_4781.z - _loc5_);
               _SafeStr_5659 = true;
            }
         }
         if(needsNewTexture(param1) || _loc9_)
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
               _bitmapData = new BitmapData(_width,_SafeStr_4970,true,16777215);
               _bitmapData.lock();
            }
            else
            {
               _bitmapData.lock();
               _bitmapData.fillRect(_bitmapData.rect,16777215);
            }
            _loc8_ = getTexture(param1,param2);
            if(_loc8_ != null)
            {
               renderTexture(param1,_loc8_);
            }
            _bitmapData.unlock();
            return true;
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
            if(param2.a == 1 && param2.d == 1 && param2.c == 0 && param2.b != 0 && Math.abs(param2.b) <= 1)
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
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeStr_4706 = "_-B1y"
 * @identifier _SafeStr_4725 = "_-aW"
 * @identifier _SafeStr_4781 = "_-Iw"
 * @identifier _SafeStr_4784 = "_-Vy"
 * @identifier _SafeStr_4850 = "_-vP"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_4970 = "_-12n"
 * @identifier _SafeStr_5659 = "_-T1w"
 * @identifier _SafeStr_5969 = "_-B2y"
 * @identifier _SafeStr_6105 = "_-9j"
 * @identifier _SafeStr_7253 = "_-K1H"
 * @identifier _SafeStr_7791 = "_-h1e"
 * @identifier _SafeStr_7923 = "_-VA"
 * @identifier _SafeStr_9456 = "_-X1A"
 * @identifier _SafeStr_9657 = "_-32P"
 * @identifier _SafeStr_9866 = "_-Xi"
 */
