package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   import flash.geom.Vector3D;
   
   public class FurnitureParticleSystemParticle
   {
      
      private var _SafeStr_4555:Number;
      
      private var _SafeStr_4557:Number;
      
      private var _SafeStr_4713:Number;
      
      private var _SafeStr_6271:Number;
      
      private var _SafeStr_6446:Number;
      
      private var _SafeStr_6358:Number;
      
      private var _SafeStr_5646:Boolean = false;
      
      private var _SafeStr_4615:Vector3D;
      
      private var _SafeStr_5174:int = 0;
      
      private var _lifeTime:int;
      
      private var _SafeStr_7362:Boolean = false;
      
      private var _fade:Boolean = false;
      
      private var _fadeTime:Number;
      
      private var _SafeStr_6252:Number = 1;
      
      private var _frames:Array;
      
      public function FurnitureParticleSystemParticle()
      {
         super();
      }
      
      public function get fade() : Boolean
      {
         return _fade;
      }
      
      public function get alphaMultiplier() : Number
      {
         return _SafeStr_6252;
      }
      
      public function get direction() : Vector3D
      {
         return _SafeStr_4615;
      }
      
      public function get age() : int
      {
         return _SafeStr_5174;
      }
      
      public function init(param1:Number, param2:Number, param3:Number, param4:Vector3D, param5:Number, param6:Number, param7:int, param8:Boolean = false, param9:Array = null, param10:Boolean = false) : void
      {
         _SafeStr_4555 = param1;
         _SafeStr_4557 = param2;
         _SafeStr_4713 = param3;
         _SafeStr_4615 = new Vector3D(param4.x,param4.y,param4.z);
         _SafeStr_4615.scaleBy(param5);
         _SafeStr_6271 = _SafeStr_4555 - _SafeStr_4615.x * param6;
         _SafeStr_6446 = _SafeStr_4557 - _SafeStr_4615.y * param6;
         _SafeStr_6358 = _SafeStr_4713 - _SafeStr_4615.z * param6;
         _SafeStr_5174 = 0;
         _SafeStr_5646 = false;
         _lifeTime = param7;
         _SafeStr_7362 = param8;
         _frames = param9;
         _fade = param10;
         _SafeStr_6252 = 1;
         _fadeTime = 0.5 + Math.random() * 0.5;
      }
      
      public function update() : void
      {
         _SafeStr_5174 = _SafeStr_5174 + 1;
         if(_SafeStr_5174 == _lifeTime)
         {
            ignite();
         }
         if(_fade)
         {
            if(_SafeStr_5174 / _lifeTime > _fadeTime)
            {
               _SafeStr_6252 = (_lifeTime - _SafeStr_5174) / (_lifeTime * (1 - _fadeTime));
            }
         }
      }
      
      public function getAsset() : _SafeCls_3904
      {
         if(_frames && _frames.length > 0)
         {
            return _frames[_SafeStr_5174 % _frames.length];
         }
         return null;
      }
      
      protected function ignite() : void
      {
      }
      
      public function get isEmitter() : Boolean
      {
         return _SafeStr_7362;
      }
      
      public function get isAlive() : Boolean
      {
         return _SafeStr_5174 <= _lifeTime;
      }
      
      public function dispose() : void
      {
         _SafeStr_4615 = null;
      }
      
      public function get x() : Number
      {
         return _SafeStr_4555;
      }
      
      public function get y() : Number
      {
         return _SafeStr_4557;
      }
      
      public function get z() : Number
      {
         return _SafeStr_4713;
      }
      
      public function set x(param1:Number) : void
      {
         _SafeStr_4555 = param1;
      }
      
      public function set y(param1:Number) : void
      {
         _SafeStr_4557 = param1;
      }
      
      public function set z(param1:Number) : void
      {
         _SafeStr_4713 = param1;
      }
      
      public function get lastX() : Number
      {
         return _SafeStr_6271;
      }
      
      public function set lastX(param1:Number) : void
      {
         _SafeStr_5646 = true;
         _SafeStr_6271 = param1;
      }
      
      public function get lastY() : Number
      {
         return _SafeStr_6446;
      }
      
      public function set lastY(param1:Number) : void
      {
         _SafeStr_5646 = true;
         _SafeStr_6446 = param1;
      }
      
      public function get lastZ() : Number
      {
         return _SafeStr_6358;
      }
      
      public function set lastZ(param1:Number) : void
      {
         _SafeStr_5646 = true;
         _SafeStr_6358 = param1;
      }
      
      public function get hasMoved() : Boolean
      {
         return _SafeStr_5646;
      }
      
      public function toString() : String
      {
         return [_SafeStr_4555,_SafeStr_4557,_SafeStr_4713].toString();
      }
      
      public function copy(param1:FurnitureParticleSystemParticle, param2:Number) : void
      {
         _SafeStr_4555 = param1._SafeStr_4555 * param2;
         _SafeStr_4557 = param1._SafeStr_4557 * param2;
         _SafeStr_4713 = param1._SafeStr_4713 * param2;
         _SafeStr_6271 = param1._SafeStr_6271 * param2;
         _SafeStr_6446 = param1._SafeStr_6446 * param2;
         _SafeStr_6358 = param1._SafeStr_6358 * param2;
         _SafeStr_5646 = param1.hasMoved;
         _SafeStr_4615 = param1._SafeStr_4615;
         _SafeStr_5174 = param1._SafeStr_5174;
         _lifeTime = param1._lifeTime;
         _SafeStr_7362 = param1._SafeStr_7362;
         _fade = param1._fade;
         _fadeTime = param1._fadeTime;
         _SafeStr_6252 = param1._SafeStr_6252;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeStr_4555 = "_-U2r"
 * @identifier _SafeStr_4557 = "_-9o"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4713 = "_-x1l"
 * @identifier _SafeStr_5174 = "_-ms"
 * @identifier _SafeStr_5646 = "_-6m"
 * @identifier _SafeStr_6252 = "_-L1F"
 * @identifier _SafeStr_6271 = "_-a1J"
 * @identifier _SafeStr_6358 = "_-h1X"
 * @identifier _SafeStr_6446 = "_-31x"
 * @identifier _SafeStr_7362 = "_-J2c"
 */
