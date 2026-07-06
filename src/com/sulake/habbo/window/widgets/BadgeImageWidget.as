package com.sulake.habbo.window.widgets
{
   import _SafePkg_1731._SafeCls_2824;
   import _SafePkg_1731._SafeCls_1922;
   import _SafePkg_1789._SafeCls_1949;
   import com.sulake.core.assets._SafeCls_3338;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.iterators.EmptyIterator;
   import com.sulake.core.window.utils.IIterator;
   import com.sulake.core.window.utils.PropertyStruct;
   import com.sulake.core.window.utils._SafeCls_1989;
   import com.sulake.habbo.window.HabboWindowManagerComponent;
   import com.sulake.habbo.window.enum._SafeCls_3232;
   import flash.display.BitmapData;
   import flash.events.TimerEvent;
   import flash.filters.ColorMatrixFilter;
   import flash.filters.GlowFilter;
   import flash.geom.Point;
   import flash.utils.Timer;
   
   public class BadgeImageWidget implements _SafeCls_2654, _SafeCls_3338
   {
      
      public static const TYPE:String = "badge_image";
      
      private static const _SafeStr_11732:String = "badge_image:type";
      
      private static const _SafeStr_11650:String = "badge_image:badge_id";
      
      private static const NO_GLOW_COLOR:int = -1;
      
      private static const GLOW_DURATION_MS:int = 1000;
      
      private static const GLOW_TIMER_DELAY_MS:int = 16;
      
      private static const PENDING_GLOW_MAX_WAIT_MS:int = 5000;
      
      private static const _SafeStr_11736:Number = 0.7;
      
      private static const INNER_GLOW_MAX_ALPHA:Number = 0.22;
      
      private static const COLOR_MATRIX_MIX_MAX:Number = 0.48;
      
      private static const COLOR_MATRIX_OFFSET_MAX:Number = 80;
      
      private static const TYPE_DEFAULT:PropertyStruct = new PropertyStruct("badge_image:type","normal","String",false,_SafeCls_3232.ALL);
      
      private static const ID_DEFAULT:PropertyStruct = new PropertyStruct("badge_image:badge_id","","String");
      
      private var _disposed:Boolean;
      
      private var _SafeStr_4738:_SafeCls_2270;
      
      private var _windowManager:HabboWindowManagerComponent;
      
      private var _SafeStr_6595:Boolean;
      
      private var _SafeStr_4667:_SafeCls_1828;
      
      private var _bitmap:IStaticBitmapWrapperWindow;
      
      private var _SafeStr_5784:IRegionWindow;
      
      private var _SafeStr_4778:String = String(TYPE_DEFAULT.value);
      
      private var _SafeStr_5053:String = String(ID_DEFAULT.value);
      
      private var _groupId:int;
      
      private var _glowColor:int = -1;
      
      private var _SafeStr_7135:_SafeCls_1922;
      
      private var _SafeStr_6396:_SafeCls_2824;
      
      private var _SafeStr_5189:Timer;
      
      private var _SafeStr_7318:Boolean;
      
      private var _glowRestoreFilters:Array;
      
      private var _SafeStr_6032:Timer;
      
      private var _pendingGlowAssetUri:String;
      
      private var _pendingGlowColor:int = -1;
      
      private var _SafeStr_7984:int = 1000;
      
      public function BadgeImageWidget(param1:_SafeCls_2270, param2:HabboWindowManagerComponent)
      {
         super();
         _SafeStr_4738 = param1;
         _windowManager = param2;
         _SafeStr_4667 = _windowManager.buildFromXML(_windowManager.assets.getAssetByName("badge_image_xml").content as XML) as _SafeCls_1828;
         _bitmap = _SafeStr_4667.findChildByName("bitmap") as IStaticBitmapWrapperWindow;
         _SafeStr_5784 = _SafeStr_4667.findChildByName("region") as IRegionWindow;
         _SafeStr_5784.addEventListener("WME_CLICK",onClick);
         _SafeStr_4738.rootWindow = _SafeStr_4667;
         _SafeStr_4667.width = _SafeStr_4738.width;
         _SafeStr_4667.height = _SafeStr_4738.height;
      }
      
      private static function easeInOutCubic(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param1 / param4;
         var _loc6_:Number = -(_loc5_ * 1.75 - 0.7) * (_loc5_ * 1.75 - 0.7) + 1;
         return param2 + param3 * _loc6_;
      }
      
      private static function clamp01(param1:Number) : Number
      {
         if(param1 < 0)
         {
            return 0;
         }
         if(param1 > 1)
         {
            return 1;
         }
         return param1;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            clearGlow();
            groupId = 0;
            if(_SafeStr_5784 != null)
            {
               _SafeStr_5784.removeEventListener("WME_CLICK",onClick);
               _SafeStr_5784.dispose();
               _SafeStr_5784 = null;
            }
            _bitmap = null;
            _glowRestoreFilters = null;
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
         var _loc2_:Array = [];
         if(_disposed)
         {
            return _loc2_;
         }
         _loc2_.push(TYPE_DEFAULT.withValue(_SafeStr_4778));
         _loc2_.push(ID_DEFAULT.withValue(_SafeStr_5053));
         for each(var _loc1_ in _bitmap.properties)
         {
            if(_loc1_.key != "asset_uri")
            {
               _loc2_.push(_loc1_.withNameSpace("badge_image"));
            }
         }
         return _loc2_;
      }
      
      public function set properties(param1:Array) : void
      {
         _SafeStr_6595 = true;
         var _loc3_:Array = [];
         for each(var _loc2_ in param1)
         {
            switch(_loc2_.key)
            {
               case "badge_image:type":
                  type = String(_loc2_.value);
                  break;
               case "badge_image:badge_id":
                  badgeId = String(_loc2_.value);
            }
            if(_loc2_.key != "badge_image:asset_uri")
            {
               _loc3_.push(_loc2_.withoutNameSpace());
            }
         }
         _bitmap.properties = _loc3_;
         _SafeStr_6595 = false;
         refresh();
      }
      
      public function get type() : String
      {
         return _SafeStr_4778;
      }
      
      public function set type(param1:String) : void
      {
         _SafeStr_4778 = param1;
         refresh();
      }
      
      public function get badgeId() : String
      {
         return _SafeStr_5053;
      }
      
      public function set badgeId(param1:String) : void
      {
         if(_SafeStr_5053 != param1)
         {
            clearGlow();
            _glowColor = -1;
         }
         _SafeStr_5053 = param1;
         refresh();
      }
      
      public function get groupId() : int
      {
         return _groupId;
      }
      
      public function set groupId(param1:int) : void
      {
         _groupId = param1;
         var _loc2_:Boolean = _SafeStr_4778 == "group" && _groupId > 0;
         if(_windowManager != null && _windowManager.communication != null)
         {
            if(!_loc2_ && _SafeStr_6396 != null)
            {
               _windowManager.communication.removeHabboConnectionMessageEvent(_SafeStr_7135);
               _windowManager.communication.removeHabboConnectionMessageEvent(_SafeStr_6396);
               _SafeStr_7135 = null;
               _SafeStr_6396 = null;
            }
            else if(_loc2_ && _SafeStr_6396 == null)
            {
               _SafeStr_7135 = new _SafeCls_1922(onGroupDetailsChanged);
               _SafeStr_6396 = new _SafeCls_2824(onHabboGroupBadges);
               _windowManager.communication.addHabboConnectionMessageEvent(_SafeStr_7135);
               _windowManager.communication.addHabboConnectionMessageEvent(_SafeStr_6396);
            }
         }
      }
      
      public function get glowColor() : int
      {
         return _glowColor;
      }
      
      public function set glowColor(param1:int) : void
      {
         _glowColor = param1;
         if(_glowColor < 0 && (_SafeStr_7318 || _pendingGlowAssetUri != null))
         {
            clearGlow();
         }
      }
      
      public function get bitmapData() : BitmapData
      {
         return _SafeCls_1989(_bitmap).bitmapData;
      }
      
      public function get pivotPoint() : uint
      {
         return _bitmap.pivotPoint;
      }
      
      public function set pivotPoint(param1:uint) : void
      {
         _bitmap.pivotPoint = param1;
         _bitmap.invalidate();
      }
      
      public function get stretchedX() : Boolean
      {
         return _bitmap.stretchedX;
      }
      
      public function set stretchedX(param1:Boolean) : void
      {
         _bitmap.stretchedX = param1;
         _bitmap.invalidate();
      }
      
      public function get stretchedY() : Boolean
      {
         return _bitmap.stretchedY;
      }
      
      public function set stretchedY(param1:Boolean) : void
      {
         _bitmap.stretchedY = param1;
         _bitmap.invalidate();
      }
      
      public function get zoomX() : Number
      {
         return _bitmap.zoomX;
      }
      
      public function set zoomX(param1:Number) : void
      {
         _bitmap.zoomX = param1;
         _bitmap.invalidate();
      }
      
      public function get zoomY() : Number
      {
         return _bitmap.zoomY;
      }
      
      public function set zoomY(param1:Number) : void
      {
         _bitmap.zoomY = param1;
         _bitmap.invalidate();
      }
      
      public function get greyscale() : Boolean
      {
         return _bitmap.greyscale;
      }
      
      public function set greyscale(param1:Boolean) : void
      {
         _bitmap.greyscale = param1;
         _bitmap.invalidate();
      }
      
      public function get etchingColor() : uint
      {
         return _bitmap.etchingColor;
      }
      
      public function set etchingColor(param1:uint) : void
      {
         _bitmap.etchingColor = param1;
         _bitmap.invalidate();
      }
      
      public function get fitSizeToContents() : Boolean
      {
         return _bitmap.fitSizeToContents;
      }
      
      public function set fitSizeToContents(param1:Boolean) : void
      {
         _bitmap.fitSizeToContents = param1;
         _bitmap.invalidate();
      }
      
      private function onClick(param1:WindowMouseEvent) : void
      {
         if(_groupId > 0)
         {
            _windowManager.communication.connection.send(new _SafeCls_1949(_groupId,true));
         }
      }
      
      public function refresh() : void
      {
         if(_SafeStr_6595)
         {
            return;
         }
         var _loc1_:String = assetUri;
         if(_pendingGlowAssetUri != null && _pendingGlowAssetUri != _loc1_)
         {
            cancelPendingGlow();
         }
         _bitmap.assetUri = _loc1_;
         _bitmap.blend = _SafeStr_4738.blend;
         _bitmap.invalidate();
      }
      
      public function playGlow(param1:uint, param2:int = 500, param3:Number = 1.04) : void
      {
         if(_disposed || _bitmap == null || _SafeStr_4738 == null)
         {
            return;
         }
         _glowColor = param1 & 0xFFFFFF;
         if(param2 <= 0)
         {
            param2 = 1000;
         }
         clearGlow();
         var _loc4_:String = assetUri;
         if(_loc4_ == null || _loc4_.length == 0 || _windowManager == null || _windowManager.resourceManager == null)
         {
            return;
         }
         _pendingGlowAssetUri = _loc4_;
         _pendingGlowColor = _glowColor;
         _SafeStr_7984 = param2;
         _SafeStr_6032 = new Timer(5000,1);
         _SafeStr_6032.addEventListener("timerComplete",onPendingGlowTimeout);
         _SafeStr_6032.start();
         _windowManager.resourceManager.retrieveAsset(_pendingGlowAssetUri,this);
      }
      
      public function clearGlow() : void
      {
         cancelPendingGlow();
         if(_SafeStr_5189 != null)
         {
            _SafeStr_5189.stop();
            _SafeStr_5189.removeEventListener("timer",onGlowTick);
            _SafeStr_5189.removeEventListener("timerComplete",onGlowComplete);
            _SafeStr_5189 = null;
         }
         if(!_SafeStr_7318)
         {
            return;
         }
         if(_SafeStr_4738 != null)
         {
            _SafeStr_4738.filters = _glowRestoreFilters ?? [];
         }
         refresh();
         _SafeStr_7318 = false;
      }
      
      public function receiveAsset(param1:_SafeCls_1742, param2:String) : void
      {
         if(_disposed || _pendingGlowAssetUri == null || _windowManager == null || _windowManager.resourceManager == null)
         {
            return;
         }
         if(!_windowManager.resourceManager.isSameAsset(_pendingGlowAssetUri,param2))
         {
            return;
         }
         if(_bitmap == null || _bitmap.assetUri != _pendingGlowAssetUri || _bitmap.bitmapData == null)
         {
            return;
         }
         var _loc3_:int = _pendingGlowColor;
         var _loc4_:int = _SafeStr_7984;
         cancelPendingGlow();
         startGlowAnimation(uint(_loc3_),_loc4_);
      }
      
      private function get assetUri() : String
      {
         var _loc1_:String = "";
         if(_SafeStr_5053 != null && _SafeStr_5053.length > 0)
         {
            switch(_SafeStr_4778)
            {
               case "normal":
                  _loc1_ = "${image.library.url}album1584/" + _SafeStr_5053 + ".png";
                  break;
               case "group":
                  _loc1_ = _windowManager.getProperty("group.badge.url").replace("%imagerdata%",_SafeStr_5053);
                  break;
               case "perk":
                  _loc1_ = "${image.library.url}perk/" + _SafeStr_5053 + ".png";
            }
         }
         return _loc1_;
      }
      
      private function forceRefresh(param1:int, param2:String) : void
      {
         if(param1 != _groupId)
         {
            return;
         }
         _SafeStr_5053 = param2;
         _windowManager.resourceManager.removeAsset(assetUri);
         refresh();
      }
      
      private function onGroupDetailsChanged(param1:_SafeCls_1922) : void
      {
         forceRefresh(param1.groupId,_SafeStr_5053);
      }
      
      private function onHabboGroupBadges(param1:_SafeCls_2824) : void
      {
         if(param1.badges.hasKey(_groupId))
         {
            forceRefresh(_groupId,param1.badges[_groupId]);
         }
      }
      
      private function applyGlowStrength(param1:Number) : void
      {
         if(_SafeStr_4738 == null)
         {
            return;
         }
         param1 = clamp01(param1);
         var _loc2_:Array = _glowRestoreFilters != null ? _glowRestoreFilters.concat() : [];
         if(param1 > 0.001 && _glowColor >= 0)
         {
            _loc2_.push(createOuterGlowFilter(uint(_glowColor),param1));
            _loc2_.push(createInnerGlowFilter(uint(_glowColor),param1));
            _loc2_.push(createColorTintFilter(uint(_glowColor),param1));
         }
         _SafeStr_4738.filters = _loc2_;
      }
      
      private function startGlowAnimation(param1:uint, param2:int) : void
      {
         _glowColor = param1 & 0xFFFFFF;
         _glowRestoreFilters = _SafeStr_4738.filters != null ? _SafeStr_4738.filters.concat() : [];
         _SafeStr_7318 = true;
         applyGlowStrength(0);
         var _loc3_:int = Math.max(1,int(param2 / 16));
         _SafeStr_5189 = new Timer(16,_loc3_);
         _SafeStr_5189.addEventListener("timer",onGlowTick);
         _SafeStr_5189.addEventListener("timerComplete",onGlowComplete);
         _SafeStr_5189.start();
      }
      
      private function cancelPendingGlow() : void
      {
         if(_SafeStr_6032 != null)
         {
            _SafeStr_6032.stop();
            _SafeStr_6032.removeEventListener("timerComplete",onPendingGlowTimeout);
            _SafeStr_6032 = null;
         }
         _pendingGlowAssetUri = null;
         _pendingGlowColor = -1;
         _SafeStr_7984 = 1000;
      }
      
      private function createOuterGlowFilter(param1:uint, param2:Number) : GlowFilter
      {
         return new GlowFilter(param1,0.7 * param2,4 + param2 * 4,4 + param2 * 4,1 + param2 * 1.2,2,false,false);
      }
      
      private function createInnerGlowFilter(param1:uint, param2:Number) : GlowFilter
      {
         return new GlowFilter(param1,0.22 * param2,2 + param2 * 2,2 + param2 * 2,0.8 + param2 * 0.6,1,true,false);
      }
      
      private function createColorTintFilter(param1:uint, param2:Number) : ColorMatrixFilter
      {
         var _loc3_:Number = (param1 >> 16 & 0xFF) / 255;
         var _loc4_:Number = (param1 >> 8 & 0xFF) / 255;
         var _loc5_:Number = (param1 & 0xFF) / 255;
         var _loc8_:Number = 0.48 * param2;
         var _loc7_:Number = _loc8_ * 0.05;
         var _loc6_:Number = 80 * param2;
         return new ColorMatrixFilter([1 - _loc8_ + _loc8_ * _loc3_,_loc7_ * _loc4_,_loc7_ * _loc5_,0,_loc3_ * _loc6_,_loc7_ * _loc3_,1 - _loc8_ + _loc8_ * _loc4_,_loc7_ * _loc5_,0,_loc4_ * _loc6_,_loc7_ * _loc3_,_loc7_ * _loc4_,1 - _loc8_ + _loc8_ * _loc5_,0,_loc5_ * _loc6_,0,0,0,1,0]);
      }
      
      private function onGlowTick(param1:TimerEvent) : void
      {
         if(_SafeStr_5189 == null)
         {
            return;
         }
         var _loc2_:Number = easeInOutCubic(_SafeStr_5189.currentCount,0,1,_SafeStr_5189.repeatCount);
         applyGlowStrength(_loc2_);
      }
      
      private function onGlowComplete(param1:TimerEvent) : void
      {
         clearGlow();
      }
      
      private function onPendingGlowTimeout(param1:TimerEvent) : void
      {
         cancelPendingGlow();
      }
      
      public function get etchingPoint() : Point
      {
         return new Point(0,1);
      }
      
      public function get wrapX() : Boolean
      {
         return false;
      }
      
      public function set wrapX(param1:Boolean) : void
      {
      }
      
      public function get wrapY() : Boolean
      {
         return false;
      }
      
      public function set wrapY(param1:Boolean) : void
      {
      }
      
      public function get flipX() : Boolean
      {
         return _bitmap.flipX;
      }
      
      public function set flipX(param1:Boolean) : void
      {
         _bitmap.flipX = param1;
         _bitmap.invalidate();
      }
      
      public function get flipY() : Boolean
      {
         return _bitmap.flipY;
      }
      
      public function set flipY(param1:Boolean) : void
      {
         _bitmap.flipY = param1;
         _bitmap.invalidate();
      }
      
      public function get rotation() : Number
      {
         return 0;
      }
      
      public function set rotation(param1:Number) : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1922 = "_-rQ"
 * @identifier _SafeCls_1949 = "_-1S"
 * @identifier _SafeCls_1989 = "_-01T"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2654 = "_-nL"
 * @identifier _SafeCls_2824 = "_-Y1"
 * @identifier _SafeCls_3232 = "_-K2A"
 * @identifier _SafeCls_3338 = "_-Kq"
 * @identifier _SafePkg_1731 = "_-41W"
 * @identifier _SafePkg_1789 = "_-R1j"
 * @identifier _SafeStr_4667 = "_-T2n"
 * @identifier _SafeStr_4738 = "_-Sa"
 * @identifier _SafeStr_4778 = "_-Z2q"
 * @identifier _SafeStr_5053 = "_-oP"
 * @identifier _SafeStr_5189 = "_-n1d"
 * @identifier _SafeStr_5784 = "_-I1O"
 * @identifier _SafeStr_6032 = "_-x19"
 * @identifier _SafeStr_6396 = "_-B2u"
 * @identifier _SafeStr_6595 = "_-O2D"
 * @identifier _SafeStr_7135 = "_-U2f"
 * @identifier _SafeStr_7318 = "_-G1"
 * @identifier _SafeStr_7984 = "_-S2D"
 * @identifier _SafeStr_11650 = "_-Xc"
 * @identifier _SafeStr_11732 = "_-ND"
 * @identifier _SafeStr_11736 = "_-o1X"
 */
