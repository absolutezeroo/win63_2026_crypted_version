package com.sulake.habbo.moderation
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   
   public class MyIssuesView implements IIssueBrowserView
   {
      
      private var _SafeStr_6771:IssueManager;
      
      private var _SafeStr_6139:IssueBrowser;
      
      private var _window:_SafeCls_1828;
      
      private var _SafeStr_9351:IssueListView;
      
      public function MyIssuesView(param1:IssueManager, param2:IssueBrowser, param3:_SafeCls_1828)
      {
         super();
         _SafeStr_6771 = param1;
         _SafeStr_6139 = param2;
         _window = param3;
         _window.visible = false;
         var _loc5_:IItemListWindow = _window.findChildByName("issue_list") as IItemListWindow;
         _SafeStr_9351 = new IssueListView(param1,param2,_loc5_);
         var _loc4_:_SafeCls_1728 = _window.findChildByName("release_all");
         if(_loc4_ != null)
         {
            _loc4_.addEventListener("WME_CLICK",onReturnAll);
         }
      }
      
      public function get view() : _SafeCls_1828
      {
         return _window;
      }
      
      public function set visible(param1:Boolean) : void
      {
         _window.visible = param1;
      }
      
      public function update() : void
      {
         var _loc1_:Array = _SafeStr_6771.getBundles("issue_bundle_my");
         _SafeStr_9351.update(_loc1_);
      }
      
      private function onReturnAll(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6771 == null)
         {
            return;
         }
         _SafeStr_6771.releaseAll();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeStr_6139 = "_-h1h"
 * @identifier _SafeStr_6771 = "_-o1y"
 * @identifier _SafeStr_9351 = "_-C1t"
 */
