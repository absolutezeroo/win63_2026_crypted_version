package com.sulake.habbo.friendbar.landingview.layout
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.IResizeAwareWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces.ISettingsAwareWidget;
   import com.sulake.habbo.friendbar.landingview.interfaces._SafeCls_4473;
   
   public class WidgetContainer implements _SafeCls_47
   {
      
      private var _SafeStr_4549:ILandingViewWidget;
      
      private var _placeholderName:String;
      
      private var _SafeStr_8672:_SafeCls_1828;
      
      private var _SafeStr_5267:Boolean;
      
      private var _SafeStr_6053:CommonWidgetSettings;
      
      public function WidgetContainer(param1:ILandingViewWidget, param2:String, param3:CommonWidgetSettings, param4:_SafeCls_1828 = null)
      {
         super();
         _SafeStr_4549 = param1;
         _placeholderName = param2;
         _SafeStr_6053 = param3;
         _SafeStr_8672 = param4;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_4549)
         {
            _SafeStr_4549.dispose();
            _SafeStr_4549 = null;
         }
         if(_SafeStr_6053)
         {
            _SafeStr_6053 = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_4549 == null && _SafeStr_6053 == null;
      }
      
      public function refresh(param1:_SafeCls_1828) : void
      {
         var _loc3_:_SafeCls_1728 = null;
         var _loc2_:_SafeCls_1828 = _SafeCls_1828(param1.findChildByName("content_background"));
         if(!_SafeStr_5267)
         {
            _SafeStr_5267 = true;
            if(_placeholderName != null)
            {
               _loc3_ = _loc2_.getChildByName(_placeholderName);
               if(_loc3_ == null)
               {
                  return;
               }
               _SafeStr_4549.initialize();
               _loc2_.addChildAt(_SafeStr_4549.container,_loc2_.getChildIndex(_loc3_));
               _SafeStr_4549.container.x = _loc3_.x;
               _SafeStr_4549.container.y = _loc3_.y;
               _loc2_.removeChild(_loc3_);
               _loc3_.dispose();
            }
            else
            {
               if(!(_SafeStr_8672 != null && _SafeStr_4549 != null))
               {
                  return;
               }
               _SafeStr_4549.initialize();
               _SafeStr_8672.addChild(_SafeStr_4549.container);
            }
         }
         if(_SafeStr_4549.container != null)
         {
            if(_SafeStr_4549 is ISettingsAwareWidget && _SafeStr_6053 != null)
            {
               ISettingsAwareWidget(_SafeStr_4549).settings = _SafeStr_6053;
            }
            _SafeStr_4549.refresh();
         }
      }
      
      public function get container() : _SafeCls_1728
      {
         return _SafeStr_4549.container;
      }
      
      public function windowResized() : void
      {
         if(_SafeStr_4549 != null && _SafeStr_4549.container != null && _SafeStr_4549 is IResizeAwareWidget)
         {
            IResizeAwareWidget(_SafeStr_4549).windowResized();
         }
      }
      
      public function disable() : void
      {
         if(_SafeStr_4549 != null && _SafeStr_4549.container != null && _SafeStr_4549 is _SafeCls_4473)
         {
            _SafeCls_4473(_SafeStr_4549).disable();
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_4473 = "_-C2K"
 * @identifier _SafeStr_4549 = "_-1m"
 * @identifier _SafeStr_5267 = "_-W22"
 * @identifier _SafeStr_6053 = "_-31O"
 * @identifier _SafeStr_8672 = "_-N2e"
 */
