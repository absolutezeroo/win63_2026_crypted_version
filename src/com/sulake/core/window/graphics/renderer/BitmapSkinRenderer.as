package com.sulake.core.window.graphics.renderer
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.utils.profiler.tracking.TrackedBitmapData;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.graphics._SafeCls_4380;
   import flash.display.BitmapData;
   import flash.geom.ColorTransform;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   
   public class BitmapSkinRenderer extends SkinRenderer implements ISkinRenderer
   {
      
      protected static const _SafeStr_4594:Rectangle = new Rectangle();
      
      protected static const _SafeStr_9887:Point = new Point();
      
      protected var _bitmapCache:Dictionary;
      
      protected var _SafeStr_5219:Matrix;
      
      protected var _SafeStr_5114:ColorTransform;
      
      public function BitmapSkinRenderer(param1:String)
      {
         super(param1);
         _bitmapCache = new Dictionary(false);
         _SafeStr_5219 = new Matrix();
         _SafeStr_5114 = new ColorTransform();
      }
      
      override public function parse(param1:_SafeCls_1742, param2:XMLList, param3:_SafeCls_76) : void
      {
         _SafeCls_4380.parseSkinDescription(param1.content as XML,param2,this,name,param3);
      }
      
      override public function dispose() : void
      {
         var _loc2_:String = null;
         var _loc1_:BitmapData = null;
         if(!disposed)
         {
            super.dispose();
            _SafeStr_5219 = null;
            _SafeStr_5114 = null;
            for(_loc2_ in _bitmapCache)
            {
               _loc1_ = _bitmapCache[_loc2_] as BitmapData;
               _loc1_.dispose();
               delete _bitmapCache[_loc2_];
            }
            _bitmapCache = null;
         }
      }
      
      override public function isStateDrawable(param1:uint) : Boolean
      {
         return _SafeStr_5330[param1] != null;
      }
      
      protected function configureWindowColorTransform(param1:uint) : void
      {
         _SafeStr_5114.redMultiplier = ((param1 & 0xFF0000) >> 16) / 255;
         _SafeStr_5114.greenMultiplier = ((param1 & 0xFF00) >> 8) / 255;
         _SafeStr_5114.blueMultiplier = (param1 & 0xFF) / 255;
         _SafeStr_5114.alphaMultiplier = 1;
         _SafeStr_5114.redOffset = 0;
         _SafeStr_5114.greenOffset = 0;
         _SafeStr_5114.blueOffset = 0;
         _SafeStr_5114.alphaOffset = 0;
      }
      
      override public function draw(param1:_SafeCls_1728, param2:BitmapData, param3:Rectangle, param4:uint, param5:Boolean) : void
      {
         var _loc13_:* = 0;
         var _loc8_:ISkinTemplateEntity = null;
         var _loc16_:Boolean = false;
         var _loc9_:Boolean = false;
         var _loc22_:* = 0;
         var _loc24_:SkinLayoutEntity = null;
         var _loc14_:BitmapData = null;
         var _loc20_:Boolean = false;
         var _loc26_:int = 0;
         var _loc29_:* = 0;
         var _loc28_:int = 0;
         var _loc18_:BitmapData = null;
         var _loc25_:ISkinLayout = _SafeStr_5415[param4];
         var _loc6_:ISkinTemplate = _SafeStr_5330[param4];
         if(_loc25_ == null)
         {
            _loc25_ = _SafeStr_5415[0];
            _loc6_ = _SafeStr_5330[0];
         }
         _loc13_ = uint(_loc25_.numChildren);
         if(_loc25_ != null && _loc13_ > 0)
         {
            var _loc10_:int = param3.width - _loc25_.width;
            var _loc30_:int = param3.height - _loc25_.height;
            var _loc12_:Boolean = !param1.background && (param1.color & 0xFFFFFF) < 16777215;
            var _loc15_:Boolean = false;
            if(_loc12_)
            {
               configureWindowColorTransform(param1.color);
            }
            _loc22_ = 0;
            while(true)
            {
               if(_loc22_ < _loc13_)
               {
                  _loc24_ = _loc25_.getChildAt(_loc22_) as SkinLayoutEntity;
                  _loc8_ = _loc6_.getChildByName(_loc24_.name) as ISkinTemplateEntity;
                  if(_loc8_ != null)
                  {
                     _loc14_ = getBitmapFromCache(_loc6_,_loc24_.name);
                     _loc20_ = false;
                     try
                     {
                        if(!param1.background && _loc24_.colorize && _loc24_.colorizeMethod == "hsv_layer")
                        {
                           _loc14_ = _loc14_.clone();
                           _loc20_ = true;
                           HsvLayerColor.configureTransform(_SafeStr_5114,param1.color,_loc24_.shade);
                           _loc14_.colorTransform(_loc14_.rect,_SafeStr_5114);
                           _loc15_ = _loc12_;
                        }
                        else if(_loc12_ && _loc24_.colorize)
                        {
                           if(_loc15_)
                           {
                              configureWindowColorTransform(param1.color);
                              _loc15_ = false;
                           }
                           _loc14_ = _loc14_.clone();
                           _loc20_ = true;
                           _loc14_.colorTransform(_loc14_.rect,_SafeStr_5114);
                        }
                        _loc16_ = false;
                        _loc9_ = false;
                        _SafeStr_4594.x = _loc24_.region.x + param3.x;
                        _SafeStr_4594.y = _loc24_.region.y + param3.y;
                        _SafeStr_4594.width = _loc24_.region.width;
                        _SafeStr_4594.height = _loc24_.region.height;
                        while(true)
                        {
                           if(_loc24_.scaleH == 1)
                           {
                              _SafeStr_4594.x += _loc10_;
                           }
                           else if(_loc24_.scaleH == 2)
                           {
                              _loc16_ = true;
                              _SafeStr_4594.right += _loc10_;
                              if(_SafeStr_4594.width < 1)
                              {
                                 break;
                              }
                           }
                           else if(_loc24_.scaleH == 4)
                           {
                              _loc16_ = true;
                              _SafeStr_4594.right += _loc10_;
                              if(_SafeStr_4594.width < 1)
                              {
                                 break;
                              }
                           }
                           else if(_loc24_.scaleH == 8)
                           {
                              _SafeStr_4594.x = param3.width / 2 - _SafeStr_4594.width / 2;
                           }
                           if(_loc24_.scaleV == 1)
                           {
                              _SafeStr_4594.y += _loc30_;
                           }
                           else if(_loc24_.scaleV == 2)
                           {
                              _loc9_ = true;
                              _SafeStr_4594.bottom += _loc30_;
                              if(_SafeStr_4594.height < 1)
                              {
                                 break;
                              }
                           }
                           else if(_loc24_.scaleV == 4)
                           {
                              _loc9_ = true;
                              _SafeStr_4594.bottom += _loc30_;
                              if(_SafeStr_4594.height < 1)
                              {
                                 break;
                              }
                           }
                           else if(_loc24_.scaleV == 8)
                           {
                              _SafeStr_4594.y = param3.height / 2 - _SafeStr_4594.height / 2;
                           }
                           if(!_loc16_ && !_loc9_)
                           {
                              param2.copyPixels(_loc14_,_loc14_.rect,_SafeStr_4594.topLeft,null,null,true);
                           }
                           else if(_loc24_.scaleV == 4 || _loc24_.scaleH == 4)
                           {
                              _loc26_ = _loc14_.width;
                              var _loc21_:int = _loc14_.height;
                              var _loc11_:int = _SafeStr_4594.width / _loc26_;
                              var _loc31_:int = _SafeStr_4594.height / _loc21_;
                              var _loc17_:int = _SafeStr_4594.width % _loc26_;
                              var _loc7_:int = _SafeStr_4594.height % _loc21_;
                              var _loc27_:Point = new Point(_SafeStr_4594.x,_SafeStr_4594.y);
                              var _loc19_:Rectangle = new Rectangle(0,0,_loc17_,_loc14_.height);
                              var _loc23_:Rectangle = new Rectangle(0,0,_loc14_.width,_loc7_);
                              _loc29_ = 0;
                              while(_loc29_ < _loc31_)
                              {
                                 _loc27_.x = _SafeStr_4594.x;
                                 _loc28_ = 0;
                                 while(_loc28_ < _loc11_)
                                 {
                                    param2.copyPixels(_loc14_,_loc14_.rect,_loc27_,null,null,true);
                                    _loc27_.x += _loc26_;
                                    _loc28_++;
                                 }
                                 if(_loc17_ > 0)
                                 {
                                    param2.copyPixels(_loc14_,_loc19_,_loc27_,null,null,true);
                                 }
                                 _loc27_.y += _loc21_;
                                 _loc29_++;
                              }
                              if(_loc7_ > 0)
                              {
                                 _loc27_.x = _SafeStr_4594.x;
                                 _loc29_ = 0;
                                 while(_loc29_ < _loc11_)
                                 {
                                    param2.copyPixels(_loc14_,_loc23_,_loc27_,null,null,true);
                                    _loc27_.x += _loc26_;
                                    _loc29_++;
                                 }
                              }
                           }
                           else if(_loc14_.width == 1 && _loc14_.height == 1)
                           {
                              _SafeStr_5219.a = _SafeStr_4594.width;
                              _SafeStr_5219.d = _SafeStr_4594.height;
                              _SafeStr_5219.tx = _SafeStr_4594.x;
                              _SafeStr_5219.ty = _SafeStr_4594.y;
                              param2.draw(_loc14_,_SafeStr_5219);
                           }
                           else
                           {
                              if(_SafeStr_4594.width < 1)
                              {
                                 break;
                              }
                              if(_SafeStr_4594.height < 1)
                              {
                                 break;
                              }
                              _SafeStr_5219.a = _SafeStr_4594.width / _loc14_.width;
                              _SafeStr_5219.d = _SafeStr_4594.height / _loc14_.height;
                              _SafeStr_5219.tx = 0;
                              _SafeStr_5219.ty = 0;
                              _loc18_ = new BitmapData(_SafeStr_4594.width,_SafeStr_4594.height,true,0);
                              _loc18_.draw(_loc14_,_SafeStr_5219);
                              param2.copyPixels(_loc18_,_loc18_.rect,_SafeStr_4594.topLeft,null,null,true);
                              _loc18_.dispose();
                           }
                        }
                     }
                     finally
                     {
                        if(_loc20_)
                        {
                           _loc14_.dispose();
                        }
                     }
                  }
                  continue;
               }
               _loc22_++;
            }
         }
      }
      
      protected function drawStaticLayoutEntity(param1:BitmapData, param2:Rectangle, param3:ISkinLayout, param4:SkinLayoutEntity, param5:ISkinTemplate, param6:ISkinTemplateEntity) : void
      {
         var _loc7_:BitmapData = null;
         var _loc8_:Rectangle = param4.region.clone();
         _loc8_.x = _loc8_.x + param2.x;
         _loc8_.y += param2.y;
         switch(param6.type)
         {
            case "bitmap":
               _loc7_ = getBitmapFromCache(param5,param4.name);
               if(param4.scaleH == 1)
               {
                  _loc8_.x += param2.width - param3.width;
               }
               if(param4.scaleV == 1)
               {
                  _loc8_.y += param2.height - param3.height;
               }
               param1.copyPixels(_loc7_,_loc7_.rect,_loc8_.topLeft,null,null,true);
               break;
            case "fill":
               param1.fillRect(_loc8_,param4.color);
         }
      }
      
      protected function getBitmapFromCache(param1:ISkinTemplate, param2:String) : BitmapData
      {
         var _loc5_:String = null;
         var _loc6_:ISkinTemplateEntity = null;
         var _loc4_:BitmapData = null;
         _loc5_ = param2 + "@" + param1.name;
         var _loc3_:BitmapData = _bitmapCache[_loc5_];
         if(_loc3_ == null)
         {
            _loc6_ = param1.getChildByName(param2) as ISkinTemplateEntity;
            if(_loc6_ == null)
            {
               throw new Error("Template entity" + param2 + "not found!");
            }
            _loc4_ = param1.asset.content as BitmapData;
            if(_loc4_ == null)
            {
               throw new Error("Asset " + param1.asset + " not found!");
            }
            _loc3_ = new TrackedBitmapData(this,_loc6_.region.width,_loc6_.region.height,true);
            _loc3_.copyPixels(_loc4_,_loc6_.region,_SafeStr_9887);
            _bitmapCache[_loc5_] = _loc3_;
         }
         return _loc3_;
      }
      
      private function drawBorders(param1:BitmapData, param2:Rectangle, param3:uint) : void
      {
         var _loc4_:int = 0;
         var _loc5_:int = param2.bottom - 1;
         _loc4_ = param2.left;
         while(_loc4_ < param2.right - 1)
         {
            param1.setPixel32(_loc4_,0,param3);
            param1.setPixel32(_loc4_,_loc5_,param3);
            _loc4_++;
         }
         _loc5_ = param2.top;
         while(_loc5_ < param2.bottom - 1)
         {
            param1.setPixel32(0,_loc5_,param3);
            param1.setPixel32(_loc4_,_loc5_,param3);
            _loc5_++;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_4380 = "_-LI"
 * @identifier _SafeStr_4594 = "_-4j"
 * @identifier _SafeStr_5114 = "_-eC"
 * @identifier _SafeStr_5219 = "_-QT"
 * @identifier _SafeStr_5330 = "_-g1p"
 * @identifier _SafeStr_5415 = "_-h15"
 * @identifier _SafeStr_9887 = "_-N7"
 */
