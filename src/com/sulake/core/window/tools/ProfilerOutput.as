package com.sulake.core.window.tools
{
   import com.sulake.core.runtime.IID;
   import com.sulake.core.runtime.IIDProfiler;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.runtime._SafeCls_57;
   import com.sulake.core.runtime._SafeCls_54;
   import com.sulake.core.runtime._SafeCls_580;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.utils.profiler.ProfilerAgentTask;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window._SafeCls_62;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ILabelWindow;
   import com.sulake.core.window.components._SafeCls_2110;
   import com.sulake.core.window.components._SafeCls_2133;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.graphics._SafeCls_2170;
   import flash.display.BitmapData;
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import flash.utils.ByteArray;
   
   public class ProfilerOutput implements _SafeCls_2044
   {
      
      private static const ZERO_POINT:Point = new Point();
      
      private static var profiler_dialog_xml:Class = profiler_dialog_xml$364531ad0e867ab7d08751f8e3afe8b81781517876;
      
      private static var profiler_task_xml:Class = _SafeCls_4007;
      
      private var _disposed:Boolean = false;
      
      private var _profilerComponent:_SafeCls_580;
      
      private var _core:_SafeCls_57;
      
      private var _window:_SafeCls_2110;
      
      private var _windowItemArray:Array;
      
      private var _windowManager:_SafeCls_62;
      
      private var _windowRenderer:_SafeCls_2170;
      
      private var _memoryTracking:Boolean = false;
      
      private var _windowToTaskMap:_SafeCls_481;
      
      public function ProfilerOutput(param1:_SafeCls_54, param2:_SafeCls_62, param3:_SafeCls_2170)
      {
         super();
         _core = param1 as _SafeCls_57;
         _windowItemArray = [];
         _profilerComponent = profiler;
         _windowManager = param2;
         _windowRenderer = param3;
         _windowToTaskMap = new _SafeCls_481();
      }
      
      private static function padAlign(param1:String, param2:int, param3:String = " ", param4:Boolean = false) : String
      {
         var _loc6_:int = 0;
         var _loc5_:int = param2 - param1.length;
         if(_loc5_ <= 0)
         {
            return param1.substring(0,param2);
         }
         var _loc7_:String = "";
         _loc6_ = 0;
         while(_loc6_ < _loc5_)
         {
            _loc7_ += param3;
            _loc6_++;
         }
         return param4 ? _loc7_ + param1 : param1 + _loc7_;
      }
      
      public function get caption() : String
      {
         return "Component Profiler";
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      public function get visible() : Boolean
      {
         return _window && _window.visible;
      }
      
      public function set visible(param1:Boolean) : void
      {
         var bytes:ByteArray;
         var xml:XML;
         var value:Boolean = param1;
         if(!_window && value)
         {
            bytes = new profiler_dialog_xml() as ByteArray;
            xml = new XML(bytes.readUTFBytes(bytes.length));
            _window = _windowManager.buildFromXML(xml,2) as _SafeCls_2110;
            _window.procedure = profilerWindowEventProc;
            _window.findChildByName("header").caption = padAlign("task",28) + "|" + padAlign("#rounds",8) + "|" + padAlign("latest ms",8) + "|" + padAlign("total ms",8) + "|";
            _window.findChildByName("footer").caption = "<- Click to enable bitmap memory tracking";
            ILabelWindow(_window.findChildByName("footer")).textColor = 4284900966;
         }
         if(_window)
         {
            if(value)
            {
               _window.activate();
               _core.setProfilerMode(true);
               _core.queueInterface(new IIDProfiler(),function(param1:IID, param2:IUnknown):void
               {
                  profiler = param2 as _SafeCls_580;
               });
            }
            else
            {
               _core.setProfilerMode(false);
               _window.dispose();
               _window = null;
            }
         }
      }
      
      public function set profiler(param1:_SafeCls_580) : void
      {
         if(_profilerComponent)
         {
            _profilerComponent.removeStopEventListener(refresh);
            _profilerComponent = null;
         }
         if(!_profilerComponent && param1)
         {
            _profilerComponent = param1;
            _profilerComponent.addStopEventListener(refresh);
         }
      }
      
      public function get profiler() : _SafeCls_580
      {
         return _profilerComponent;
      }
      
      public function dispose() : void
      {
         if(!_disposed)
         {
            if(_window)
            {
               _window.dispose();
               _window = null;
            }
            _profilerComponent.removeStopEventListener(refresh);
            _profilerComponent = null;
            _windowManager = null;
            _windowRenderer = null;
            _windowToTaskMap.dispose();
            _windowToTaskMap = null;
            _disposed = true;
         }
      }
      
      private function profilerWindowEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         if(param1.type == "WME_CLICK")
         {
            if(param2.tags.indexOf("close") > -1)
            {
               visible = false;
            }
            else if(param2.name == "button_gc")
            {
               _profilerComponent.gc();
            }
         }
         if(param2.name == "footer_enable_toggle")
         {
            if(param1.type == "WE_SELECTED")
            {
               _memoryTracking = true;
               ILabelWindow(_window.findChildByName("footer")).textColor = 4278190080;
            }
            else if(param1.type == "WE_UNSELECTED")
            {
               _memoryTracking = false;
               ILabelWindow(_window.findChildByName("footer")).textColor = 4284900966;
            }
         }
      }
      
      public function refresh(param1:Event) : void
      {
         if(!_window)
         {
            return;
         }
         _windowToTaskMap.reset();
         var _loc4_:Array = _profilerComponent.getProfilerAgentsInArray();
         var _loc3_:IItemListWindow = _window.findChildByName("list") as IItemListWindow;
         var _loc2_:uint = 0;
         while(_loc4_.length > 0)
         {
            _loc2_ = recursiveRedraw(_loc4_.pop(),_loc3_,_loc2_,0);
         }
         if(_memoryTracking)
         {
            _window.findChildByName("footer").caption = "Assets - Libraries: " + _profilerComponent.numAssetLibraryInstances + " " + "Bitmaps: " + _profilerComponent.numBitmapAssetInstances + " / " + _profilerComponent.numAllocatedBitmapDataBytes + " bytes \n" + "Tracked bitmap data: " + _profilerComponent.numTrackedBitmapDataInstances + " / " + _profilerComponent.numTrackedBitmapDataBytes + " bytes";
         }
      }
      
      private function recursiveRedraw(param1:ProfilerAgentTask, param2:IItemListWindow, param3:uint, param4:uint) : uint
      {
         var _loc5_:_SafeCls_1828 = null;
         var _loc6_:_SafeCls_2133 = null;
         var _loc8_:* = 0;
         if(param3 >= param2.numListItems)
         {
            _loc5_ = createListItem(param2);
         }
         else
         {
            _loc5_ = param2.getListItemAt(param3) as _SafeCls_1828;
         }
         var _loc7_:String = param1.name;
         if(param4 > 0)
         {
            _loc7_ = padAlign(_loc7_,param4 + _loc7_.length,"-",true);
         }
         var _loc9_:_SafeCls_1728 = _loc5_.findChildByName("text") as _SafeCls_1728;
         _loc9_.caption = padAlign(_loc7_,28," ",false) + "|" + padAlign(String(param1.rounds),8," ",true) + "|" + padAlign(String(param1.latest),8," ",true) + "|" + padAlign(String(param1.total),8," ",true) + "|\r";
         _loc5_.findChildByName("caption").caption = param1.caption;
         _loc5_.findChildByName("check").setStateFlag(8,!param1.paused);
         _windowToTaskMap.add(_loc5_,param1);
         if(!param1.paused)
         {
            _loc6_ = _loc5_.findChildByName("canvas") as _SafeCls_2133;
            refreshBitmapImage(_loc6_,param1);
         }
         param3++;
         _loc8_ = 0;
         while(_loc8_ < param1.numSubTasks)
         {
            param3 = recursiveRedraw(param1.getSubTaskAt(_loc8_),param2,param3,param4 + 1);
            _loc8_++;
         }
         return param3;
      }
      
      private function refreshBitmapImage(param1:_SafeCls_2133, param2:ProfilerAgentTask) : void
      {
         var _loc4_:BitmapData = param1.bitmap;
         if(_loc4_ == null)
         {
            _loc4_ = new BitmapData(param1.width,param1.height,false,4294967295);
            param1.bitmap = _loc4_;
         }
         var _loc3_:Rectangle = _loc4_.rect;
         var _loc6_:int = param2.latest;
         var _loc5_:int = _loc6_ > _loc4_.height ? _loc4_.height : _loc6_;
         _loc3_.x += 1;
         _loc3_.width -= 1;
         _loc4_.copyPixels(_loc4_,_loc3_,ZERO_POINT);
         _loc3_.x += _loc3_.width - 2;
         _loc3_.y += _loc3_.height - _loc5_;
         _loc3_.width = 1;
         _loc3_.height = _loc5_;
         _loc4_.fillRect(_loc3_,_loc6_ > _loc4_.height ? 4294901760 : 4278190335);
         param1.invalidate();
      }
      
      private function createListItem(param1:IItemListWindow) : _SafeCls_1828
      {
         var _loc3_:ByteArray = null;
         _loc3_ = new profiler_task_xml() as ByteArray;
         var _loc4_:XML = new XML(_loc3_.readUTFBytes(_loc3_.length));
         var _loc2_:_SafeCls_1828 = _windowManager.buildFromXML(_loc4_,2) as _SafeCls_1828;
         param1.addListItem(_loc2_);
         var _loc5_:_SafeCls_1728 = _loc2_.findChildByName("check");
         _loc5_.addEventListener("WME_CLICK",onCheckMouseClick);
         return _loc2_;
      }
      
      private function onCheckMouseClick(param1:_SafeCls_1884) : void
      {
         var _loc3_:_SafeCls_1728 = param1.window;
         var _loc2_:ProfilerAgentTask = _windowToTaskMap.getValue(_loc3_.parent);
         if(_loc2_)
         {
            _loc2_.paused = !_loc3_.getStateFlag(8);
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_54 = "_-J1S"
 * @identifier _SafeCls_57 = "_-41t"
 * @identifier _SafeCls_62 = "_-nD"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_580 = "_-K28"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2044 = "_-M2y"
 * @identifier _SafeCls_2110 = "_-B25"
 * @identifier _SafeCls_2133 = "_-S2x"
 * @identifier _SafeCls_2170 = "_-B2p"
 * @identifier _SafeCls_4007 = "profiler_task_xml$cce9758e10ec0d421fe8f5ef74981586-1439646857"
 */
