package com.sulake.core.window
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.graphics.renderer.ISkinRenderer;
   import com.sulake.core.window.theme.IThemeManager;
   import com.sulake.core.window.utils.DefaultAttStruct;
   import flash.geom.Rectangle;
   
   public interface _SafeCls_61
   {
      
      function create(param1:String, param2:uint, param3:uint, param4:uint, param5:Rectangle, param6:Function = null, param7:String = "", param8:uint = 0, param9:Array = null, param10:_SafeCls_1728 = null, param11:Array = null, param12:String = "") : _SafeCls_1728;
      
      function destroy(param1:_SafeCls_1728) : void;
      
      function buildFromXML(param1:XML, param2:uint = 1, param3:_SafeCls_481 = null) : _SafeCls_1728;
      
      function windowToXMLString(param1:_SafeCls_1728) : String;
      
      function getLayoutByTypeAndStyle(param1:uint, param2:uint) : XML;
      
      function getDefaultsByTypeAndStyle(param1:uint, param2:uint) : DefaultAttStruct;
      
      function getRendererByTypeAndStyle(param1:uint, param2:uint) : ISkinRenderer;
      
      function getThemeManager() : IThemeManager;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_61 = "_-q1Z"
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 */
