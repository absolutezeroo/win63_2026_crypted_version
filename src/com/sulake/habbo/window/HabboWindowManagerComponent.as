package com.sulake.habbo.window
{
   import com.sulake.core.assets.IResourceManager;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime.ComponentDependency;
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime.IIDProfiler;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_580;
   import com.sulake.core.runtime._SafeCls_50;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.utils.ErrorReportStorage;
   import com.sulake.core.utils._SafeCls_1806;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.utils.profiler.ProfilerAgentTask;
   import com.sulake.core.window.IInputEventTracker;
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window._SafeCls_2028;
   import com.sulake.core.window._SafeCls_1954;
   import com.sulake.core.window._SafeCls_65;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window._SafeCls_62;
   import com.sulake.core.window._SafeCls_61;
   import com.sulake.core.window.components.HTMLTextController;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2270;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.events.*;
   import com.sulake.core.window.graphics.SkinContainer;
   import com.sulake.core.window.graphics.WindowRenderer;
   import com.sulake.core.window.graphics._SafeCls_2170;
   import com.sulake.core.window.graphics.renderer.ISkinRenderer;
   import com.sulake.core.window.theme.IThemeManager;
   import com.sulake.core.window.tools.*;
   import com.sulake.core.window.utils.DefaultAttStruct;
   import com.sulake.core.window.utils.INotify;
   import com.sulake.core.window.utils.MouseCursorControl;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.core.window.utils._SafeCls_1786;
   import com.sulake.core.window.utils._SafeCls_2125;
   import com.sulake.habbo.avatar._SafeCls_581;
   import com.sulake.habbo.catalog.IHabboCatalog;
   import com.sulake.habbo.communication._SafeCls_73;
   import com.sulake.habbo.freeflowchat._SafeCls_70;
   import com.sulake.habbo.localization._SafeCls_85;
   import com.sulake.habbo.room.IRoomEngine;
   import com.sulake.habbo.session.ISessionDataManager;
   import com.sulake.habbo.window.handlers.HabbletLinkHandler;
   import com.sulake.habbo.window.theme.ThemeManager;
   import com.sulake.habbo.window.utils.AlertDialog;
   import com.sulake.habbo.window.utils.AlertDialogWithLink;
   import com.sulake.habbo.window.utils.ConfirmDialog;
   import com.sulake.habbo.window.utils.ElementPointerHandler;
   import com.sulake.habbo.window.utils.IModalDialog;
   import com.sulake.habbo.window.utils.ModalDialog;
   import com.sulake.habbo.window.utils.SimpleAlertDialog;
   import com.sulake.habbo.window.utils._SafeCls_1859;
   import com.sulake.habbo.window.utils.floorplaneditor.BCFloorPlanEditor;
   import com.sulake.habbo.window.utils.habbopedia.HabboPagesViewer;
   import com.sulake.habbo.window.widgets.WidgetClasses;
   import com.sulake.iid.IIDAvatarRenderManager;
   import com.sulake.iid.IIDHabboCatalog;
   import com.sulake.iid.IIDHabboCommunicationManager;
   import com.sulake.iid.IIDHabboConfigurationManager;
   import com.sulake.iid.IIDHabboFreeFlowChat;
   import com.sulake.iid.IIDHabboLocalizationManager;
   import com.sulake.iid.IIDRoomEngine;
   import com.sulake.iid.IIDSessionDataManager;
   import flash.events.Event;
   import flash.external.ExternalInterface;
   import flash.geom.Rectangle;
   import flash.system.Capabilities;
   import flash.text.StyleSheet;
   import flash.utils.getTimer;
   
   public class HabboWindowManagerComponent extends _SafeCls_50 implements _SafeCls_63, _SafeCls_62, _SafeCls_61, _SafeCls_64, IInputEventTracker, _SafeCls_65
   {
      
      private static const NUMBER_OF_CONTEXT_LAYERS:uint = 4;
      
      private static const DEFAULT_CONTEXT_LAYER_INDEX:uint = 1;
      
      private static const TRACKING_EVENT_INPUT:Event = new Event("HABBO_WINDOW_TRACKING_EVENT_INPUT");
      
      private static const TRACKING_EVENT_RENDER:Event = new Event("HABBO_WINDOW_TRACKING_EVENT_RENDER");
      
      private static const TRACKING_EVENT_SLEEP:Event = new Event("HABBO_WINDOW_TRACKING_EVENT_SLEEP");
      
      private var _localization:_SafeCls_85;
      
      private var _windowContextArray:Array;
      
      private var _SafeStr_5852:_SafeCls_1954;
      
      private var _windowRenderer:_SafeCls_2170;
      
      private var _SafeStr_5462:SkinContainer;
      
      private var _SafeStr_7083:Boolean = false;
      
      private var _SafeStr_8698:ProfilerOutput;
      
      private var _profilerAgentTaskUpdate:ProfilerAgentTask;
      
      private var _profilerAgentTaskRedraw:ProfilerAgentTask;
      
      private var _SafeStr_9870:ThemeManager;
      
      private var _SafeStr_6246:ResourceManager;
      
      private var _hintManager:HintManager;
      
      private var _avatarRenderer:_SafeCls_581;
      
      private var _communication:_SafeCls_73;
      
      private var _sessionDataManager:ISessionDataManager;
      
      private var _freeFlowChat:_SafeCls_70;
      
      private var _catalog:IHabboCatalog;
      
      private var _SafeStr_4755:Boolean = false;
      
      private var _roomEngine:IRoomEngine;
      
      private var _SafeStr_11070:uint;
      
      private var _bcfloorPlanEditor:BCFloorPlanEditor;
      
      private var _SafeStr_6365:HabboPagesViewer;
      
      private var _SafeStr_6338:HabbletLinkHandler;
      
      private var _SafeStr_7160:ElementPointerHandler;
      
      public function HabboWindowManagerComponent(param1:_SafeCls_54, param2:uint = 0, param3:_SafeCls_76 = null)
      {
         super(param1,param2,param3);
         _SafeCls_1806.refresh();
         HTMLTextController.defaultLinkTarget = "habboMain";
      }
      
      public function get roomEngine() : IRoomEngine
      {
         return _roomEngine;
      }
      
      override protected function get dependencies() : Vector.<ComponentDependency>
      {
         return super.dependencies.concat(new <ComponentDependency>[new ComponentDependency(new IIDSessionDataManager(),function(param1:ISessionDataManager):void
         {
            _sessionDataManager = param1;
         },false),new ComponentDependency(new IIDHabboFreeFlowChat(),function(param1:_SafeCls_70):void
         {
            _freeFlowChat = param1;
         },false),new ComponentDependency(new IIDHabboLocalizationManager(),function(param1:_SafeCls_85):void
         {
            _localization = param1;
         }),new ComponentDependency(new IIDHabboCatalog(),function(param1:IHabboCatalog):void
         {
            _catalog = param1;
         },false),new ComponentDependency(new IIDHabboConfigurationManager(),function(param1:_SafeCls_49):void
         {
         },false,[{
            "type":"complete",
            "callback":onConfigurationComplete
         }]),new ComponentDependency(new IIDAvatarRenderManager(),function(param1:_SafeCls_581):void
         {
            _avatarRenderer = param1;
         },false),new ComponentDependency(new IIDHabboCommunicationManager(),setCommunicationManager,false),new ComponentDependency(new IIDRoomEngine(),function(param1:IRoomEngine):void
         {
            _roomEngine = param1;
         },false)]);
      }
      
      private function setCommunicationManager(param1:_SafeCls_73) : void
      {
         _communication = param1;
      }
      
      private function onConfigurationComplete(param1:Event) : void
      {
         if(_communication != null)
         {
            _bcfloorPlanEditor = new BCFloorPlanEditor(this);
            _SafeStr_7160 = new ElementPointerHandler(this);
         }
      }
      
      override protected function initComponent() : void
      {
         var _loc3_:* = 0;
         var _loc1_:int = getTimer();
         var _loc2_:_SafeCls_1742 = assets.getAssetByName("habbo_element_description_xml");
         _SafeStr_5462 = new SkinContainer();
         _SafeCls_1859.parse(_loc2_.content as XML,assets,_SafeStr_5462);
         _SafeStr_9870 = new ThemeManager(_SafeStr_5462);
         _SafeStr_6246 = new ResourceManager(this);
         _hintManager = new HintManager(this);
         _windowRenderer = new WindowRenderer(_SafeStr_5462);
         _windowContextArray = new Array(4);
         var _loc4_:Rectangle = new Rectangle(0,0,context.displayObjectContainer.stage.stageWidth,context.displayObjectContainer.stage.stageHeight);
         _loc3_ = 0;
         while(_loc3_ < 4)
         {
            _windowContextArray[_loc3_] = new WindowContext("layer_" + _loc3_,_windowRenderer,this,this,_SafeStr_6246,_localization,this,context.displayObjectContainer,_loc4_,context.linkEventTrackers);
            _loc3_++;
         }
         assets.removeAsset(_loc2_);
         _loc2_.dispose();
         _SafeStr_5852 = _windowContextArray[1];
         addMouseEventTracker(this);
         registerUpdateReceiver(this,0);
         queueInterface(new IIDProfiler(),receiveProfilerInterface);
         _loc1_ = getTimer() - _loc1_;
         _SafeCls_51.log("initializing window framework took " + _loc1_ + "ms");
         _SafeStr_4755 = true;
         _SafeStr_6365 = new HabboPagesViewer(this);
         _SafeStr_6338 = new HabbletLinkHandler(this);
         context.addLinkEventTracker(_SafeStr_6338);
         if(ExternalInterface.available)
         {
            ExternalInterface.addCallback("openlink",context.createLinkEvent);
         }
      }
      
      public function toggleFullScreen() : void
      {
         if(context.displayObjectContainer.stage.displayState == "fullScreenInteractive")
         {
            context.displayObjectContainer.stage.displayState = "normal";
         }
         else
         {
            context.displayObjectContainer.stage.displayState = "fullScreenInteractive";
         }
      }
      
      private function receiveProfilerInterface(param1:IID, param2:IUnknown) : void
      {
         var _loc3_:_SafeCls_580 = param2 as _SafeCls_580;
         if(_loc3_ != null)
         {
            if(!_SafeStr_8698)
            {
               _SafeStr_8698 = new ProfilerOutput(context,this,_windowRenderer);
            }
            _SafeStr_8698.profiler = _loc3_;
            _profilerAgentTaskUpdate = new ProfilerAgentTask("Update","Event processing");
            _loc3_.getProfilerAgentForReceiver(this).addSubTask(_profilerAgentTaskUpdate);
            _profilerAgentTaskRedraw = new ProfilerAgentTask("Redraw","Window rasterizer");
            _loc3_.getProfilerAgentForReceiver(this).addSubTask(_profilerAgentTaskRedraw);
            _SafeStr_7083 = true;
         }
      }
      
      private function receiveLoggerInterface(param1:IID, param2:IUnknown) : void
      {
      }
      
      override public function dispose() : void
      {
         if(!disposed)
         {
            if(_SafeStr_6338 != null)
            {
               context.removeLinkEventTracker(_SafeStr_6338);
               _SafeStr_6338.dispose();
               _SafeStr_6338 = null;
            }
            if(_SafeStr_7160 != null)
            {
               _SafeStr_7160.dispose();
               _SafeStr_7160 = null;
            }
            removeUpdateReceiver(this);
            if(_bcfloorPlanEditor != null)
            {
               _bcfloorPlanEditor.dispose();
               _bcfloorPlanEditor = null;
            }
            if(_SafeStr_6365)
            {
               _SafeStr_6365.dispose();
               _SafeStr_6365 = null;
            }
            if(_windowContextArray)
            {
               while(_windowContextArray.length > 0)
               {
                  _SafeCls_47(_windowContextArray.pop()).dispose();
               }
            }
            _windowContextArray = null;
            if(_windowRenderer)
            {
               _windowRenderer.dispose();
               _windowRenderer = null;
            }
            if(_SafeStr_5462)
            {
               _SafeStr_5462.dispose();
               _SafeStr_5462 = null;
            }
            if(_SafeStr_6246 != null)
            {
               _SafeStr_6246.dispose();
               _SafeStr_6246 = null;
            }
            if(_hintManager != null)
            {
               _hintManager.dispose();
               _hintManager = null;
            }
            super.dispose();
         }
      }
      
      public function create(param1:String, param2:uint, param3:uint, param4:uint, param5:Rectangle, param6:Function = null, param7:String = "", param8:uint = 0, param9:Array = null, param10:_SafeCls_1728 = null, param11:Array = null, param12:String = "") : _SafeCls_1728
      {
         return _SafeStr_5852.create(param1,param7,param2,param3,param4,param5,param6,param10,param8,param11,param12,param9);
      }
      
      public function destroy(param1:_SafeCls_1728) : void
      {
         param1.destroy();
      }
      
      public function buildFromXML(param1:XML, param2:uint = 1, param3:_SafeCls_481 = null) : _SafeCls_1728
      {
         var _loc4_:_SafeCls_1728 = getWindowContext(param2).getWindowParser().parseAndConstruct(param1,null,param3);
         if(_loc4_ is _SafeCls_2110)
         {
            _SafeCls_2110(_loc4_).helpButtonAction = openHelpPage;
         }
         return _loc4_;
      }
      
      public function windowToXMLString(param1:_SafeCls_1728) : String
      {
         return _SafeStr_5852.getWindowParser().windowToXMLString(param1);
      }
      
      public function getLayoutByTypeAndStyle(param1:uint, param2:uint) : XML
      {
         return _SafeStr_5462.getWindowLayoutByTypeAndStyle(param1,param2);
      }
      
      public function getDefaultsByTypeAndStyle(param1:uint, param2:uint) : DefaultAttStruct
      {
         return _SafeStr_5462.getDefaultAttributesByTypeAndStyle(param1,param2);
      }
      
      public function getRendererByTypeAndStyle(param1:uint, param2:uint) : ISkinRenderer
      {
         return _SafeStr_5462.getSkinRendererByTypeAndStyle(param1,param2);
      }
      
      public function createWindow(param1:String, param2:String = "", param3:uint = 0, param4:uint = 0, param5:uint = 0, param6:Rectangle = null, param7:Function = null, param8:uint = 0, param9:uint = 1, param10:String = "") : _SafeCls_1728
      {
         return _windowContextArray[param9].create(param1,param2,param3,param4,param5,param6,param7,null,param8,null,null,null);
      }
      
      public function removeWindow(param1:String, param2:uint = 1) : void
      {
         var _loc3_:_SafeCls_1829 = null;
         _loc3_ = _windowContextArray[param2].getDesktopWindow();
         var _loc4_:_SafeCls_1728 = _loc3_.getChildByName(param1);
         if(_loc4_ != null)
         {
            _loc4_.destroy();
         }
      }
      
      public function getWindowByName(param1:String, param2:uint = 1) : _SafeCls_1728
      {
         return _windowContextArray[param2].getDesktopWindow().getChildByName(param1);
      }
      
      public function getActiveWindow(param1:uint = 1) : _SafeCls_1728
      {
         return _windowContextArray[param1].getDesktopWindow().getChildAt(_SafeStr_5852.getDesktopWindow().numChildren - 1);
      }
      
      public function getWindowContext(param1:uint) : _SafeCls_1954
      {
         return _windowContextArray[param1];
      }
      
      public function getDesktop(param1:uint) : _SafeCls_1829
      {
         var _loc2_:_SafeCls_1954 = _windowContextArray[param1];
         return _loc2_ ? _loc2_.getDesktopWindow() : null;
      }
      
      public function notify(param1:String, param2:String, param3:Function, param4:uint = 0) : INotify
      {
         var _loc6_:_SafeCls_1742 = assets.getAssetByName("habbo_window_alert_xml");
         if(!_loc6_)
         {
            throw new Error("Failed to initialize alert dialog; missing asset!");
         }
         var _loc5_:XML = _loc6_.content as XML;
         return new AlertDialog(this,_loc5_,param1,param2,param4,param3,false);
      }
      
      public function alert(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_1785
      {
         var _loc6_:_SafeCls_1742 = assets.getAssetByName("habbo_window_alert_xml");
         if(!_loc6_)
         {
            throw new Error("Failed to initialize alert dialog; missing asset!");
         }
         var _loc5_:XML = _loc6_.content as XML;
         return new AlertDialog(this,_loc5_,param1,param2,param3,param4,false);
      }
      
      public function alertWithModal(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_1785
      {
         var _loc6_:_SafeCls_1742 = assets.getAssetByName("habbo_window_alert_xml");
         if(!_loc6_)
         {
            throw new Error("Failed to initialize alert dialog; missing asset!");
         }
         var _loc5_:XML = _loc6_.content as XML;
         return new AlertDialog(this,_loc5_,param1,param2,param3,param4,true);
      }
      
      public function alertWithLink(param1:String, param2:String, param3:String, param4:String, param5:uint, param6:Function) : _SafeCls_2125
      {
         var _loc8_:_SafeCls_1742 = assets.getAssetByName("habbo_window_alert_link_xml");
         if(!_loc8_)
         {
            throw new Error("Failed to initialize alert dialog; missing asset!");
         }
         var _loc7_:XML = _loc8_.content as XML;
         return new AlertDialogWithLink(this,_loc7_,param1,param2,param3,param4,param5,param6);
      }
      
      public function confirm(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_1786
      {
         var _loc6_:_SafeCls_1742 = assets.getAssetByName("habbo_window_confirm_xml");
         if(!_loc6_)
         {
            throw new Error("Failed to initialize aleret dialog; missing asset!");
         }
         var _loc5_:XML = _loc6_.content as XML;
         return new ConfirmDialog(this,_loc5_,param1,param2,param3,param4,false);
      }
      
      public function confirmWithModal(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_1786
      {
         var _loc6_:_SafeCls_1742 = assets.getAssetByName("habbo_window_confirm_xml");
         if(!_loc6_)
         {
            throw new Error("Failed to initialize alert dialog; missing asset!");
         }
         var _loc5_:XML = _loc6_.content as XML;
         return new ConfirmDialog(this,_loc5_,param1,param2,param3,param4,true);
      }
      
      public function registerLocalizationParameter(param1:String, param2:String, param3:String, param4:String = "%") : void
      {
         _localization.registerParameter(param1,param2,param3,param4);
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:int = 0;
         if(_SafeStr_7083)
         {
            _profilerAgentTaskUpdate.start();
         }
         if(WindowContext.inputEventQueue.length > 0)
         {
            events.dispatchEvent(TRACKING_EVENT_INPUT);
            _loc2_ = 4 - 1;
            while(_loc2_ >= 0)
            {
               _windowContextArray[_loc2_].update(param1);
               _loc2_--;
            }
         }
         if(_SafeStr_7083)
         {
            _profilerAgentTaskUpdate.stop();
         }
         if(_SafeStr_7083)
         {
            _profilerAgentTaskRedraw.start();
         }
         events.dispatchEvent(TRACKING_EVENT_RENDER);
         _loc2_ = 0;
         while(_loc2_ < 4)
         {
            _windowContextArray[_loc2_].render(param1);
            _loc2_++;
         }
         if(_SafeStr_7083)
         {
            _profilerAgentTaskRedraw.stop();
         }
         if(WindowContext.inputEventQueue.length > 0)
         {
            WindowContext.inputEventQueue.flush();
         }
         MouseCursorControl.change();
         events.dispatchEvent(TRACKING_EVENT_SLEEP);
      }
      
      override public function purge() : void
      {
         super.purge();
         if(_windowRenderer)
         {
            _windowRenderer.purge();
         }
      }
      
      public function addMouseEventTracker(param1:IInputEventTracker) : void
      {
         for each(var _loc2_ in _windowContextArray)
         {
            _loc2_.addMouseEventTracker(param1);
         }
      }
      
      public function removeMouseEventTracker(param1:IInputEventTracker) : void
      {
         for each(var _loc2_ in _windowContextArray)
         {
            _loc2_.removeMouseEventTracker(param1);
         }
      }
      
      public function eventReceived(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param2 != null)
         {
            if(param1.type == "WME_CLICK")
            {
               ErrorReportStorage.setParameter("click_time",new Date().getTime().toString());
               ErrorReportStorage.setParameter("click_target",param2.name + ": " + param2.toString());
            }
            else if(param1.type == "WME_UP")
            {
               ErrorReportStorage.setParameter("mouse_up_time",new Date().getTime().toString());
               ErrorReportStorage.setParameter("mouse_up_target",param2.name + ": " + param2.toString());
            }
         }
      }
      
      private function performTestCases() : void
      {
         _SafeCls_51.log("type: " + Capabilities.playerType + " debugger: " + Capabilities.isDebugger + " version: " + Capabilities.version);
      }
      
      public function findWindowByName(param1:String) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1728 = null;
         for each(var _loc3_ in _windowContextArray)
         {
            _loc2_ = _loc3_.findWindowByName(param1);
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function findWindowByTag(param1:String) : _SafeCls_1728
      {
         var _loc2_:_SafeCls_1728 = null;
         for each(var _loc3_ in _windowContextArray)
         {
            _loc2_ = _loc3_.findWindowByTag(param1);
            if(_loc2_)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function groupWindowsWithTag(param1:String, param2:Array, param3:int = 0) : uint
      {
         var _loc4_:uint = 0;
         for each(var _loc5_ in _windowContextArray)
         {
            _loc4_ += _loc5_.groupChildrenWithTag(param1,param2,param3);
         }
         return _loc4_;
      }
      
      public function getThemeManager() : IThemeManager
      {
         return _SafeStr_9870;
      }
      
      public function createUnseenItemCounter() : _SafeCls_1828
      {
         var _loc1_:_SafeCls_1742 = assets.getAssetByName("unseen_item_counter_xml") as _SafeCls_1742;
         var _loc2_:XML = _loc1_.content as XML;
         return buildFromXML(_loc2_) as _SafeCls_1828;
      }
      
      public function createWidget(param1:String, param2:_SafeCls_2270) : _SafeCls_2028
      {
         var _loc3_:Class = WidgetClasses._SafeStr_4661[param1];
         if(_loc3_ != null)
         {
            return new _loc3_(param2,this);
         }
         throw new Error("Unknown widget type " + param1 + "! You might need to update Glaze to be able to work on this layout.");
      }
      
      public function get avatarRenderer() : _SafeCls_581
      {
         return _avatarRenderer;
      }
      
      public function get resourceManager() : IResourceManager
      {
         return _SafeStr_6246;
      }
      
      public function get localization() : _SafeCls_85
      {
         return _localization;
      }
      
      public function buildModalDialogFromXML(param1:XML) : IModalDialog
      {
         return new ModalDialog(this,param1);
      }
      
      public function get communication() : _SafeCls_73
      {
         return _communication;
      }
      
      public function get sessionDataManager() : ISessionDataManager
      {
         return _sessionDataManager;
      }
      
      public function simpleAlert(param1:String, param2:String, param3:String, param4:String = null, param5:String = null, param6:_SafeCls_481 = null, param7:String = null, param8:Function = null, param9:Function = null) : void
      {
         new SimpleAlertDialog(this,param1,param2,param3,param4,param5,param6,param7,param8,param9);
      }
      
      public function registerHintWindow(param1:String, param2:_SafeCls_1728, param3:int = 1) : void
      {
         _hintManager.registerWindow(param1,param2,param3);
      }
      
      public function unregisterHintWindow(param1:String) : void
      {
         _hintManager.unregisterWindow(param1);
      }
      
      public function showHint(param1:String, param2:Rectangle = null) : void
      {
         _hintManager.showHint(param1,param2);
      }
      
      public function hideHint() : void
      {
         _hintManager.hideHint();
      }
      
      public function hideMatchingHint(param1:String) : void
      {
         _hintManager.hideMatchingHint(param1);
      }
      
      public function displayFloorPlanEditor() : void
      {
         if(_bcfloorPlanEditor == null)
         {
            _bcfloorPlanEditor = new BCFloorPlanEditor(this);
         }
         if(_bcfloorPlanEditor != null)
         {
            _bcfloorPlanEditor.visible = true;
         }
      }
      
      public function openHelpPage(param1:String) : void
      {
         if(_SafeStr_6365 != null)
         {
            _SafeStr_6365.openPage(param1);
         }
      }
      
      public function get habboPagesStyleSheet() : StyleSheet
      {
         return HabboPagesViewer.styleSheet;
      }
      
      public function get freeFlowChat() : _SafeCls_70
      {
         return _freeFlowChat;
      }
      
      public function get catalog() : IHabboCatalog
      {
         return _catalog;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_50 = "_-d1G"
 * @identifier _SafeCls_51 = "_-Y1e"
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_61 = "_-q1Z"
 * @identifier _SafeCls_62 = "_-nD"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_65 = "_-C5"
 * @identifier _SafeCls_70 = "_-Z2n"
 * @identifier _SafeCls_73 = "_-Cr"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_85 = "_-L2q"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_580 = "_-K28"
 * @identifier _SafeCls_581 = "_-i1y"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1806 = "_-8"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1859 = "_-w9"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeCls_2028 = "_-72m"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2125 = "_-zc"
 * @identifier _SafeCls_2170 = "_-B2p"
 * @identifier _SafeCls_2270 = "_-E1X"
 * @identifier _SafeStr_4661 = "_-F2J"
 * @identifier _SafeStr_4755 = "_-827"
 * @identifier _SafeStr_5462 = "_-Q2S"
 * @identifier _SafeStr_5852 = "_-52O"
 * @identifier _SafeStr_6246 = "_-Re"
 * @identifier _SafeStr_6338 = "_-31F"
 * @identifier _SafeStr_6365 = "_-b1K"
 * @identifier _SafeStr_7083 = "_-21F"
 * @identifier _SafeStr_7160 = "_-81V"
 * @identifier _SafeStr_8698 = "_-J1l"
 * @identifier _SafeStr_9870 = "_-J1z"
 * @identifier _SafeStr_11070 = "_-KG"
 */
