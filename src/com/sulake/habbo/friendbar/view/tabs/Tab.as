package com.sulake.habbo.friendbar.view.tabs
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.friendbar.data._SafeCls_1720;
   import com.sulake.habbo.friendbar.view._SafeCls_1757;
   import com.sulake.habbo.friendbar.view.utils.TextCropper;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.game._SafeCls_60;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.tracking._SafeCls_72;
   import com.sulake.habbo.window._SafeCls_63;
   import flash.geom.Point;
   
   public class Tab implements ITab
   {
      
      public static var WIDTH:int = 127;
      
      public static var HEIGHT:int = 36;
      
      public static var DATA:_SafeCls_1720;
      
      public static var FRIENDS:_SafeCls_66;
      
      public static var GAMES:_SafeCls_60;
      
      public static var VIEW:_SafeCls_1757;
      
      public static var ASSETS:_SafeCls_76;
      
      public static var WINDOWING:_SafeCls_63;
      
      public static var _SafeStr_4996:_SafeCls_85;
      
      public static var TRACKING:_SafeCls_72;
      
      public static var CROPPER:TextCropper;
      
      public static var AVATAR_RENDER_MANAGER:_SafeCls_581;
      
      protected static const _SafeStr_11141:Boolean = false;
      
      protected static const _MOTION_TIME:int = 80;
      
      protected static const _SafeStr_10788:int = 3;
      
      protected var _window:_SafeCls_1828;
      
      protected var _SafeStr_4656:Boolean;
      
      private var _SafeStr_7702:Boolean;
      
      private var _selected:Boolean;
      
      private var _disposed:Boolean;
      
      public function Tab()
      {
         super();
      }
      
      public function get window() : _SafeCls_1828
      {
         return _window;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function get recycled() : Boolean
      {
         return _SafeStr_4656;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      protected function get exposed() : Boolean
      {
         return _SafeStr_7702;
      }
      
      public function select(param1:Boolean) : void
      {
         conceal();
         _selected = true;
      }
      
      public function deselect(param1:Boolean) : void
      {
         _selected = false;
      }
      
      public function recycle() : void
      {
         conceal();
         _SafeStr_4656 = true;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
            _disposed = true;
         }
      }
      
      protected function expose() : void
      {
         _SafeStr_7702 = true;
      }
      
      protected function conceal() : void
      {
         _SafeStr_7702 = false;
      }
      
      protected function onMouseClick(param1:WindowMouseEvent) : void
      {
         if(disposed || recycled)
         {
            return;
         }
         if(selected)
         {
            VIEW.deSelect(true);
         }
         else
         {
            VIEW.selectTab(this,true);
         }
      }
      
      protected function onMouseOver(param1:WindowMouseEvent) : void
      {
         if(disposed || recycled)
         {
            return;
         }
         if(!selected)
         {
            expose();
         }
      }
      
      protected function onMouseOut(param1:WindowMouseEvent) : void
      {
         if(disposed || recycled || _window == null)
         {
            return;
         }
         if(!selected)
         {
            if(!_window.hitTestGlobalPoint(new Point(param1.stageX,param1.stageY)))
            {
               conceal();
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_60 = "_-io"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_72 = "_-V1V"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1720 = "_-H2U"
 * @identifier _SafeCls_1757 = "_-e1j"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4656 = "_-q6"
 * @identifier _SafeStr_4996 = "_-X2"
 * @identifier _SafeStr_7702 = "_-4Q"
 * @identifier _SafeStr_10788 = "_-BD"
 * @identifier _SafeStr_11141 = "_-W1U"
 */
