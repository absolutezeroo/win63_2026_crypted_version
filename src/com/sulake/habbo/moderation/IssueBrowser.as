package com.sulake.habbo.moderation
{
   import com.sulake.core.assets.XmlAsset;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.ISelectableWindow;
   import com.sulake.core.window.components.ITabButtonWindow;
   import com.sulake.core.window.components.ITabContextWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.habbo.window._SafeCls_63;
   
   public class IssueBrowser
   {
      
      private const MY_ISSUES:String = "my_issues";
      
      private const OPEN_ISSUES:String = "open_issues";
      
      private const PICKED_ISSUES:String = "picked_issues";
      
      private const CLOSED_ISSUES:String = "closed_issues";
      
      private var _SafeStr_6771:IssueManager;
      
      private var _windowManager:_SafeCls_63;
      
      private var _assets:_SafeCls_76;
      
      private var _window:_SafeCls_2110;
      
      private var _tabContext:ITabContextWindow;
      
      private var _SafeStr_5468:IIssueBrowserView;
      
      private var _SafeStr_9493:IIssueBrowserView;
      
      private var _SafeStr_9877:IIssueBrowserView;
      
      private var _SafeStr_8944:PickedIssuesView;
      
      public function IssueBrowser(param1:IssueManager, param2:_SafeCls_63, param3:_SafeCls_76)
      {
         super();
         _SafeStr_6771 = param1;
         _windowManager = param2;
         _assets = param3;
      }
      
      public function get windowManager() : _SafeCls_63
      {
         return _windowManager;
      }
      
      public function get assets() : _SafeCls_76
      {
         return _assets;
      }
      
      public function get issueManager() : IssueManager
      {
         return _SafeStr_6771;
      }
      
      public function show() : void
      {
         if(_window == null)
         {
            createMainFrame();
         }
         _window.visible = true;
         _window.activate();
         update();
      }
      
      public function isOpen() : Boolean
      {
         return _window != null && Boolean(_window.visible);
      }
      
      private function createMainFrame() : void
      {
         var _loc1_:_SafeCls_1728 = null;
         var _loc5_:_SafeCls_1728 = null;
         var _loc6_:_SafeCls_1728 = null;
         var _loc2_:ITabButtonWindow = null;
         var _loc4_:int = 0;
         if(_window == null)
         {
            _window = createWindow("issue_browser_xml") as _SafeCls_2110;
            if(_window == null)
            {
               return;
            }
            _loc1_ = _window.desktop;
            _window.x = _loc1_.width / 2 - _window.width / 2;
            _window.y = _loc1_.height / 2 - _window.height / 2;
            _loc5_ = _window.findChildByTag("close");
            if(_loc5_ != null)
            {
               _loc5_.addEventListener("WME_CLICK",onClose);
            }
            _loc6_ = _window.findChildByName("auto_pick");
            if(_loc6_ != null)
            {
               _loc6_.addEventListener("WME_CLICK",onAutoPick);
            }
            _tabContext = _window.findChildByName("tab_context") as ITabContextWindow;
            _loc4_ = 0;
            while(_loc4_ < _tabContext.numTabItems)
            {
               _loc2_ = _tabContext.getTabItemAt(_loc4_);
               _loc2_.addEventListener("WE_SELECTED",onTabSelected);
               _loc4_++;
            }
            _SafeStr_9493 = new MyIssuesView(issueManager,this,_window.findChildByName("my_issues_prototype") as _SafeCls_1828);
            _SafeStr_9877 = new OpenIssuesView(issueManager,this,_window.findChildByName("open_issues_prototype") as _SafeCls_1828);
            _SafeStr_8944 = new PickedIssuesView(issueManager,this,_window.findChildByName("picked_issues_prototype") as _SafeCls_1828);
         }
         _tabContext = _window.findChildByName("tab_context") as ITabContextWindow;
         if(_tabContext == null || _tabContext.container == null)
         {
            return;
         }
         var _loc3_:ISelectableWindow = _tabContext.selector.getSelectableByName("open_issues");
         _tabContext.selector.setSelected(_loc3_);
      }
      
      private function selectView(param1:String) : void
      {
         var _loc2_:IIssueBrowserView = getView(param1);
         if(_SafeStr_5468 == _loc2_)
         {
            return;
         }
         if(_SafeStr_5468 != null)
         {
            _SafeStr_5468.visible = false;
         }
         _SafeStr_5468 = _loc2_;
         if(_SafeStr_5468 == null)
         {
            return;
         }
         _SafeStr_5468.view.width = _tabContext.container.width;
         _SafeStr_5468.view.height = _tabContext.container.height;
         _SafeStr_5468.visible = true;
         _SafeStr_5468.update();
      }
      
      private function getView(param1:String) : IIssueBrowserView
      {
         switch(param1)
         {
            case "my_issues":
               return _SafeStr_9493;
            case "open_issues":
               return _SafeStr_9877;
            case "picked_issues":
               return _SafeStr_8944;
            default:
               return null;
         }
      }
      
      private function onTabSelected(param1:_SafeCls_1884) : void
      {
         if(param1 == null || param1.window == null)
         {
            return;
         }
         selectView(param1.window.name);
      }
      
      public function update() : void
      {
         if(_window == null || !_window.visible)
         {
            return;
         }
         if(_SafeStr_5468 == null)
         {
            return;
         }
         _SafeStr_5468.update();
      }
      
      public function createWindow(param1:String) : _SafeCls_1728
      {
         if(_windowManager == null || _assets == null)
         {
            return null;
         }
         var _loc2_:XmlAsset = _assets.getAssetByName(param1) as XmlAsset;
         if(_loc2_ == null || _loc2_.content == null)
         {
            return null;
         }
         return _windowManager.buildFromXML(_loc2_.content as XML);
      }
      
      private function onClose(param1:WindowMouseEvent) : void
      {
         _window.visible = false;
      }
      
      private function onAutoPick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_6771 != null)
         {
            _SafeStr_6771.autoPick("issue browser pick next");
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeStr_5468 = "_-Ue"
 * @identifier _SafeStr_6771 = "_-o1y"
 * @identifier _SafeStr_8944 = "_-32b"
 * @identifier _SafeStr_9493 = "_-DU"
 * @identifier _SafeStr_9877 = "_-fC"
 */
