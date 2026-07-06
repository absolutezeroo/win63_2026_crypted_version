package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.room.object.visualization.IRoomObjectSprite;
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.geom.Vector3D;
   
   public class FurnitureParticleSystem
   {
      
      private var _emitters:_SafeCls_481;
      
      private var _visualization:AnimatedFurnitureVisualization;
      
      private var _SafeStr_7525:int;
      
      private var _SafeStr_8529:int;
      
      private var _offsetY:int;
      
      private var _SafeStr_4675:FurnitureParticleSystemEmitter;
      
      private var _SafeStr_4644:BitmapData;
      
      private var _SafeStr_4969:IRoomObjectSprite;
      
      private var _SafeStr_6100:Boolean = false;
      
      private var _SafeStr_8880:int = 0;
      
      private var _SafeStr_9130:int = 0;
      
      private var _SafeStr_7041:Number = 1;
      
      private var _SafeStr_5793:BitmapData;
      
      private var _SafeStr_5926:ColorTransform;
      
      private var _SafeStr_7244:ColorTransform;
      
      private var _SafeStr_8300:Matrix;
      
      private var _SafeStr_6596:Matrix;
      
      private var _SafeStr_5600:Number = 1;
      
      private var _bgColor:uint = 4278190080;
      
      public function FurnitureParticleSystem(param1:AnimatedFurnitureVisualization)
      {
         super();
         _emitters = new _SafeCls_481();
         _visualization = param1;
         _SafeStr_5926 = new ColorTransform();
         _SafeStr_5926.alphaMultiplier = 1;
         _SafeStr_7244 = new ColorTransform();
         _SafeStr_8300 = new Matrix();
         _SafeStr_6596 = new Matrix();
      }
      
      public function dispose() : void
      {
         for each(var _loc1_ in _emitters)
         {
            _loc1_.dispose();
         }
         _emitters = null;
         if(_SafeStr_4644)
         {
            _SafeStr_4644.dispose();
            _SafeStr_4644 = null;
         }
         if(_SafeStr_5793)
         {
            _SafeStr_5793.dispose();
            _SafeStr_5793 = null;
         }
         _SafeStr_5926 = null;
         _SafeStr_7244 = null;
         _SafeStr_8300 = null;
         _SafeStr_6596 = null;
      }
      
      public function reset() : void
      {
         if(_SafeStr_4675)
         {
            _SafeStr_4675.reset();
         }
         _SafeStr_4675 = null;
         _SafeStr_6100 = false;
         updateCanvas();
      }
      
      public function setAnimation(param1:int) : void
      {
         if(_SafeStr_4675)
         {
            _SafeStr_4675.reset();
         }
         _SafeStr_4675 = _emitters[param1];
         _SafeStr_6100 = false;
         updateCanvas();
      }
      
      private function updateCanvas() : void
      {
         if(!_SafeStr_4675)
         {
            return;
         }
         if(_SafeStr_8529 >= 0)
         {
            _SafeStr_4969 = _visualization.getSprite(_SafeStr_8529);
            if(_SafeStr_4969 && _SafeStr_4969.asset)
            {
               if(_SafeStr_4969.width <= 1 || _SafeStr_4969.height <= 1)
               {
                  return;
               }
               if(_SafeStr_4644 && (_SafeStr_4644.width != _SafeStr_4969.width || _SafeStr_4644.height != _SafeStr_4969.height))
               {
                  _SafeStr_4644 = null;
               }
               if(_SafeStr_4644 == null)
               {
                  _SafeStr_4644 = _SafeStr_4969.asset.clone();
                  if(_SafeStr_5926.alphaMultiplier != 1)
                  {
                     _SafeStr_5793 = new BitmapData(_SafeStr_4644.width,_SafeStr_4644.height,true,_bgColor);
                  }
               }
               _SafeStr_8880 = -_SafeStr_4969.offsetX;
               _SafeStr_9130 = -_SafeStr_4969.offsetY;
               _SafeStr_4969.asset = _SafeStr_4644;
            }
            if(_SafeStr_4644)
            {
               _SafeStr_4644.fillRect(_SafeStr_4644.rect,_bgColor);
            }
            if(_SafeStr_5793)
            {
               _SafeStr_5793.fillRect(_SafeStr_5793.rect,_bgColor);
            }
         }
      }
      
      public function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         if(_SafeStr_4675 && _SafeStr_4675.roomObjectSpriteId == param3)
         {
            return _SafeStr_4675.y * _SafeStr_7041;
         }
         return 0;
      }
      
      public function controlsSprite(param1:int) : Boolean
      {
         if(_SafeStr_4675)
         {
            return _SafeStr_4675.roomObjectSpriteId == param1;
         }
         return false;
      }
      
      public function updateSprites() : void
      {
         if(!_SafeStr_4675 || !_SafeStr_4969)
         {
            return;
         }
         if(_SafeStr_4644 && _SafeStr_4969.asset != _SafeStr_4644)
         {
            _SafeStr_4969.asset = _SafeStr_4644;
            _SafeStr_4969.asset.width;
         }
         if(_SafeStr_6100)
         {
            if(_SafeStr_4675.roomObjectSpriteId >= 0)
            {
               _visualization.getSprite(_SafeStr_4675.roomObjectSpriteId).visible = false;
            }
         }
      }
      
      public function updateAnimation() : void
      {
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc1_:Rectangle = null;
         var _loc11_:_SafeCls_3904 = null;
         var _loc3_:BitmapData = null;
         var _loc8_:Point = null;
         if(!_SafeStr_4675 || !_SafeStr_4969)
         {
            return;
         }
         var _loc4_:Number = 0;
         var _loc2_:int = 0;
         if(!_SafeStr_6100 && _SafeStr_4675.hasIgnited)
         {
            _SafeStr_6100 = true;
         }
         _loc2_ = _offsetY * _SafeStr_7041;
         _SafeStr_4675.update();
         if(_SafeStr_6100)
         {
            if(_SafeStr_4675.roomObjectSpriteId >= 0)
            {
               _visualization.getSprite(_SafeStr_4675.roomObjectSpriteId).visible = false;
            }
            if(!_SafeStr_4644)
            {
               updateCanvas();
            }
            _SafeStr_4644.lock();
            if(_SafeStr_5926.alphaMultiplier == 1)
            {
               _SafeStr_4644.fillRect(_SafeStr_4644.rect,_bgColor);
            }
            else
            {
               _SafeStr_4644.draw(_SafeStr_5793,_SafeStr_8300,_SafeStr_5926,"normal",null,false);
            }
            for each(var _loc7_ in _SafeStr_4675.particles)
            {
               _loc4_ = _loc7_.y;
               _loc9_ = _SafeStr_8880 + (_loc7_.x - _loc7_.z) * 10 / 10 * _SafeStr_7041;
               _loc10_ = _SafeStr_9130 - _loc2_ + (_loc4_ + (_loc7_.x + _loc7_.z) / 2) * 10 / 10 * _SafeStr_7041;
               _loc11_ = _loc7_.getAsset();
               if(_loc11_)
               {
                  _loc3_ = _loc11_.asset.content as BitmapData;
                  if(_loc7_.fade && _loc7_.alphaMultiplier < 1)
                  {
                     _SafeStr_6596.identity();
                     _SafeStr_6596.translate(_loc9_ + _loc11_.offsetX,_loc10_ + _loc11_.offsetY);
                     _SafeStr_7244.alphaMultiplier = _loc7_.alphaMultiplier;
                     _SafeStr_4644.draw(_loc3_,_SafeStr_6596,_SafeStr_7244,"normal",null,false);
                  }
                  else
                  {
                     _loc8_ = new Point(_loc9_ + _loc11_.offsetX,_loc10_ + _loc11_.offsetY);
                     _SafeStr_4644.copyPixels(_loc3_,_loc3_.rect,_loc8_,null,null,true);
                  }
               }
               else
               {
                  _loc1_ = new Rectangle(_loc9_ - 1,_loc10_ - 1,2,2);
                  _SafeStr_4644.fillRect(_loc1_,4294967295);
               }
            }
            _SafeStr_4644.unlock();
         }
      }
      
      public function parseData(param1:XML) : void
      {
         var _loc9_:int = 0;
         var _loc21_:String = null;
         var _loc4_:int = 0;
         var _loc24_:FurnitureParticleSystemEmitter = null;
         var _loc19_:int = 0;
         var _loc14_:int = 0;
         var _loc25_:int = 0;
         var _loc18_:int = 0;
         var _loc22_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc20_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc15_:String = null;
         var _loc12_:Number = NaN;
         var _loc10_:int = 0;
         var _loc13_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc16_:Array = null;
         var _loc23_:_SafeCls_3904 = null;
         _SafeStr_7525 = parseInt(param1.@size);
         _SafeStr_8529 = param1.hasOwnProperty("@canvas_id") ? parseInt(param1.@canvas_id) : -1;
         _offsetY = param1.hasOwnProperty("@offset_y") ? parseInt(param1.@offset_y) : 10;
         _SafeStr_7041 = _SafeStr_7525 / 64;
         _SafeStr_5600 = param1.hasOwnProperty("@blend") ? Number(param1.@blend) : 1;
         _SafeStr_5600 = Math.min(_SafeStr_5600,1);
         _SafeStr_5926.alphaMultiplier = _SafeStr_5600;
         var _loc8_:String = param1.hasOwnProperty("@bgcolor") ? String(param1.@bgcolor) : "0";
         _bgColor = param1.hasOwnProperty("@bgcolor") ? parseInt(_loc8_,16) : 4278190080;
         for each(var _loc6_ in param1.emitter)
         {
            _loc9_ = parseInt(_loc6_.@id);
            _loc21_ = _loc6_.@name;
            _loc4_ = parseInt(_loc6_.@sprite_id);
            _loc24_ = new FurnitureParticleSystemEmitter(_loc21_,_loc4_);
            _emitters[_loc9_] = _loc24_;
            _loc19_ = parseInt(_loc6_.@max_num_particles);
            _loc14_ = parseInt(_loc6_.@particles_per_frame);
            _loc25_ = _loc6_.hasOwnProperty("@burst_pulse") ? parseInt(_loc6_.@burst_pulse) : 1;
            _loc18_ = parseInt(_loc6_.@fuse_time);
            _loc22_ = Number(_loc6_.simulation.@force);
            _loc11_ = Number(_loc6_.simulation.@direction);
            _loc20_ = Number(_loc6_.simulation.@gravity);
            _loc3_ = Number(_loc6_.simulation.@airfriction);
            _loc15_ = _loc6_.simulation.@shape;
            _loc12_ = Number(_loc6_.simulation.@energy);
            for each(var _loc17_ in _loc6_.particles.particle)
            {
               _loc10_ = parseInt(_loc17_.@lifetime);
               _loc13_ = _loc17_.@is_emitter == "false" ? false : true;
               _loc5_ = _loc17_.hasOwnProperty("@fade") && _loc17_.@fade == "true" ? true : false;
               _loc16_ = [];
               for each(var _loc2_ in _loc17_.frame)
               {
                  _loc23_ = _visualization.assetCollection.getAsset(_loc2_.@name);
                  _loc16_.push(_loc23_);
               }
               _loc24_.configureParticle(_loc10_,_loc13_,_loc16_,_loc5_);
            }
            _loc24_.setup(_loc19_,_loc14_,_loc22_,new Vector3D(0,_loc11_,0),_loc20_,_loc3_,_loc15_,_loc12_,_loc18_,_loc25_);
         }
      }
      
      public function copyStateFrom(param1:FurnitureParticleSystem) : void
      {
         var _loc2_:int = 0;
         if(param1._emitters && param1._SafeStr_4675)
         {
            _loc2_ = param1._emitters.getKey(param1._emitters.getValues().indexOf(param1._SafeStr_4675));
         }
         setAnimation(_loc2_);
         if(_SafeStr_4675)
         {
            _SafeStr_4675.copyStateFrom(param1._SafeStr_4675,param1._SafeStr_7525 / _SafeStr_7525);
         }
         _SafeStr_4644 = null;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeStr_4644 = "_-G1K"
 * @identifier _SafeStr_4675 = "_-U2m"
 * @identifier _SafeStr_4969 = "_-9H"
 * @identifier _SafeStr_5600 = "_-D2X"
 * @identifier _SafeStr_5793 = "_-O2K"
 * @identifier _SafeStr_5926 = "_-1P"
 * @identifier _SafeStr_6100 = "_-Wj"
 * @identifier _SafeStr_6596 = "_-D1F"
 * @identifier _SafeStr_7041 = "_-A2L"
 * @identifier _SafeStr_7244 = "_-P2K"
 * @identifier _SafeStr_7525 = "_-m3"
 * @identifier _SafeStr_8300 = "_-R1u"
 * @identifier _SafeStr_8529 = "_-Fd"
 * @identifier _SafeStr_8880 = "_-O21"
 * @identifier _SafeStr_9130 = "_-z8"
 */
