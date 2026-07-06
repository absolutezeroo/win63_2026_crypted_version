package com.sulake.habbo.friendbar.landingview.widget
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.friendbar.landingview.HabboLandingView;
   import com.sulake.habbo.friendbar.landingview.interfaces.ILandingViewWidget;
   import com.sulake.habbo.window.widgets._SafeCls_2592;
   
   public class SafetyQuizPromoWidget implements ILandingViewWidget
   {
      
      private var _landingView:HabboLandingView;
      
      private var _container:_SafeCls_1828;
      
      private var _disposed:Boolean;
      
      public function SafetyQuizPromoWidget(param1:HabboLandingView)
      {
         super();
         _landingView = param1;
      }
      
      public function initialize() : void
      {
         _container = _SafeCls_1828(_landingView.getXmlWindow("safety_quiz_promo"));
         _container.procedure = widgetProcedure;
         refresh();
      }
      
      private function widgetProcedure(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK" && param2.name == "safety_quiz_button")
         {
            _landingView.habboHelp.showSafetyBooklet();
         }
      }
      
      public function refresh() : void
      {
         if(_container != null && !_container.disposed)
         {
            _SafeCls_2592(_SafeCls_2270(_container.findChildByName("avatar")).widget).figure = _landingView.sessionDataManager.figure;
         }
      }
      
      public function get container() : _SafeCls_1728
      {
         return _container;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_container != null)
            {
               _container.dispose();
               _container = null;
            }
            _landingView = null;
            _disposed = true;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeCls_2592 = "_-v6"
 */
