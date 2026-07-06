package com.sulake.habbo.friendbar.view.tabs.tokens
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.motion.DropBounce;
   import com.sulake.core.window.motion._SafeCls_3405;
   import com.sulake.habbo.friendbar.data._SafeCls_3113;
   import com.sulake.habbo.game._SafeCls_60;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.geom.Rectangle;
   
   public class Token implements _SafeCls_47
   {
      
      protected static var _WINDOW_MANAGER:_SafeCls_63;
      
      protected static var _SafeStr_9746:_SafeCls_76;
      
      protected static var _GAMES:_SafeCls_60;
      
      protected static const TITLE:String = "title";
      
      protected static const MESSAGE:String = "message";
      
      protected static const ICON_RECTANGLE:Rectangle = new Rectangle(0,0,25,25);
      
      protected var _icon:IRegionWindow;
      
      protected var _window:_SafeCls_1828;
      
      protected var _disposed:Boolean;
      
      protected var _SafeStr_6873:_SafeCls_3113;
      
      public function Token(param1:_SafeCls_3113)
      {
         super();
         _SafeStr_6873 = param1;
      }
      
      public static function set WINDOWING(param1:_SafeCls_63) : void
      {
         _WINDOW_MANAGER = param1;
      }
      
      public static function set ASSETS(param1:_SafeCls_76) : void
      {
         _SafeStr_9746 = param1;
      }
      
      public static function set GAMES(param1:_SafeCls_60) : void
      {
         _GAMES = param1;
      }
      
      public function get typeCode() : int
      {
         return _SafeStr_6873.typeCode;
      }
      
      public function get viewOnce() : Boolean
      {
         return _SafeStr_6873.viewOnce;
      }
      
      public function get notification() : _SafeCls_3113
      {
         return _SafeStr_6873;
      }
      
      public function get iconElement() : _SafeCls_1728
      {
         return _icon;
      }
      
      public function get windowElement() : _SafeCls_1728
      {
         return _window;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(_window)
         {
            _window.dispose();
            _window = null;
         }
         if(_icon)
         {
            _icon.dispose();
            _icon = null;
         }
         _SafeStr_6873 = null;
         _disposed = true;
      }
      
      protected function prepare(param1:String, param2:String, param3:String, param4:String) : void
      {
         _window = _WINDOW_MANAGER.buildFromXML(_SafeStr_9746.getAssetByName(param3).content as XML) as _SafeCls_1828;
         _window.findChildByName("title").caption = param1;
         _window.findChildByName("message").caption = param2 ? param2 : "";
         _icon = _WINDOW_MANAGER.create("ICON_" + typeCode,5,0,1,Token.ICON_RECTANGLE) as IRegionWindow;
         _icon.mouseThreshold = 0;
         var _loc5_:IStaticBitmapWrapperWindow = _WINDOW_MANAGER.create("BITMAP_" + typeCode,23,0,0,Token.ICON_RECTANGLE) as IStaticBitmapWrapperWindow;
         _loc5_.assetUri = param4;
         _icon.addChild(_loc5_);
         if(_SafeCls_3405.getMotionByTarget(_icon) == null)
         {
            _SafeCls_3405.runMotion(new DropBounce(_icon,600,32));
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_60 = "_-io"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_3113 = "_-67"
 * @identifier _SafeCls_3405 = "_-V25"
 * @identifier _SafeStr_6873 = "_-Tx"
 * @identifier _SafeStr_9746 = "_-GO"
 */
