package com.sulake.habbo.roomevents.wired_menu.tabs
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.roomevents.wired_menu.WiredMenuController;
   
   public class WiredMenuTabConfig
   {
      
      private var _SafeStr_4872:String;
      
      private var _SafeStr_8424:Class;
      
      private var _SafeStr_9508:Boolean;
      
      private var _SafeStr_8895:Boolean;
      
      private var _SafeStr_7700:Boolean;
      
      public function WiredMenuTabConfig(param1:String, param2:Class, param3:Boolean = true, param4:Boolean = true, param5:Boolean = true)
      {
         super();
         _SafeStr_4872 = param1;
         _SafeStr_8424 = param2;
         _SafeStr_9508 = param3;
         _SafeStr_8895 = param4;
         _SafeStr_7700 = param5;
      }
      
      public function get id() : String
      {
         return _SafeStr_4872;
      }
      
      public function get tabButtonName() : String
      {
         return "top_view_" + _SafeStr_4872 + "_button";
      }
      
      public function get containerName() : String
      {
         return _SafeStr_4872 + "_container";
      }
      
      public function get titleLocalizationKey() : String
      {
         return "wiredmenu." + _SafeStr_4872 + ".title";
      }
      
      public function createTab(param1:WiredMenuController, param2:_SafeCls_1828) : _SafeCls_2512
      {
         return new _SafeStr_8424(param1,param2);
      }
      
      public function get isCreateImmediately() : Boolean
      {
         return _SafeStr_9508;
      }
      
      public function get isReusable() : Boolean
      {
         return _SafeStr_8895;
      }
      
      public function get isEnabled() : Boolean
      {
         return _SafeStr_7700;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2512 = "_-c1l"
 * @identifier _SafeStr_4872 = "_-fR"
 * @identifier _SafeStr_7700 = "_-p1B"
 * @identifier _SafeStr_8424 = "_-H1E"
 * @identifier _SafeStr_8895 = "_-W2Z"
 * @identifier _SafeStr_9508 = "_-N17"
 */
