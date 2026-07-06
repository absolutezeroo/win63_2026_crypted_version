package com.sulake.habbo.avatar.animation
{
   import com.sulake.core.utils._SafeCls_481;
   import flash.geom.ColorTransform;
   
   public class AvatarDataContainer implements _SafeCls_3138
   {
      
      private var _SafeStr_8779:int;
      
      private var _SafeStr_8915:uint;
      
      private var _SafeStr_10069:uint;
      
      private var _SafeStr_5114:ColorTransform;
      
      private var _SafeStr_7377:uint;
      
      private var _r:uint;
      
      private var _g:uint;
      
      private var _b:uint;
      
      private var _SafeStr_8752:Number = 1;
      
      private var _SafeStr_8642:Number = 1;
      
      private var _SafeStr_8738:Number = 1;
      
      private var _SafeStr_6252:Number = 1;
      
      private var _SafeStr_7461:_SafeCls_481;
      
      private var _SafeStr_9145:Boolean = true;
      
      public function AvatarDataContainer(param1:XML)
      {
         super();
         _SafeStr_8779 = parseInt(param1.@ink);
         var _loc2_:String = String(param1.@foreground);
         _loc2_ = _loc2_.replace("#","");
         var _loc3_:String = String(param1.@background);
         _loc3_ = _loc3_.replace("#","");
         _SafeStr_8915 = parseInt(_loc2_,16);
         _SafeStr_10069 = parseInt(_loc3_,16);
         _SafeStr_7377 = parseInt(_loc2_,16);
         _r = _SafeStr_7377 >> 16 & 0xFF;
         _g = _SafeStr_7377 >> 8 & 0xFF;
         _b = _SafeStr_7377 >> 0 & 0xFF;
         _SafeStr_8752 = _r / 255 * 1;
         _SafeStr_8642 = _g / 255 * 1;
         _SafeStr_8738 = _b / 255 * 1;
         if(_SafeStr_8779 == 37)
         {
            _SafeStr_6252 = 0.5;
            _SafeStr_9145 = false;
         }
         _SafeStr_5114 = new ColorTransform(_SafeStr_8752,_SafeStr_8642,_SafeStr_8738,_SafeStr_6252);
         _SafeStr_7461 = generatePaletteMapForGrayscale(_SafeStr_10069,_SafeStr_8915);
      }
      
      public function get ink() : int
      {
         return _SafeStr_8779;
      }
      
      public function get colorTransform() : ColorTransform
      {
         return _SafeStr_5114;
      }
      
      public function get reds() : Array
      {
         return _SafeStr_7461.getValue("reds") as Array;
      }
      
      public function get greens() : Array
      {
         return _SafeStr_7461.getValue("greens") as Array;
      }
      
      public function get blues() : Array
      {
         return _SafeStr_7461.getValue("blues") as Array;
      }
      
      public function get alphas() : Array
      {
         return _SafeStr_7461.getValue("alphas") as Array;
      }
      
      public function get paletteIsGrayscale() : Boolean
      {
         return _SafeStr_9145;
      }
      
      private function generatePaletteMapForGrayscale(param1:uint, param2:uint) : _SafeCls_481
      {
         var _loc9_:int = 0;
         var _loc15_:int = param1 >> 24 & 0xFF;
         var _loc24_:int = param1 >> 16 & 0xFF;
         var _loc10_:int = param1 >> 8 & 0xFF;
         var _loc14_:int = param1 >> 0 & 0xFF;
         var _loc17_:int = param2 >> 24 & 0xFF;
         var _loc3_:int = param2 >> 16 & 0xFF;
         var _loc11_:int = param2 >> 8 & 0xFF;
         var _loc16_:int = param2 >> 0 & 0xFF;
         var _loc21_:Number = (_loc17_ - _loc15_) / 255;
         var _loc12_:Number = (_loc3_ - _loc24_) / 255;
         var _loc6_:Number = (_loc11_ - _loc10_) / 255;
         var _loc23_:Number = (_loc16_ - _loc14_) / 255;
         var _loc22_:_SafeCls_481 = new _SafeCls_481();
         var _loc19_:Array = [];
         var _loc8_:Array = [];
         var _loc13_:Array = [];
         var _loc20_:Array = [];
         var _loc4_:Number = _loc15_;
         var _loc18_:Number = _loc24_;
         var _loc7_:Number = _loc10_;
         var _loc5_:Number = _loc14_;
         _loc9_ = 0;
         while(_loc9_ < 256)
         {
            if(_loc18_ == _loc24_ && _loc7_ == _loc10_ && _loc5_ == _loc14_)
            {
               _loc4_ = 0;
            }
            _loc4_ += _loc21_;
            _loc18_ += _loc12_;
            _loc7_ += _loc6_;
            _loc5_ += _loc23_;
            _loc20_.push(_loc4_ << 24);
            _loc19_.push(_loc4_ << 24 | _loc18_ << 16 | _loc7_ << 8 | _loc5_);
            _loc8_.push(_loc4_ << 24 | _loc18_ << 16 | _loc7_ << 8 | _loc5_);
            _loc13_.push(_loc4_ << 24 | _loc18_ << 16 | _loc7_ << 8 | _loc5_);
            _loc9_++;
         }
         _loc22_.add("alphas",_loc19_);
         _loc22_.add("reds",_loc19_);
         _loc22_.add("greens",_loc8_);
         _loc22_.add("blues",_loc13_);
         return _loc22_;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_3138 = "_-FC"
 * @identifier _SafeStr_5114 = "_-eC"
 * @identifier _SafeStr_6252 = "_-L1F"
 * @identifier _SafeStr_7377 = "_-41v"
 * @identifier _SafeStr_7461 = "_-31Z"
 * @identifier _SafeStr_8642 = "_-52m"
 * @identifier _SafeStr_8738 = "_-q1m"
 * @identifier _SafeStr_8752 = "_-M4"
 * @identifier _SafeStr_8779 = "_-B26"
 * @identifier _SafeStr_8915 = "_-aj"
 * @identifier _SafeStr_9145 = "_-hs"
 * @identifier _SafeStr_10069 = "_-E12"
 */
