package com.sulake.habbo.room.object.visualization.furniture
{
   import com.sulake.room.object.IRoomObject;
   import com.sulake.room.object.IRoomObjectModel;
   import flash.utils.Dictionary;
   
   public class FurnitureFireworksVisualization extends AnimatedFurnitureVisualization
   {
      
      private var _particleSystems:Dictionary;
      
      private var _SafeStr_4851:FurnitureParticleSystem;
      
      public function FurnitureFireworksVisualization()
      {
         super();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         _SafeStr_4851 = null;
         if(_particleSystems)
         {
            for each(var _loc1_ in _particleSystems)
            {
               _loc1_.dispose();
            }
            _particleSystems = null;
         }
      }
      
      override protected function updateObject(param1:Number, param2:Number) : Boolean
      {
         var _loc3_:Boolean = false;
         var _loc4_:FurnitureParticleSystem = null;
         if(super.updateObject(param1,param2))
         {
            _loc3_ = false;
            if(!_particleSystems)
            {
               readDefinition();
               if(_particleSystems)
               {
                  _SafeStr_4851 = _particleSystems[param1];
                  _loc3_ = true;
               }
               else
               {
                  _SafeCls_51.log("ERROR Particle systems could not be read! " + this.object.getType());
               }
            }
            else if(param1 != _SafeStr_4728 || _particleSystems[param1] != _SafeStr_4851)
            {
               _loc4_ = _particleSystems[param1];
               _loc4_.copyStateFrom(_SafeStr_4851);
               if(_SafeStr_4851)
               {
                  _SafeStr_4851.reset();
               }
               _SafeStr_4851 = _loc4_;
               _loc3_ = true;
            }
            return true;
         }
         return false;
      }
      
      override protected function updateSprites(param1:int, param2:Boolean, param3:int) : void
      {
         super.updateSprites(param1,param2,param3);
         if(_SafeStr_4851)
         {
            _SafeStr_4851.updateSprites();
         }
      }
      
      override protected function updateAnimation(param1:Number) : int
      {
         if(_SafeStr_4851)
         {
            _SafeStr_4851.updateAnimation();
         }
         return super.updateAnimation(param1);
      }
      
      override protected function setAnimation(param1:int) : void
      {
         if(_SafeStr_4851)
         {
            _SafeStr_4851.setAnimation(param1);
         }
         super.setAnimation(param1);
      }
      
      override protected function getSpriteYOffset(param1:int, param2:int, param3:int) : int
      {
         if(_SafeStr_4851 && _SafeStr_4851.controlsSprite(param3))
         {
            return _SafeStr_4851.getSpriteYOffset(param1,param2,param3);
         }
         return super.getSpriteYOffset(param1,param2,param3);
      }
      
      private function readDefinition() : Boolean
      {
         var _loc1_:FurnitureParticleSystem = null;
         var _loc4_:int = 0;
         var _loc5_:IRoomObject = object;
         if(_loc5_ == null)
         {
            return false;
         }
         var _loc7_:IRoomObjectModel = _loc5_.getModel();
         if(_loc7_ == null)
         {
            return false;
         }
         var _loc6_:String = _loc7_.getString("furniture_fireworks_data");
         if(!_loc6_ || _loc6_.length == 0)
         {
            _SafeCls_51.log("No Particle System Data Found.");
            return false;
         }
         var _loc3_:XML = XML(_loc6_);
         _particleSystems = new Dictionary();
         for each(var _loc2_ in _loc3_.particlesystem)
         {
            if(!_loc2_.hasOwnProperty("@size"))
            {
               _SafeCls_51.log("Particle System does not have size property!");
            }
            else
            {
               _loc4_ = int(_loc2_.@size);
               _loc1_ = new FurnitureParticleSystem(this);
               _loc1_.parseData(_loc2_);
               _particleSystems[_loc4_] = _loc1_;
            }
         }
         return true;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeStr_4728 = "_-m1z"
 * @identifier _SafeStr_4851 = "_-E10"
 */
