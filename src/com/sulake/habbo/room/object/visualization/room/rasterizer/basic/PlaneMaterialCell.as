package com.sulake.habbo.room.object.visualization.room.rasterizer.basic
{
   import com.sulake.core.assets.BitmapDataAsset;
   import com.sulake.habbo.room.object.visualization.room.utils.Randomizer;
   import com.sulake.room.object.visualization.utils._SafeCls_3904;
   import com.sulake.room.utils.IVector3d;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class PlaneMaterialCell
   {
      
      private var _SafeStr_4587:BitmapData = null;
      
      private var _SafeStr_5399:PlaneTexture;
      
      private var _SafeStr_6292:Array;
      
      private var _SafeStr_6327:Array;
      
      private var _SafeStr_7388:int = 0;
      
      public function PlaneMaterialCell(param1:PlaneTexture, param2:Array = null, param3:Array = null, param4:int = 0)
      {
         var _loc6_:int = 0;
         var _loc7_:_SafeCls_3904 = null;
         var _loc5_:Point = null;
         _SafeStr_6292 = [];
         _SafeStr_6327 = [];
         super();
         _SafeStr_5399 = param1;
         if(param2 != null && param2.length > 0 && param4 > 0)
         {
            _loc6_ = 0;
            _loc6_ = 0;
            while(_loc6_ < param2.length)
            {
               _loc7_ = param2[_loc6_] as _SafeCls_3904;
               if(_loc7_ != null)
               {
                  _SafeStr_6327.push(_loc7_);
               }
               _loc6_++;
            }
            if(_SafeStr_6327.length > 0)
            {
               if(param3 != null)
               {
                  _loc6_ = 0;
                  while(_loc6_ < param3.length)
                  {
                     _loc5_ = param3[_loc6_] as Point;
                     if(_loc5_ != null)
                     {
                        _SafeStr_6292.push(new Point(_loc5_.x,_loc5_.y));
                     }
                     _loc6_++;
                  }
               }
               _SafeStr_7388 = param4;
            }
         }
      }
      
      public function get isStatic() : Boolean
      {
         return _SafeStr_7388 == 0;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5399 != null)
         {
            _SafeStr_5399.dispose();
            _SafeStr_5399 = null;
         }
         if(_SafeStr_4587 != null)
         {
            _SafeStr_4587.dispose();
            _SafeStr_4587 = null;
         }
         _SafeStr_6327 = null;
         _SafeStr_6292 = null;
      }
      
      public function clearCache() : void
      {
         if(_SafeStr_4587 != null)
         {
            _SafeStr_4587.dispose();
            _SafeStr_4587 = null;
         }
      }
      
      public function getHeight(param1:IVector3d) : int
      {
         var _loc2_:BitmapData = null;
         if(_SafeStr_5399 != null)
         {
            _loc2_ = _SafeStr_5399.getBitmap(param1);
            if(_loc2_ != null)
            {
               return _loc2_.height;
            }
         }
         return 0;
      }
      
      public function render(param1:IVector3d, param2:int, param3:int) : BitmapData
      {
         var _loc16_:BitmapData = null;
         var _loc4_:BitmapData = null;
         var _loc20_:int = 0;
         var _loc5_:int = 0;
         var _loc7_:Array = null;
         var _loc11_:int = 0;
         var _loc8_:Point = null;
         var _loc6_:_SafeCls_3904 = null;
         var _loc13_:BitmapDataAsset = null;
         var _loc14_:BitmapData = null;
         var _loc10_:Point = null;
         var _loc9_:Matrix = null;
         var _loc18_:Number = NaN;
         var _loc19_:Number = NaN;
         var _loc17_:Number = NaN;
         var _loc15_:Number = NaN;
         var _loc12_:int = 0;
         if(_SafeStr_5399 != null)
         {
            _loc16_ = _SafeStr_5399.getBitmap(param1);
            try
            {
               if(_loc16_ != null && (param2 != 0 || param3 != 0))
               {
                  _loc4_ = new BitmapData(_loc16_.width * 2,_loc16_.height * 2,_loc16_.transparent);
                  _loc4_.copyPixels(_loc16_,_loc16_.rect,new Point());
                  _loc4_.copyPixels(_loc16_,_loc16_.rect,new Point(_loc16_.width,0));
                  _loc4_.copyPixels(_loc16_,_loc16_.rect,new Point(0,_loc16_.height));
                  _loc4_.copyPixels(_loc16_,_loc16_.rect,new Point(_loc16_.width,_loc16_.height));
                  _loc16_ = new BitmapData(_loc16_.width,_loc16_.height,_loc16_.transparent);
                  while(param2 < 0)
                  {
                     param2 += _loc16_.width;
                  }
                  while(param3 < 0)
                  {
                     param3 += _loc16_.height;
                  }
                  _loc16_.copyPixels(_loc4_,new Rectangle(param2 % _loc16_.width,param3 % _loc16_.height,_loc16_.width,_loc16_.height),new Point());
               }
            }
            catch(e:Error)
            {
               return null;
            }
            if(_loc16_ != null)
            {
               if(!isStatic)
               {
                  if(_SafeStr_4587 != null)
                  {
                     if(_SafeStr_4587.width != _loc16_.width || _SafeStr_4587.height != _loc16_.height)
                     {
                        _SafeStr_4587.dispose();
                        _SafeStr_4587 = null;
                     }
                     else
                     {
                        _SafeStr_4587.copyPixels(_loc16_,_loc16_.rect,new Point(0,0));
                     }
                  }
                  if(_SafeStr_4587 == null)
                  {
                     _SafeStr_4587 = _loc16_.clone();
                  }
                  _loc20_ = Math.min(_SafeStr_7388,_SafeStr_6292.length);
                  _loc5_ = Math.max(_SafeStr_7388,_SafeStr_6292.length);
                  _loc7_ = Randomizer.getArray(_SafeStr_7388,_loc5_);
                  _loc11_ = 0;
                  while(_loc11_ < _loc20_)
                  {
                     _loc8_ = _SafeStr_6292[_loc7_[_loc11_]] as Point;
                     _loc6_ = _SafeStr_6327[_loc11_ % _SafeStr_6327.length] as _SafeCls_3904;
                     if(_loc8_ != null && _loc6_ != null)
                     {
                        _loc13_ = _loc6_.asset as BitmapDataAsset;
                        if(_loc13_ != null)
                        {
                           _loc14_ = _loc13_.content as BitmapData;
                           if(_loc14_ != null)
                           {
                              _loc10_ = new Point(_loc8_.x + _loc6_.offsetX,_loc8_.y + _loc6_.offsetY);
                              _loc9_ = new Matrix();
                              _loc18_ = 1;
                              _loc19_ = 1;
                              _loc17_ = 0;
                              _loc15_ = 0;
                              if(_loc6_.flipH)
                              {
                                 _loc18_ = -1;
                                 _loc17_ = _loc14_.width;
                              }
                              if(_loc6_.flipV)
                              {
                                 _loc19_ = -1;
                                 _loc15_ = _loc14_.height;
                              }
                              _loc12_ = _loc10_.x + _loc17_;
                              _loc12_ = _loc12_ >> 1 << 1;
                              _loc9_.scale(_loc18_,_loc19_);
                              _loc9_.translate(_loc12_,_loc10_.y + _loc15_);
                              _SafeStr_4587.draw(_loc14_,_loc9_);
                           }
                        }
                     }
                     _loc11_++;
                  }
                  return _SafeStr_4587;
               }
               return _loc16_;
            }
         }
         return null;
      }
      
      public function getAssetName(param1:IVector3d) : String
      {
         return _SafeStr_5399 == null ? null : _SafeStr_5399.getAssetName(param1);
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_3904 = "_-E2I"
 * @identifier _SafeStr_4587 = "_-61"
 * @identifier _SafeStr_5399 = "_-bA"
 * @identifier _SafeStr_6292 = "_-42u"
 * @identifier _SafeStr_6327 = "_-42s"
 * @identifier _SafeStr_7388 = "_-x1g"
 */
