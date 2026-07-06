package com.sulake.core.window.graphics.renderer
{
   import com.sulake.core.assets._SafeCls_76;
   import com.sulake.core.assets._SafeCls_1742;
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1728;
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   
   public interface ISkinRenderer extends _SafeCls_47
   {
      
      function get name() : String;
      
      function parse(param1:_SafeCls_1742, param2:XMLList, param3:_SafeCls_76) : void;
      
      function draw(param1:_SafeCls_1728, param2:BitmapData, param3:Rectangle, param4:uint, param5:Boolean) : void;
      
      function isStateDrawable(param1:uint) : Boolean;
      
      function addLayout(param1:ISkinLayout) : ISkinLayout;
      
      function getLayoutByName(param1:String) : ISkinLayout;
      
      function removeLayout(param1:ISkinLayout) : ISkinLayout;
      
      function getLayoutByState(param1:uint) : ISkinLayout;
      
      function registerLayoutForRenderState(param1:uint, param2:String) : void;
      
      function removeLayoutFromRenderState(param1:uint) : void;
      
      function hasLayoutForState(param1:uint) : Boolean;
      
      function addTemplate(param1:ISkinTemplate) : ISkinTemplate;
      
      function getTemplateByName(param1:String) : ISkinTemplate;
      
      function removeTemplate(param1:ISkinTemplate) : ISkinTemplate;
      
      function getTemplateByState(param1:uint) : ISkinTemplate;
      
      function registerTemplateForRenderState(param1:uint, param2:String) : void;
      
      function removeTemplateFromRenderState(param1:uint) : void;
      
      function hasTemplateForState(param1:uint) : Boolean;
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_76 = "_-31R"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1742 = "_-L2R"
 */
