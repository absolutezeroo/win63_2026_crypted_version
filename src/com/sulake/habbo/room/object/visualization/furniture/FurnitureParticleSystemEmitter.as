package com.sulake.habbo.room.object.visualization.furniture
{
   import flash.geom.Vector3D;
   import flash.utils.Dictionary;
   
   public class FurnitureParticleSystemEmitter extends FurnitureParticleSystemParticle
   {
      
      public static const SHAPE_CONE:String = "cone";
      
      public static const SHAPE_PLANE:String = "plane";
      
      public static const SHAPE_SPHERE:String = "sphere";
      
      private var _name:String;
      
      private var _SafeStr_9137:int = -1;
      
      private var _SafeStr_7241:Number;
      
      private var _SafeStr_4615:Vector3D;
      
      private var _SafeStr_6134:Number = 0.1;
      
      private var _SafeStr_6526:Number;
      
      private var _SafeStr_4974:Number;
      
      private var _SafeStr_7498:String;
      
      private var _SafeStr_6752:Array;
      
      private var _particles:Array = [];
      
      private var _maxNumberOfParticles:int;
      
      private var _particlesPerFrame:int;
      
      private var _emittedParticles:int;
      
      private var _fuseTime:int = 10;
      
      private var _SafeStr_6974:Number = 1;
      
      private var _SafeStr_6100:Boolean = false;
      
      private var _SafeStr_7314:int = 1;
      
      public function FurnitureParticleSystemEmitter(param1:String = "", param2:int = -1)
      {
         super();
         _name = param1;
         _SafeStr_9137 = param2;
         _SafeStr_6752 = [];
      }
      
      override public function dispose() : void
      {
         for each(var _loc1_ in _particles)
         {
            _loc1_.dispose();
         }
         _particles = null;
         _SafeStr_4615 = null;
         _SafeStr_6752 = null;
         super.dispose();
      }
      
      public function setup(param1:int, param2:int, param3:Number, param4:Vector3D, param5:Number, param6:Number, param7:String, param8:Number, param9:int, param10:int) : void
      {
         _maxNumberOfParticles = param1;
         _particlesPerFrame = param2;
         _SafeStr_7241 = param3;
         _SafeStr_4615 = param4;
         _SafeStr_4615.normalize();
         _SafeStr_6526 = param5;
         _SafeStr_4974 = param6;
         _SafeStr_7498 = param7;
         _fuseTime = param9;
         _SafeStr_6974 = param8;
         _SafeStr_7314 = param10;
         reset();
      }
      
      public function reset() : void
      {
         for each(var _loc1_ in _particles)
         {
            _loc1_.dispose();
         }
         _particles = [];
         _emittedParticles = 0;
         _SafeStr_6100 = false;
         this.init(0,0,0,_SafeStr_4615,_SafeStr_7241,_SafeStr_6134,_fuseTime,true);
      }
      
      public function copyStateFrom(param1:FurnitureParticleSystemEmitter, param2:Number) : void
      {
         super.copy(param1,param2);
         _SafeStr_7241 = param1._SafeStr_7241;
         _SafeStr_4615 = param1._SafeStr_4615;
         _SafeStr_6526 = param1._SafeStr_6526;
         _SafeStr_4974 = param1._SafeStr_4974;
         _SafeStr_7498 = param1._SafeStr_7498;
         _fuseTime = param1._fuseTime;
         _SafeStr_6974 = param1._SafeStr_6974;
         _SafeStr_7314 = param1._SafeStr_7314;
         _SafeStr_6134 = param1._SafeStr_6134;
         _SafeStr_6100 = param1._SafeStr_6100;
      }
      
      public function configureParticle(param1:int, param2:Boolean, param3:Array, param4:Boolean) : void
      {
         var _loc5_:Dictionary = new Dictionary();
         _loc5_["lifeTime"] = param1;
         _loc5_["isEmitter"] = param2;
         _loc5_["frames"] = param3;
         _loc5_["fade"] = param4;
         _SafeStr_6752.push(_loc5_);
      }
      
      override protected function ignite() : void
      {
         _SafeStr_6100 = true;
         if(_emittedParticles < _maxNumberOfParticles)
         {
            if(this.age > 1)
            {
               releaseParticles(this,this.direction);
            }
         }
      }
      
      private function releaseParticles(param1:FurnitureParticleSystemParticle, param2:Vector3D = null) : void
      {
         var _loc8_:FurnitureParticleSystemParticle = null;
         var _loc3_:Dictionary = null;
         var _loc10_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         if(!param2)
         {
            param2 = new Vector3D();
         }
         var _loc9_:Vector3D = new Vector3D();
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = false;
         _loc3_ = getRandomParticleConfiguration();
         _loc7_ = 0;
         while(_loc7_ < _particlesPerFrame)
         {
            switch(_SafeStr_7498)
            {
               case "cone":
                  _loc9_.x = randomBoolean(0.5) ? Math.random() : -Math.random();
                  _loc9_.y = -(Math.random() + 1);
                  _loc9_.z = randomBoolean(0.5) ? Math.random() : -Math.random();
                  break;
               case "plane":
                  _loc9_.x = randomBoolean(0.5) ? Math.random() : -Math.random();
                  _loc9_.y = 0;
                  _loc9_.z = randomBoolean(0.5) ? Math.random() : -Math.random();
                  break;
               case "sphere":
                  _loc9_.x = randomBoolean(0.5) ? Math.random() : -Math.random();
                  _loc9_.y = randomBoolean(0.5) ? Math.random() : -Math.random();
                  _loc9_.z = randomBoolean(0.5) ? Math.random() : -Math.random();
            }
            _loc9_.normalize();
            _loc8_ = new FurnitureParticleSystemParticle();
            if(_loc3_)
            {
               _loc10_ = Math.floor(Math.random() * _loc3_["lifeTime"] + 10);
               _loc4_ = Boolean(_loc3_["isEmitter"]);
               _loc6_ = _loc3_["frames"];
               _loc5_ = Boolean(_loc3_["fade"]);
            }
            else
            {
               _loc10_ = Math.floor(Math.random() * 20 + 10);
               _loc4_ = false;
               _loc6_ = [];
            }
            _loc8_.init(param1.x,param1.y,param1.z,_loc9_,_SafeStr_6974,_SafeStr_6134,_loc10_,_loc4_,_loc6_,_loc5_);
            _particles.push(_loc8_);
            _emittedParticles = _emittedParticles + 1;
            _loc7_++;
         }
      }
      
      private function getRandomParticleConfiguration() : Dictionary
      {
         var _loc1_:int = Math.floor(Math.random() * _SafeStr_6752.length);
         return _SafeStr_6752[_loc1_];
      }
      
      override public function update() : void
      {
         super.update();
         accumulateForces();
         verlet();
         satisfyConstraints();
         if(!isAlive && _emittedParticles < _maxNumberOfParticles)
         {
            if(this.age % _SafeStr_7314 == 0)
            {
               releaseParticles(this,this.direction);
            }
         }
      }
      
      public function verlet() : void
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc5_:* = null;
         if(isAlive || _emittedParticles < _maxNumberOfParticles)
         {
            _loc2_ = this.x;
            _loc3_ = this.y;
            _loc4_ = this.z;
            this.x = (2 - _SafeStr_4974) * this.x - (1 - _SafeStr_4974) * this.lastX;
            this.y = (2 - _SafeStr_4974) * this.y - (1 - _SafeStr_4974) * this.lastY + _SafeStr_6526 * _SafeStr_6134 * _SafeStr_6134;
            this.z = (2 - _SafeStr_4974) * this.z - (1 - _SafeStr_4974) * this.lastZ;
            this.lastX = _loc2_;
            this.lastY = _loc3_;
            this.lastZ = _loc4_;
         }
         var _loc1_:Array = [];
         for each(_loc5_ in _particles)
         {
            _loc5_.update();
            _loc2_ = _loc5_.x;
            _loc3_ = _loc5_.y;
            _loc4_ = _loc5_.z;
            _loc5_.x = (2 - _SafeStr_4974) * _loc5_.x - (1 - _SafeStr_4974) * _loc5_.lastX;
            _loc5_.y = (2 - _SafeStr_4974) * _loc5_.y - (1 - _SafeStr_4974) * _loc5_.lastY + _SafeStr_6526 * _SafeStr_6134 * _SafeStr_6134;
            _loc5_.z = (2 - _SafeStr_4974) * _loc5_.z - (1 - _SafeStr_4974) * _loc5_.lastZ;
            _loc5_.lastX = _loc2_;
            _loc5_.lastY = _loc3_;
            _loc5_.lastZ = _loc4_;
            if(_loc5_.y > 10 || !_loc5_.isAlive)
            {
               _loc1_.push(_loc5_);
            }
         }
         for each(_loc5_ in _loc1_)
         {
            if(_loc5_.isEmitter)
            {
            }
            _particles.splice(_particles.indexOf(_loc5_),1);
            _loc5_.dispose();
         }
      }
      
      private function satisfyConstraints() : void
      {
      }
      
      private function accumulateForces() : void
      {
         for each(var _loc1_ in _particles)
         {
         }
      }
      
      public function get particles() : Array
      {
         return _particles;
      }
      
      public function get hasIgnited() : Boolean
      {
         return _SafeStr_6100;
      }
      
      private function randomBoolean(param1:Number) : Boolean
      {
         return Math.random() < param1;
      }
      
      public function get roomObjectSpriteId() : int
      {
         return _SafeStr_9137;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4974 = "_-12c"
 * @identifier _SafeStr_6100 = "_-Wj"
 * @identifier _SafeStr_6134 = "_-8O"
 * @identifier _SafeStr_6526 = "_-ax"
 * @identifier _SafeStr_6752 = "_-H1X"
 * @identifier _SafeStr_6974 = "_-x8"
 * @identifier _SafeStr_7241 = "_-q1R"
 * @identifier _SafeStr_7314 = "_-O2v"
 * @identifier _SafeStr_7498 = "_-b1s"
 * @identifier _SafeStr_9137 = "_-F2r"
 */
