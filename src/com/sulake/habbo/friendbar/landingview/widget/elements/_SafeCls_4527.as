package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.elements.IElementHandler;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4527 implements IElementHandler
   {
      
      public function _SafeCls_4527()
      {
         super();
      }
      
      public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         var _loc8_:String = param3[2];
         var _loc5_:_SafeCls_1828 = _SafeCls_1828(param2);
         _loc5_.findChildByName("badge_desc").caption = "";
         var _loc6_:IStaticBitmapWrapperWindow = IStaticBitmapWrapperWindow(_loc5_.findChildByName("badge_image"));
         var _loc7_:String = "${image.library.url}album1584/" + param3[1] + ".png";
         _SafeCls_51.log("IMAGE: " + _loc7_);
         _loc6_.assetUri = _loc7_;
      }
      
      public function refresh() : void
      {
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_4527 = "_-T1p"
 */
