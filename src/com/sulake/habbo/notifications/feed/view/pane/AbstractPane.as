package com.sulake.habbo.notifications.feed.view.pane
{
   import com.sulake.core.runtime.exceptions.Exception;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.habbo.notifications.feed.NotificationView;
   
   public class AbstractPane implements _SafeCls_4036
   {
      
      public static const PANE_VIEW_LEVEL_BASE:int = 0;
      
      public static const PANE_VIEW_LEVEL_FEED:int = 1;
      
      public static const PANE_VIEW_LEVEL_MODAL:int = 2;
      
      protected var _SafeStr_5769:Boolean;
      
      protected var _SafeStr_5659:Boolean;
      
      private var _SafeStr_9316:int;
      
      protected var _window:_SafeCls_1828;
      
      protected var _SafeStr_4684:NotificationView;
      
      protected var _name:String;
      
      public function AbstractPane(param1:String, param2:NotificationView, param3:_SafeCls_1828, param4:int)
      {
         super();
         if(param3 == null)
         {
            throw new Exception("Window was null for feed pane: " + param1);
         }
         _name = param1;
         _SafeStr_4684 = param2;
         _SafeStr_9316 = param4;
         _window = param3;
      }
      
      public function dispose() : void
      {
         _SafeStr_5769 = true;
      }
      
      public function get disposed() : Boolean
      {
         return _SafeStr_5769;
      }
      
      public function get name() : String
      {
         return _name;
      }
      
      public function get paneLevel() : int
      {
         return _SafeStr_9316;
      }
      
      public function set isVisible(param1:Boolean) : void
      {
         _SafeStr_5659 = param1;
         _window.visible = _SafeStr_5659;
      }
      
      public function get isVisible() : Boolean
      {
         return _SafeStr_5659;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_4036 = "_-e1V"
 * @identifier _SafeStr_4684 = "_-V2g"
 * @identifier _SafeStr_5659 = "_-T1w"
 * @identifier _SafeStr_5769 = "_-P3"
 * @identifier _SafeStr_9316 = "_-WK"
 */
