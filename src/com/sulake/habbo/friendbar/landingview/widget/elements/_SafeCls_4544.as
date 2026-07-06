package com.sulake.habbo.friendbar.landingview.widget.elements
{
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.widget.GenericWidget;
   
   public class _SafeCls_4544 extends _SafeCls_4524
   {
      
      private var _categoryCode:String;
      
      public function _SafeCls_4544()
      {
         super();
      }
      
      override protected function onClick() : void
      {
         landingView.goToRoom(_categoryCode);
         landingView.tracking.trackGoogle("landingView","click_promotedroom" + _categoryCode);
      }
      
      override public function initialize(param1:HabboLandingView, param2:_SafeCls_1728, param3:Array, param4:GenericWidget) : void
      {
         super.initialize(param1,param2,param3,param4);
         if(param3.length > 1)
         {
            _categoryCode = param3[2];
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_4524 = "_-fk"
 * @identifier _SafeCls_4544 = "_-81d"
 */
