package com.sulake.habbo.window
{
   import com.sulake.core.assets.IResourceManager;
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.runtime.IUnknown;
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.IInputEventTracker;
   import com.sulake.core.window._SafeCls_1954;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window._SafeCls_62;
   import com.sulake.core.window.utils._SafeCls_1785;
   import com.sulake.core.window.utils._SafeCls_2125;
   import com.sulake.habbo.window.utils.IModalDialog;
   import flash.geom.Rectangle;
   import flash.text.StyleSheet;
   
   public interface _SafeCls_63 extends IUnknown, _SafeCls_62
   {
      
      function createWindow(param1:String, param2:String = "", param3:uint = 0, param4:uint = 0, param5:uint = 0, param6:Rectangle = null, param7:Function = null, param8:uint = 0, param9:uint = 1, param10:String = "") : _SafeCls_1728;
      
      function removeWindow(param1:String, param2:uint = 1) : void;
      
      function getWindowByName(param1:String, param2:uint = 1) : _SafeCls_1728;
      
      function getActiveWindow(param1:uint = 1) : _SafeCls_1728;
      
      function toggleFullScreen() : void;
      
      function getWindowContext(param1:uint) : _SafeCls_1954;
      
      function alert(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_1785;
      
      function alertWithModal(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_1785;
      
      function alertWithLink(param1:String, param2:String, param3:String, param4:String, param5:uint, param6:Function) : _SafeCls_2125;
      
      function registerLocalizationParameter(param1:String, param2:String, param3:String, param4:String = "%") : void;
      
      function addMouseEventTracker(param1:IInputEventTracker) : void;
      
      function removeMouseEventTracker(param1:IInputEventTracker) : void;
      
      function createUnseenItemCounter() : _SafeCls_1828;
      
      function get resourceManager() : IResourceManager;
      
      function buildModalDialogFromXML(param1:XML) : IModalDialog;
      
      function simpleAlert(param1:String, param2:String, param3:String, param4:String = null, param5:String = null, param6:_SafeCls_481 = null, param7:String = null, param8:Function = null, param9:Function = null) : void;
      
      function get assets() : _SafeCls_76;
      
      function registerHintWindow(param1:String, param2:_SafeCls_1728, param3:int = 1) : void;
      
      function unregisterHintWindow(param1:String) : void;
      
      function showHint(param1:String, param2:Rectangle = null) : void;
      
      function hideHint() : void;
      
      function displayFloorPlanEditor() : void;
      
      function openHelpPage(param1:String) : void;
      
      function get habboPagesStyleSheet() : StyleSheet;
      
      function hideMatchingHint(param1:String) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_62 = "_-nD"
 * @identifier _SafeCls_63 = "_-w1u"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1785 = "_-np"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeCls_2125 = "_-zc"
 */
