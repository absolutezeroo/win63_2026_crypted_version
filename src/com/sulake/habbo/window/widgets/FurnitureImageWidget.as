package com.sulake.habbo.window.widgets
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.room.IStuffData;
   import com.sulake.habbo.room._SafeCls_2163;
   import com.sulake.habbo.room._SafeCls_1739;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.room.utils.Vector3d;
   import flash.display.BitmapData;
   
   public class FurnitureImageWidget implements _SafeCls_3791, _SafeCls_1739
   {
      
      public static const TYPE:String = "furniture_image";
      
      private static const _SafeStr_11502:String = "furniture_image:furnitureType";
      
      private static const SCALE_KEY:String = "furniture_image:scale";
      
      private static const _SafeStr_10837:String = "furniture_image:direction";
      
      private static const ITEM_TYPE_FLOOR:int = 0;
      
      private static const ITEM_TYPE_WALL:int = 1;
      
      private static const _SafeStr_6668:Array = ["northeast","east","southeast","south","southwest","west","northwest","north"];
      
      private static const SCALES:Array = [32,64];
      
      private static const FURNITURE_TYPE_DEFAULT:PropertyStruct = new PropertyStruct("furniture_image:furnitureType","table_plasto_square","String",false);
      
      private static const SCALE_DEFAULT:PropertyStruct = new PropertyStruct("furniture_image:scale",64,"int",false,SCALES);
      
      private static const DIRECTION_DEFAULT:PropertyStruct = new PropertyStruct("furniture_image:direction",_SafeStr_6668[2],"String",false,_SafeStr_6668);
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _bitmap:_SafeCls_2133;
      
      private var _SafeStr_5784:IRegionWindow;
      
      private var _SafeStr_6828:String = "table_plasto_square";
      
      private var _SafeStr_4751:int = int(SCALE_DEFAULT.value);
      
      private var _SafeStr_4615:int = _SafeStr_6668.indexOf(String(DIRECTION_DEFAULT.value));
      
      private var _SafeStr_6216:_SafeCls_481;
      
      private var _SafeStr_7590:String;
      
      private var _SafeStr_5296:int = 0;
      
      private var _SafeStr_6565:IStuffData = null;
      
      public function FurnitureImageWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_6216 = new _SafeCls_481();
         _SafeStr_4667 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("furniture_image_xml").content as XML) as _SafeCls_1828;
         _bitmap = _SafeStr_4667.findChildByName("bitmap") as _SafeCls_2133;
         _SafeStr_5784 = _SafeStr_4667.findChildByName("region") as IRegionWindow;
         _SafeStr_5784.addEventListener("WME_CLICK",onClick);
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
               _SafeStr_5784.removeEventListener("WME_CLICK",onClick);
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
         _loc1_.push(FURNITURE_TYPE_DEFAULT.withValue(_SafeStr_6828));
         _loc1_.push(SCALE_DEFAULT.withValue(_SafeStr_4751));
         _loc1_.push(DIRECTION_DEFAULT.withValue(_SafeStr_6668[_SafeStr_4615]));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "furniture_image:furnitureType":
                  furnitureType = String(_loc2_.value);
                  break;
               case "furniture_image:scale":
                  scale = int(_loc2_.value);
                  break;
               case "furniture_image:direction":
                  direction = _SafeStr_6668.indexOf(String(_loc2_.value));
            }
         }
      }
      
      public function get furnitureType() : String
      {
         return _SafeStr_6828;
      }
      
      public function set furnitureType(param1:String) : void
      {
         _SafeStr_6828 = param1;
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
      
      public function imageReady(param1:int, param2:BitmapData) : void
      {
         var _loc3_:String = _SafeStr_6216.getValue(param1);
         if(_loc3_ == _SafeStr_6828)
         {
            refresh();
         }
      }
      
      public function imageFailed(param1:int) : void
      {
      }
      
      private function refresh() : void
      {
         var _loc1_:_SafeCls_2163 = null;
         var _loc2_:String = null;
         var _loc5_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:String = null;
         _bitmap.bitmap = null;
         if(_windowManager.roomEngine != null)
         {
            _loc2_ = "std";
            _loc5_ = _windowManager.roomEngine.getFurnitureTypeId(_SafeStr_6828);
            if(_SafeStr_5296 == 0)
            {
               _loc1_ = _windowManager.roomEngine.getFurnitureImage(_loc5_,new Vector3d(_SafeStr_4615 * 45,0,0),_SafeStr_4751,this,0,_SafeStr_7590,-1,-1,_SafeStr_6565);
            }
            else
            {
               _loc1_ = _windowManager.roomEngine.getWallItemImage(_loc5_,new Vector3d(_SafeStr_4615 * 45,0,0),_SafeStr_4751,this,0,_SafeStr_6565 ? _SafeStr_6565.getLegacyString() : "");
            }
            if(_loc1_ != null)
            {
               _loc4_ = _loc1_.id;
               _SafeStr_6216.remove(_loc4_);
               if(_loc4_ > 0)
               {
                  _SafeStr_6216.add(_loc4_,_SafeStr_6828);
               }
               _bitmap.bitmap = _loc1_.data;
               _bitmap.disposesBitmap = true;
            }
         }
         if(_bitmap.bitmap == null || _bitmap.bitmap.width < 2)
         {
            _loc3_ = "placeholder_furni" + (_SafeStr_4751 == 32 ? "_small" : "") + "_png";
            _bitmap.bitmap = _windowManager.assets.getAssetByName(_loc3_).content as BitmapData;
            _bitmap.disposesBitmap = false;
         }
         _bitmap.invalidate();
         _SafeStr_4738.width = _bitmap.bitmap.width;
         _SafeStr_4738.height = _bitmap.bitmap.height;
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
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
 * @identifier _SafeCls_3791 = "_-k1e"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_5296 = "_-W19"
 * @identifier _SafeStr_5784 = "_-I1O"
 * @identifier _SafeStr_6216 = "_-K2m"
 * @identifier _SafeStr_6565 = "_-C1q"
 * @identifier _SafeStr_6668 = "_-Wn"
 * @identifier _SafeStr_6828 = "_-el"
 * @identifier _SafeStr_7590 = "_-h1q"
 * @identifier _SafeStr_10837 = "_-o4"
 * @identifier _SafeStr_11502 = "_-A1J"
 */
