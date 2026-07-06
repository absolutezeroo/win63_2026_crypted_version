package com.sulake.core.window
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.components._SafeCls_1829;
   import com.sulake.core.window.utils.INotify;
   import com.sulake.core.window.utils._SafeCls_1786;
   import flash.geom.Rectangle;
   
   public interface _SafeCls_62
   {
      
      function create(param1:String, param2:uint, param3:uint, param4:uint, param5:Rectangle, param6:Function = null, param7:String = "", param8:uint = 0, param9:Array = null, param10:_SafeCls_1728 = null, param11:Array = null, param12:String = "") : _SafeCls_1728;
      
      function destroy(param1:_SafeCls_1728) : void;
      
      function buildFromXML(param1:XML, param2:uint = 1, param3:_SafeCls_481 = null) : _SafeCls_1728;
      
      function windowToXMLString(param1:_SafeCls_1728) : String;
      
      function getDesktop(param1:uint) : _SafeCls_1829;
      
      function notify(param1:String, param2:String, param3:Function, param4:uint = 0) : INotify;
      
      function confirm(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_1786;
      
      function confirmWithModal(param1:String, param2:String, param3:uint, param4:Function) : _SafeCls_1786;
      
      function findWindowByName(param1:String) : _SafeCls_1728;
      
      function findWindowByTag(param1:String) : _SafeCls_1728;
      
      function groupWindowsWithTag(param1:String, param2:Array, param3:int = 0) : uint;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_62 = "_-nD"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1786 = "_-t1y"
 * @identifier _SafeCls_1829 = "_-Me"
 */
