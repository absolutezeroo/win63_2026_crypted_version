package com.sulake.core.window
{
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.services.IInternalWindowServices;
   import com.sulake.core.window.utils._SafeCls_3531;
   import flash.geom.Rectangle;
   
   public interface _SafeCls_1954
   {
      
      function getWindowServices() : IInternalWindowServices;
      
      function getWindowParser() : _SafeCls_3531;
      
      function getDesktopWindow() : _SafeCls_1829;
      
      function registerLocalizationListener(param1:String, param2:_SafeCls_1728) : void;
      
      function removeLocalizationListener(param1:String, param2:_SafeCls_1728) : void;
      
      function findWindowByName(param1:String) : _SafeCls_1728;
      
      function findWindowByTag(param1:String) : _SafeCls_1728;
      
      function groupChildrenWithTag(param1:String, param2:Array, param3:int = 0) : uint;
      
      function create(param1:String, param2:String, param3:uint, param4:uint, param5:uint, param6:Rectangle, param7:Function, param8:_SafeCls_1728, param9:uint, param10:Array = null, param11:String = "", param12:Array = null) : _SafeCls_1728;
      
      function destroy(param1:_SafeCls_1728) : Boolean;
      
      function invalidate(param1:_SafeCls_1728, param2:Rectangle, param3:uint) : void;
      
      function getLastError() : Error;
      
      function getLastErrorCode() : int;
      
      function flushError() : void;
      
      function addMouseEventTracker(param1:IInputEventTracker) : void;
      
      function removeMouseEventTracker(param1:IInputEventTracker) : void;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1829 = "_-Me"
 * @identifier _SafeCls_1954 = "_-91b"
 * @identifier _SafeCls_3531 = "_-V2r"
 */
