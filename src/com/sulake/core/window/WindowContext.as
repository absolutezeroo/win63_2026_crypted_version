package com.sulake.core.window
{
   import com.sulake.core.assets.IResourceManager;
   import com.sulake.core.localization.ILocalizable;
   import com.sulake.core.localization._SafeCls_84;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.runtime._SafeCls_49;
   import com.sulake.core.runtime._SafeCls_64;
   import com.sulake.core.runtime.events.ILinkEventTracker;
   import com.sulake.core.window.components.DesktopController;
   import com.sulake.core.window.components.SubstituteParentController;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.graphics.IGraphicContextHost;
   import com.sulake.core.window.graphics._SafeCls_2170;
   import com.sulake.core.window.services.IInternalWindowServices;
   import com.sulake.core.window.services.ServiceManager;
   import com.sulake.core.window.utils.EventProcessorState;
   import com.sulake.core.window.utils.IEventProcessor;
   import com.sulake.core.window.utils.IEventQueue;
   import com.sulake.core.window.utils.MouseEventProcessor;
   import com.sulake.core.window.utils.MouseEventQueue;
   import com.sulake.core.window.utils.WindowParser;
   import com.sulake.core.window.utils._SafeCls_3531;
   import com.sulake.core.window.utils.tablet.TabletEventProcessor;
   import com.sulake.core.window.utils.tablet.TabletEventQueue;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Stage;
   import flash.events.Event;
   import flash.geom.Rectangle;
   
   public class WindowContext implements _SafeCls_1954, _SafeCls_47, _SafeCls_64
   {
      
      public static const INPUT_MODE_MOUSE:uint = 0;
      
      public static const INPUT_MODE_TOUCH:uint = 1;
      
      public static const ERROR_UNKNOWN:int = 0;
      
      public static const ERROR_INVALID_WINDOW:int = 1;
      
      public static const ERROR_WINDOW_NOT_FOUND:int = 2;
      
      public static const ERROR_WINDOW_ALREADY_EXISTS:int = 3;
      
      public static const ERROR_UNKNOWN_WINDOW_TYPE:int = 4;
      
      public static const ERROR_DURING_EVENT_HANDLING:int = 5;
      
      public static var inputEventQueue:IEventQueue;
      
      private static var inputEventProcessor:IEventProcessor;
      
      private static var inputModeFlag:uint = 0;
      
      private static var _SafeStr_4881:_SafeCls_2170;
      
      private static var stage:Stage;
      
      public var inputEventTrackers:Vector.<IInputEventTracker>;
      
      private var _linkEventTrackers:Vector.<ILinkEventTracker>;
      
      private var _SafeStr_9206:EventProcessorState;
      
      protected var _localization:_SafeCls_84;
      
      protected var _rootDisplayObject:DisplayObjectContainer;
      
      protected var _throwErrors:Boolean = true;
      
      protected var _lastError:Error;
      
      protected var _lastErrorCode:int = -1;
      
      protected var _windowServices:IInternalWindowServices;
      
      protected var _SafeStr_7365:_SafeCls_3531;
      
      protected var _SafeStr_7677:_SafeCls_61;
      
      protected var _SafeStr_7541:_SafeCls_65;
      
      protected var _SafeStr_6246:IResourceManager;
      
      protected var _SafeStr_4704:_SafeCls_1829;
      
      protected var _SafeStr_7146:SubstituteParentController;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_4964:Boolean = false;
      
      private var _rendering:Boolean = false;
      
      private var _name:String;
      
      private var _SafeStr_5128:_SafeCls_49;
      
      public function WindowContext(param1:String, param2:_SafeCls_2170, param3:_SafeCls_61, param4:_SafeCls_65, param5:IResourceManager, param6:_SafeCls_84, param7:_SafeCls_49, param8:DisplayObjectContainer, param9:Rectangle, param10:Vector.<ILinkEventTracker>)
      {
         super();
         _name = param1;
         _SafeStr_4881 = param2;
         _localization = param6;
         _SafeStr_5128 = param7;
         _rootDisplayObject = param8;
         _windowServices = new ServiceManager(this,param8);
         _SafeStr_7677 = param3;
         _SafeStr_7541 = param4;
         _SafeStr_6246 = param5;
         _SafeStr_7365 = new WindowParser(this);
         inputEventTrackers = new Vector.<IInputEventTracker>(0);
         _linkEventTrackers = param10;
         if(!stage)
         {
            if(_rootDisplayObject is Stage)
            {
               stage = _rootDisplayObject as Stage;
            }
            else if(_rootDisplayObject.stage)
            {
               stage = _rootDisplayObject.stage;
            }
         }
         Classes.init();
         if(param9 == null)
         {
            param9 = new Rectangle(0,0,800,600);
         }
         _SafeStr_4704 = new DesktopController("_CONTEXT_DESKTOP_" + _name,this,param9);
         _SafeStr_4704.limits.maxWidth = param9.width;
         _SafeStr_4704.limits.maxHeight = param9.height;
         _rootDisplayObject.addChild(_SafeStr_4704.getDisplayObject());
         _rootDisplayObject.doubleClickEnabled = true;
         _rootDisplayObject.addEventListener("resize",stageResizedHandler);
         _SafeStr_9206 = new EventProcessorState(_SafeStr_4881,_SafeStr_4704,_SafeStr_4704,null,null,null,inputEventTrackers);
         inputMode = 0;
         _SafeStr_7146 = new SubstituteParentController(this);
      }
      
      public static function get inputMode() : uint
      {
         return inputModeFlag;
      }
      
      public static function set inputMode(param1:uint) : void
      {
         if(inputEventQueue)
         {
            if(inputEventQueue is _SafeCls_47)
            {
               _SafeCls_47(inputEventQueue).dispose();
            }
         }
         if(inputEventProcessor)
         {
            if(inputEventProcessor is _SafeCls_47)
            {
               _SafeCls_47(inputEventProcessor).dispose();
            }
         }
         switch(param1)
         {
            case INPUT_MODE_MOUSE:
               inputEventQueue = new MouseEventQueue(stage);
               inputEventProcessor = new MouseEventProcessor();
               try
               {
                  break;
               }
               catch(e:Error)
               {
                  break;
               }
               break;
            case 1:
               inputEventQueue = new TabletEventQueue(stage);
               inputEventProcessor = new TabletEventProcessor();
               try
               {
                  break;
               }
               catch(e:Error)
               {
                  break;
               }
               break;
            default:
               inputMode = INPUT_MODE_MOUSE;
               throw new Error("Unknown input mode " + param1);
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            _disposed = true;
            _rootDisplayObject.removeEventListener("resize",stageResizedHandler);
            _rootDisplayObject.removeChild(IGraphicContextHost(_SafeStr_4704).getGraphicContext(true) as DisplayObject);
            _SafeStr_4704.destroy();
            _SafeStr_4704 = null;
            _SafeStr_7146.destroy();
            _SafeStr_7146 = null;
            if(_windowServices is _SafeCls_47)
            {
               _SafeCls_47(_windowServices).dispose();
            }
            _windowServices = null;
            _SafeStr_7365.dispose();
            _SafeStr_7365 = null;
            _SafeStr_4881 = null;
            _localization = null;
            _rootDisplayObject = null;
            _SafeStr_7677 = null;
            _SafeStr_7541 = null;
            _SafeStr_6246 = null;
         }
      }
      
      public function getLastError() : Error
      {
         return _lastError;
      }
      
      public function getLastErrorCode() : int
      {
         return _lastErrorCode;
      }
      
      public function handleError(param1:int, param2:Error) : void
      {
         _lastError = param2;
         _lastErrorCode = param1;
         if(_throwErrors)
         {
            throw param2;
         }
      }
      
      public function flushError() : void
      {
         _lastError = null;
         _lastErrorCode = -1;
      }
      
      public function getWindowServices() : IInternalWindowServices
      {
         return _windowServices;
      }
      
      public function getWindowParser() : _SafeCls_3531
      {
         return _SafeStr_7365;
      }
      
      public function getWindowFactory() : _SafeCls_61
      {
         return _SafeStr_7677;
      }
      
      public function getDesktopWindow() : _SafeCls_1829
      {
         return _SafeStr_4704;
      }
      
      public function findWindowByName(param1:String) : _SafeCls_1728
      {
         return _SafeStr_4704.findChildByName(param1);
      }
      
      public function findWindowByTag(param1:String) : _SafeCls_1728
      {
         return _SafeStr_4704.findChildByTag(param1);
      }
      
      public function groupChildrenWithTag(param1:String, param2:Array, param3:int = 0) : uint
      {
         return _SafeStr_4704.groupChildrenWithTag(param1,param2,param3);
      }
      
      public function registerLocalizationListener(param1:String, param2:_SafeCls_1728) : void
      {
         _localization.registerListener(param1,param2 as ILocalizable);
      }
      
      public function removeLocalizationListener(param1:String, param2:_SafeCls_1728) : void
      {
         _localization.removeListener(param1,param2 as ILocalizable);
      }
      
      public function create(param1:String, param2:String, param3:uint, param4:uint, param5:uint, param6:Rectangle, param7:Function, param8:_SafeCls_1728, param9:uint, param10:Array = null, param11:String = "", param12:Array = null) : _SafeCls_1728
      {
         var _loc14_:_SafeCls_1728 = null;
         var _loc13_:Class = Classes.getWindowClassByType(param3);
         if(_loc13_ == null)
         {
            handleError(4,new Error("Failed to solve implementation for window \"" + param1 + "\"!"));
            return null;
         }
         if(param8 == null)
         {
            if(param5 & 0x10)
            {
               param8 = _SafeStr_7146;
            }
         }
         _loc14_ = new _loc13_(param1,param3,param4,param5,this,param6,param8 ?? _SafeStr_4704,param7,param10,param12,param9);
         _loc14_.dynamicStyle = param11;
         if(param2 && param2.length)
         {
            _loc14_.caption = param2;
         }
         return _loc14_;
      }
      
      public function destroy(param1:_SafeCls_1728) : Boolean
      {
         if(param1 == _SafeStr_4704)
         {
            _SafeStr_4704 = null;
         }
         if(param1.state != 1073741824)
         {
            param1.destroy();
         }
         return true;
      }
      
      public function invalidate(param1:_SafeCls_1728, param2:Rectangle, param3:uint) : void
      {
         if(!disposed)
         {
            _SafeStr_4881.addToRenderQueue(param1,param2,param3);
         }
      }
      
      public function update(param1:uint) : void
      {
         var _loc2_:Error = null;
         _SafeStr_4964 = true;
         if(_lastError)
         {
            _loc2_ = _lastError;
            _lastError = null;
            throw _loc2_;
         }
         inputEventProcessor.process(_SafeStr_9206,inputEventQueue);
         _SafeStr_4964 = false;
      }
      
      public function render(param1:uint) : void
      {
         _rendering = true;
         _SafeStr_4881.render();
         _rendering = false;
      }
      
      private function stageResizedHandler(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(_SafeStr_4704 != null && !_SafeStr_4704.disposed)
         {
            if(_rootDisplayObject is Stage)
            {
               _loc2_ = int(Stage(_rootDisplayObject).stageWidth);
               _loc3_ = int(Stage(_rootDisplayObject).stageHeight);
            }
            else
            {
               _loc2_ = _rootDisplayObject.width;
               _loc3_ = _rootDisplayObject.height;
            }
            if(_loc2_ >= 10 && _loc3_ >= 10)
            {
               _SafeStr_4704.limits.maxWidth = _loc2_;
               _SafeStr_4704.limits.maxHeight = _loc3_;
               _SafeStr_4704.width = _loc2_;
               _SafeStr_4704.height = _loc3_;
            }
         }
      }
      
      public function addMouseEventTracker(param1:IInputEventTracker) : void
      {
         if(inputEventTrackers.indexOf(param1) < 0)
         {
            inputEventTrackers.push(param1);
         }
      }
      
      public function removeMouseEventTracker(param1:IInputEventTracker) : void
      {
         var _loc2_:int = inputEventTrackers.indexOf(param1);
         if(_loc2_ > -1)
         {
            inputEventTrackers.splice(_loc2_,1);
         }
      }
      
      public function getResourceManager() : IResourceManager
      {
         return _SafeStr_6246;
      }
      
      public function getWidgetFactory() : _SafeCls_65
      {
         return _SafeStr_7541;
      }
      
      public function get linkEventTrackers() : Vector.<ILinkEventTracker>
      {
         return _linkEventTrackers;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_49 = "_-F2W"
 * @identifier _SafeCls_61 = "_-q1Z"
 * @identifier _SafeCls_64 = "_-n1m"
 * @identifier _SafeCls_65 = "_-C5"
 * @identifier _SafeCls_84 = "_-F0"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeCls_2170 = "_-B2p"
 * @identifier _SafeCls_3531 = "_-V2r"
 * @identifier _SafeStr_4704 = "_-Z1j"
 * @identifier _SafeStr_4881 = "_-C1K"
 * @identifier _SafeStr_4964 = "_-M2u"
 * @identifier _SafeStr_5128 = "_-f1i"
 * @identifier _SafeStr_6246 = "_-Re"
 * @identifier _SafeStr_7146 = "_-NR"
 * @identifier _SafeStr_7365 = "_-4G"
 * @identifier _SafeStr_7541 = "_-f1m"
 * @identifier _SafeStr_7677 = "_-91"
 * @identifier _SafeStr_9206 = "_-O2i"
 */
