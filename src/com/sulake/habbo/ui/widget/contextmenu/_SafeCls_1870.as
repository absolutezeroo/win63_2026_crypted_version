package com.sulake.habbo.ui.widget.contextmenu
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.friendlist._SafeCls_66;
   import com.sulake.habbo.ui.widget.IRoomWidgetMessageListener;
   import com.sulake.habbo.window._SafeCls_63;
   
   public interface _SafeCls_1870
   {
      
      function get assets() : _SafeCls_76;
      
      function get windowManager() : _SafeCls_63;
      
      function get messageListener() : IRoomWidgetMessageListener;
      
      function get catalog() : IHabboCatalog;
      
      function get friendList() : _SafeCls_66;
      
      function removeView(param1:ContextInfoView, param2:Boolean) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_66 = "_-No"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1870 = "_-GU"
 */
