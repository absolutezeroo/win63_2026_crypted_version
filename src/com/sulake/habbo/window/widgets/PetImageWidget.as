package com.sulake.habbo.window.widgets
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.avatar.pets.PetFigureData;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   import flash.geom.Matrix;
   
   public class PetImageWidget implements _SafeCls_3710, _SafeCls_1739
   {
      
      public static const TYPE:String = "pet_image";
      
      private static const FIGURE_KEY:String = "pet_image:figure";
      
      private static const SCALE_KEY:String = "pet_image:scale";
      
      private static const _SafeStr_10837:String = "pet_image:direction";
      
      private static const _SafeStr_11374:String = "pet_image:zoomX";
      
      private static const _SafeStr_10499:String = "pet_image:zoomY";
      
      private static const SHRINK_ON_OVERFLOW_KEY:String = "pet_image:shrink_on_overflow";
      
      private static const _SafeStr_6668:Array = ["northeast","east","southeast","south","southwest","west","northwest","north"];
      
      private static const SCALES:Array = [32,64];
      
      private static const FIGURE_DEFAULT:PropertyStruct = new PropertyStruct("pet_image:figure","1 0 ffffff","String");
      
      private static const SCALE_DEFAULT:PropertyStruct = new PropertyStruct("pet_image:scale",64,"int",false,SCALES);
      
      private static const DIRECTION_DEFAULT:PropertyStruct = new PropertyStruct("pet_image:direction",_SafeStr_6668[2],"String",false,_SafeStr_6668);
      
      private static const ZOOM_X_DEFAULT:PropertyStruct = new PropertyStruct("pet_image:zoomX",1,"Number");
      
      private static const ZOOM_Y_DEFAULT:PropertyStruct = new PropertyStruct("pet_image:zoomY",1,"Number");
      
      private static const SHRINK_ON_OVERFLOW_DEFAULT:PropertyStruct = new PropertyStruct("pet_image:shrink_on_overflow",false,"Boolean");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _bitmap:_SafeCls_2133;
      
      private var _SafeStr_5784:IRegionWindow;
      
      private var _SafeStr_5551:String = String(FIGURE_DEFAULT.value);
      
      private var _SafeStr_4751:int = int(SCALE_DEFAULT.value);
      
      private var _SafeStr_4615:int = _SafeStr_6668.indexOf(String(DIRECTION_DEFAULT.value));
      
      private var _SafeStr_5904:Number = Number(ZOOM_X_DEFAULT.value);
      
      private var _SafeStr_6039:Number = Number(ZOOM_Y_DEFAULT.value);
      
      private var _shrinkOnOverflow:Boolean = Boolean(SHRINK_ON_OVERFLOW_DEFAULT.value);
      
      private var _SafeStr_6216:_SafeCls_481;
      
      private var _SafeStr_6283:BitmapData;
      
      public function PetImageWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_6216 = new _SafeCls_481();
         _SafeStr_4667 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("pet_image_xml").content as XML) as _SafeCls_1828;
         _bitmap = _SafeStr_4667.findChildByName("bitmap") as _SafeCls_2133;
         _SafeStr_5784 = _SafeStr_4667.findChildByName("region") as IRegionWindow;
         refresh();
         _SafeStr_4738.rootWindow = _SafeStr_4667;
         _SafeStr_4667.width = _SafeStr_4738.width;
         _SafeStr_4667.height = _SafeStr_4738.height;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_SafeStr_5784 != null)
            {
               _SafeStr_5784.dispose();
               _SafeStr_5784 = null;
            }
            _bitmap = null;
            if(_SafeStr_4667 != null)
            {
               _SafeStr_4667.dispose();
               _SafeStr_4667 = null;
            }
            if(_SafeStr_4738 != null)
            {
               _SafeStr_4738.rootWindow = null;
               _SafeStr_4738 = null;
            }
            _windowManager = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get iterator() : IIterator
      {
         return EmptyIterator.INSTANCE;
      }
      
      public function get properties() : Array
      {
         var _loc1_:Array = [];
         if(_disposed)
         {
            return _loc1_;
         }
         _loc1_.push(FIGURE_DEFAULT.withValue(_SafeStr_5551));
         _loc1_.push(SCALE_DEFAULT.withValue(_SafeStr_4751));
         _loc1_.push(DIRECTION_DEFAULT.withValue(_SafeStr_6668[_SafeStr_4615]));
         _loc1_.push(ZOOM_X_DEFAULT.withValue(_SafeStr_5904));
         _loc1_.push(ZOOM_Y_DEFAULT.withValue(_SafeStr_6039));
         _loc1_.push(SHRINK_ON_OVERFLOW_DEFAULT.withValue(_shrinkOnOverflow));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "pet_image:figure":
                  figure = String(_loc2_.value);
                  break;
               case "pet_image:scale":
                  scale = int(_loc2_.value);
                  break;
               case "pet_image:direction":
                  direction = _SafeStr_6668.indexOf(String(_loc2_.value));
                  break;
               case "pet_image:zoomX":
                  zoomX = Number(_loc2_.value);
                  break;
               case "pet_image:zoomY":
                  zoomY = Number(_loc2_.value);
                  break;
               case "pet_image:shrink_on_overflow":
                  shrinkOnOverflow = Boolean(_loc2_.value);
            }
         }
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function set figure(param1:String) : void
      {
         _SafeStr_5551 = cleanupAvatarString(param1);
         refresh();
      }
      
      public function get scale() : int
      {
         return _SafeStr_4751;
      }
      
      public function set scale(param1:int) : void
      {
         _SafeStr_4751 = param1;
         refresh();
      }
      
      public function get direction() : int
      {
         return _SafeStr_4615;
      }
      
      public function set direction(param1:int) : void
      {
         _SafeStr_4615 = param1;
         refresh();
      }
      
      public function get shrinkOnOverflow() : Boolean
      {
         return _shrinkOnOverflow;
      }
      
      public function set shrinkOnOverflow(param1:Boolean) : void
      {
         _shrinkOnOverflow = param1;
         refresh();
      }
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         var _loc3_:String = _SafeStr_6216.getValue(param1);
         if(_loc3_ != null)
         {
            if(cleanupAvatarString(_loc3_) == _SafeStr_5551)
            {
               refresh();
            }
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      public function refresh() : void
      {
         var _loc4_:String = null;
         var _loc2_:_SafeCls_2163 = null;
         var _loc6_:int = 0;
         var _loc5_:String = null;
         if(_bitmap == null)
         {
            return;
         }
         _bitmap.bitmap = null;
         _bitmap.blend = _SafeStr_4738.blend;
         var _loc1_:PetFigureData = new PetFigureData(_SafeStr_5551);
         if(_windowManager.roomEngine != null)
         {
            _loc4_ = "std";
            _loc2_ = _windowManager.roomEngine.getPetImage(_loc1_.typeId,_loc1_.paletteId,_loc1_.color,new Vector3d(_SafeStr_4615 * 45),scale,this,true,0,_loc1_.customParts,_loc4_);
            if(_loc2_ != null)
            {
               _loc6_ = _loc2_.id;
               _SafeStr_6216.remove(_loc6_);
               if(_loc6_ > 0)
               {
                  _SafeStr_6216.add(_loc6_,_SafeStr_5551);
               }
               _bitmap.bitmap = _loc2_.data;
               _bitmap.disposesBitmap = true;
            }
         }
         if(_bitmap.bitmap == null || _bitmap.bitmap.width < 2)
         {
            _loc5_ = "placeholder_pet" + (_SafeStr_4751 == 32 ? "_small" : "") + "_png";
            _bitmap.bitmap = _windowManager.assets.getAssetByName(_loc5_).content as BitmapData;
            _bitmap.disposesBitmap = false;
         }
         var _loc7_:Number = zoomX;
         var _loc3_:Number = zoomY;
         _SafeStr_6283 = _bitmap.bitmap;
         if(_shrinkOnOverflow && (_SafeStr_6283.width * zoomX > _SafeStr_4738.width || _SafeStr_6283.height * zoomY > _SafeStr_4738.height))
         {
            _loc7_ *= 0.5;
            _loc3_ *= 0.5;
         }
         if(_loc7_ != 1 || _loc3_ != 1)
         {
            _bitmap.bitmap = zoomBitmapData(_bitmap.bitmap,_loc7_,_loc3_);
         }
         _bitmap.invalidate();
      }
      
      private function zoomBitmapData(param1:BitmapData, param2:Number, param3:Number) : BitmapData
      {
         var _loc5_:Number = param1.width * param2;
         var _loc6_:Number = param1.height * param3;
         var _loc4_:BitmapData = new BitmapData(_loc5_,_loc6_,true,0);
         var _loc7_:Matrix = new Matrix();
         _loc7_.scale(param2,param3);
         _loc4_.draw(param1,_loc7_);
         return _loc4_;
      }
      
      private function cleanupAvatarString(param1:String) : String
      {
         return param1 == null ? String(FIGURE_DEFAULT.value) : param1.replace(/NaN/g,"");
      }
      
      public function get zoomX() : Number
      {
         return _SafeStr_5904;
      }
      
      public function get zoomY() : Number
      {
         return _SafeStr_6039;
      }
      
      public function set zoomX(param1:Number) : void
      {
         _SafeStr_5904 = param1;
         refresh();
      }
      
      public function set zoomY(param1:Number) : void
      {
         _SafeStr_6039 = param1;
         refresh();
      }
      
      public function get petWidth() : int
      {
         if(_SafeStr_6283 == null)
         {
            return 0;
         }
         return _SafeStr_6283.width;
      }
      
      public function get petHeight() : int
      {
         if(_SafeStr_6283 == null)
         {
            return 0;
         }
         return _SafeStr_6283.height;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1739 = "_-V2z"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2163 = "_-6Q"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_3710 = "_-M17"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5784 = "_-I1O"
 * @identifier _SafeStr_5904 = "_-F2"
 * @identifier _SafeStr_6039 = "_-a2H"
 * @identifier _SafeStr_6216 = "_-K2m"
 * @identifier _SafeStr_6283 = "_-91M"
 * @identifier _SafeStr_6668 = "_-Wn"
 * @identifier _SafeStr_10499 = "_-F2I"
 * @identifier _SafeStr_10837 = "_-o4"
 * @identifier _SafeStr_11374 = "_-XM"
 */
