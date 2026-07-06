package com.sulake.habbo.window.widgets
{
   import _SafePkg_1789._SafeCls_2154;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.habbo.avatar._SafeCls_67;
   import com.sulake.habbo.avatar._SafeCls_1793;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.filters.ColorMatrixFilter;
   import flash.geom.Matrix;
   import flash.geom.Point;
   
   public class AvatarImageWidget implements _SafeCls_2592, _SafeCls_67
   {
      
      public static const TYPE:String = "avatar_image";
      
      private static const FIGURE_KEY:String = "avatar_image:figure";
      
      private static const SCALE_KEY:String = "avatar_image:scale";
      
      private static const _SafeStr_11403:String = "avatar_image:only_head";
      
      private static const CROPPED_KEY:String = "avatar_image:cropped";
      
      private static const _SafeStr_10837:String = "avatar_image:direction";
      
      private static const _SafeStr_11374:String = "avatar_image:zoomX";
      
      private static const _SafeStr_10499:String = "avatar_image:zoomY";
      
      private static const _SafeStr_6668:Array = ["northeast","east","southeast","south","southwest","west","northwest","north"];
      
      private static const FIGURE_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:figure","hd-180-1.ch-210-66.lg-270-82.sh-290-81","String");
      
      private static const SCALE_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:scale","h","String",false,["sh","h"]);
      
      private static const ONLY_HEAD_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:only_head",false,"Boolean");
      
      private static const CROPPED_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:cropped",false,"Boolean");
      
      private static const DIRECTION_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:direction",_SafeStr_6668[2],"String",false,_SafeStr_6668);
      
      private static const ZOOM_X_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:zoomX",1,"Number");
      
      private static const ZOOM_Y_DEFAULT:PropertyStruct = new PropertyStruct("avatar_image:zoomY",1,"Number");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _bitmap:_SafeCls_2133;
      
      private var _SafeStr_5784:IRegionWindow;
      
      private var _SafeStr_5551:String = String(FIGURE_DEFAULT.value);
      
      private var _SafeStr_8804:Boolean = false;
      
      private var _SafeStr_4751:String = String(SCALE_DEFAULT.value);
      
      private var _SafeStr_5615:Boolean = Boolean(ONLY_HEAD_DEFAULT.value);
      
      private var _cropped:Boolean = Boolean(CROPPED_DEFAULT.value);
      
      private var _SafeStr_4615:int = _SafeStr_6668.indexOf(String(DIRECTION_DEFAULT.value));
      
      private var _SafeStr_5904:Number = Number(ZOOM_X_DEFAULT.value);
      
      private var _SafeStr_6039:Number = Number(ZOOM_Y_DEFAULT.value);
      
      private var _SafeStr_5971:int;
      
      private var _SafeStr_7443:Boolean;
      
      private const rc:Number = 0.3333333333333333;
      
      private const gc:Number = 0.3333333333333333;
      
      private const bc:Number = 0.3333333333333333;
      
      public function AvatarImageWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("avatar_image_xml").content as XML) as _SafeCls_1828;
         _bitmap = _SafeStr_4667.findChildByName("bitmap") as _SafeCls_2133;
         _SafeStr_5784 = _SafeStr_4667.findChildByName("region") as IRegionWindow;
         _SafeStr_5784.addEventListener("WME_CLICK",onClick);
         refresh();
         _SafeStr_4738.rootWindow = _SafeStr_4667;
         _SafeStr_4667.width = _SafeStr_4738.width;
         _SafeStr_4667.height = _SafeStr_4738.height;
      }
      
      private static function cleanupAvatarString(param1:String) : String
      {
         return param1 == null || param1.length == 0 ? String(FIGURE_DEFAULT.value) : param1.replace(/NaN/g,"");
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
            if(_SafeStr_7443)
            {
               _windowManager.avatarRenderer.events.removeEventListener("AVATAR_RENDER_READY",onAvatarRendererReady);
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
         _loc1_.push(ONLY_HEAD_DEFAULT.withValue(_SafeStr_5615));
         _loc1_.push(CROPPED_DEFAULT.withValue(_cropped));
         _loc1_.push(DIRECTION_DEFAULT.withValue(_SafeStr_6668[_SafeStr_4615]));
         _loc1_.push(ZOOM_X_DEFAULT.withValue(_SafeStr_5904));
         _loc1_.push(ZOOM_Y_DEFAULT.withValue(_SafeStr_6039));
         return _loc1_;
      }
      
      public function set properties(param1:Array) : void
      {
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "avatar_image:figure":
                  figure = String(_loc2_.value);
                  break;
               case "avatar_image:scale":
                  scale = String(_loc2_.value);
                  break;
               case "avatar_image:only_head":
                  onlyHead = Boolean(_loc2_.value);
                  break;
               case "avatar_image:cropped":
                  cropped = Boolean(_loc2_.value);
                  break;
               case "avatar_image:direction":
                  direction = _SafeStr_6668.indexOf(String(_loc2_.value));
                  break;
               case "avatar_image:zoomX":
                  zoomX = Number(_loc2_.value);
                  break;
               case "avatar_image:zoomY":
                  zoomY = Number(_loc2_.value);
            }
         }
      }
      
      public function get figure() : String
      {
         return _SafeStr_5551;
      }
      
      public function set figure(param1:String) : void
      {
         if(param1 != _SafeStr_5551)
         {
            _SafeStr_8804 = param1 == null || param1.length == 0;
            _SafeStr_5551 = cleanupAvatarString(param1);
            refresh();
         }
      }
      
      public function get scale() : String
      {
         return _SafeStr_4751;
      }
      
      public function set scale(param1:String) : void
      {
         if(param1 != _SafeStr_4751)
         {
            _SafeStr_4751 = param1;
            refresh();
         }
      }
      
      public function get onlyHead() : Boolean
      {
         return _SafeStr_5615;
      }
      
      public function set onlyHead(param1:Boolean) : void
      {
         if(param1 != _SafeStr_5615)
         {
            _SafeStr_5615 = param1;
            refresh();
         }
      }
      
      public function get cropped() : Boolean
      {
         return _cropped;
      }
      
      public function set cropped(param1:Boolean) : void
      {
         if(param1 != _cropped)
         {
            _cropped = param1;
            refresh();
         }
      }
      
      public function get direction() : int
      {
         return _SafeStr_4615;
      }
      
      public function set direction(param1:int) : void
      {
         if(param1 != _SafeStr_4615)
         {
            _SafeStr_4615 = param1;
            refresh();
         }
      }
      
      public function get zoomX() : Number
      {
         return _SafeStr_5904;
      }
      
      public function set zoomX(param1:Number) : void
      {
         if(param1 != _SafeStr_5904)
         {
            _SafeStr_5904 = param1;
            refresh();
         }
      }
      
      public function get zoomY() : Number
      {
         return _SafeStr_6039;
      }
      
      public function set zoomY(param1:Number) : void
      {
         if(param1 != _SafeStr_6039)
         {
            _SafeStr_6039 = param1;
            refresh();
         }
      }
      
      public function get userId() : int
      {
         return _SafeStr_5971;
      }
      
      public function set userId(param1:int) : void
      {
         if(_SafeStr_5971 != param1)
         {
            _SafeStr_5971 = param1;
            _SafeStr_5784.visible = _SafeStr_5971 > 0;
         }
      }
      
      public function avatarImageReady(param1:String) : void
      {
         if(cleanupAvatarString(param1) == _SafeStr_5551)
         {
            refresh();
         }
      }
      
      private function onAvatarRendererReady(param1:Event) : void
      {
         _SafeStr_7443 = false;
         _windowManager.avatarRenderer.events.removeEventListener("AVATAR_RENDER_READY",onAvatarRendererReady);
         refresh();
      }
      
      private function refresh() : void
      {
         var _loc3_:Number = NaN;
         var _loc1_:_SafeCls_1793 = null;
         var _loc2_:String = null;
         _bitmap.bitmap = null;
         if(_windowManager.avatarRenderer != null)
         {
            if(!_windowManager.avatarRenderer.isReady)
            {
               if(!_SafeStr_7443)
               {
                  _windowManager.avatarRenderer.events.addEventListener("AVATAR_RENDER_READY",onAvatarRendererReady);
                  _SafeStr_7443 = true;
               }
            }
            else
            {
               _loc3_ = _SafeStr_4751 == "h" ? 1 : 0.5;
               _loc1_ = _windowManager.avatarRenderer.createAvatarImage(_SafeStr_5551,"h",null,this);
               if(_loc1_ != null)
               {
                  _loc1_.setDirection(_SafeStr_5615 ? "head" : "full",_SafeStr_4615);
                  if(_cropped)
                  {
                     _bitmap.bitmap = _loc1_.getCroppedImage(_SafeStr_5615 ? "head" : "full",_loc3_);
                  }
                  else
                  {
                     _bitmap.bitmap = _loc1_.getImage(_SafeStr_5615 ? "head" : "full",true,_loc3_);
                  }
                  if(_SafeStr_8804)
                  {
                     greyBitmap(_bitmap);
                  }
                  _bitmap.disposesBitmap = true;
                  _loc1_.dispose();
               }
            }
         }
         if(_bitmap.bitmap == null || _bitmap.bitmap.width < 2)
         {
            _loc2_ = "placeholder_avatar" + (_SafeStr_4751 == "sh" ? "_small" : "") + (_SafeStr_5615 ? "_head" : "") + (_cropped ? "_cropped" : "") + "_png";
            _bitmap.bitmap = _windowManager.assets.getAssetByName(_loc2_).content as BitmapData;
            _bitmap.disposesBitmap = false;
            greyBitmap(_bitmap);
         }
         if(_SafeStr_5904 != 1 || _SafeStr_6039 != 1)
         {
            _bitmap.bitmap = zoomBitmapData(_bitmap.bitmap,_SafeStr_5904,_SafeStr_6039);
            _bitmap.disposesBitmap = true;
         }
         _bitmap.invalidate();
         _SafeStr_4738.width = _bitmap.bitmap.width;
         _SafeStr_4738.height = _bitmap.bitmap.height;
      }
      
      private function zoomBitmapData(param1:BitmapData, param2:Number, param3:Number) : BitmapData
      {
         var _loc4_:BitmapData = new BitmapData(param1.width * param2,param1.height * param3,true,0);
         var _loc5_:Matrix = new Matrix();
         _loc5_.scale(param2,param3);
         _loc4_.draw(param1,_loc5_);
         return _loc4_;
      }
      
      private function greyBitmap(param1:_SafeCls_2133) : void
      {
         _bitmap.bitmap.applyFilter(_bitmap.bitmap,_bitmap.bitmap.rect,new Point(),new ColorMatrixFilter([0.3333333333333333,0.3333333333333333,0.3333333333333333,0,0,0.3333333333333333,0.3333333333333333,0.3333333333333333,0,0,0.3333333333333333,0.3333333333333333,0.3333333333333333,0,0,0,0,0,1,0]));
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_5971 > 0)
         {
            _windowManager.communication.connection.send(new _SafeCls_2154(_SafeStr_5971));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_67 = "_-81f"
 * @identifier _SafeCls_1793 = "_-H2u"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2154 = "_-Az"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4615 = "_-Nx"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_4751 = "_-2S"
 * @identifier _SafeStr_5551 = "_-F2b"
 * @identifier _SafeStr_5615 = "_-L1v"
 * @identifier _SafeStr_5784 = "_-I1O"
 * @identifier _SafeStr_5904 = "_-F2"
 * @identifier _SafeStr_5971 = "_-E11"
 * @identifier _SafeStr_6039 = "_-a2H"
 * @identifier _SafeStr_6668 = "_-Wn"
 * @identifier _SafeStr_7443 = "_-I2K"
 * @identifier _SafeStr_8804 = "_-WB"
 * @identifier _SafeStr_10499 = "_-F2I"
 * @identifier _SafeStr_10837 = "_-o4"
 * @identifier _SafeStr_11374 = "_-XM"
 * @identifier _SafeStr_11403 = "_-DI"
 */
