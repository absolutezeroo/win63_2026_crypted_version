package com.sulake.habbo.friendbar.landingview.layout.backgroundobjects
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import flash.events.EventDispatcher;
   
   public class BackgroundObject implements _SafeCls_47, _SafeCls_64
   {
      
      private var _SafeStr_4872:int;
      
      private var _window:_SafeCls_1728;
      
      private var _SafeStr_4546:EventDispatcher;
      
      private var _SafeStr_5599:IStaticBitmapWrapperWindow;
      
      public function BackgroundObject(param1:int, param2:_SafeCls_1828, param3:EventDispatcher, param4:HabboLandingView, param5:String, param6:Boolean = false)
      {
         super();
         _SafeStr_4872 = param1;
         _window = param2;
         _SafeStr_4546 = param3;
         if(param6)
         {
            _SafeStr_5599 = IStaticBitmapWrapperWindow(param4.getXmlWindow("moving_object"));
         }
         else
         {
            _SafeStr_5599 = IStaticBitmapWrapperWindow(param4.getXmlWindow("moving_object_floating"));
         }
         param2.addChild(_SafeStr_5599);
      }
      
      public function dispose() : void
      {
         _window = null;
         _SafeStr_5599 = null;
      }
      
      public function get disposed() : Boolean
      {
         return _window == null;
      }
      
      public function set sprite(param1:IStaticBitmapWrapperWindow) : void
      {
         _SafeStr_5599 = param1;
      }
      
      public function get sprite() : IStaticBitmapWrapperWindow
      {
         return _SafeStr_5599;
      }
      
      public function get window() : _SafeCls_1728
      {
         return _window;
      }
      
      public function set window(param1:_SafeCls_1728) : void
      {
         _window = param1;
      }
      
      public function get events() : EventDispatcher
      {
         return _SafeStr_4546;
      }
      
      public function get id() : int
      {
         return _SafeStr_4872;
      }
      
      public function update(param1:uint) : void
      {
         if(!_SafeStr_5599)
         {
            return;
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_4546 = "_-1"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_5599 = "_-P2l"
 */
