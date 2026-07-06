package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   
   public class SectionParam
   {
      
      public static var _SafeStr_10309:int = 0;
      
      public static var _SafeStr_10386:int = 1;
      
      public static var _SafeStr_10391:int = 2;
      
      public static var DEFAULT:SectionParam = new SectionParam(null,0);
      
      public static var COLLAPSED:SectionParam = new SectionParam(null,1);
      
      public static var _SafeStr_5794:SectionParam = new SectionParam(null,2);
      
      private var _SafeStr_8722:Array = [];
      
      private var _expandMode:int;
      
      private var _SafeStr_8304:SourceTypeSelectorParam;
      
      private var _headerOptionLeft:WiredUIPreset;
      
      private var _SafeStr_7772:int;
      
      public function SectionParam(param1:SourceTypeSelectorParam = null, param2:int = 0, param3:WiredUIPreset = null, param4:int = 0)
      {
         super();
         _expandMode = param2;
         _SafeStr_8304 = param1;
         _headerOptionLeft = param3;
         _SafeStr_7772 = param4;
      }
      
      public function get expandMode() : int
      {
         return _expandMode;
      }
      
      public function get sourceTypeSelectorParam() : SourceTypeSelectorParam
      {
         return _SafeStr_8304;
      }
      
      public function set expandMode(param1:int) : void
      {
         _expandMode = param1;
      }
      
      public function set sourceTypeSelectorParam(param1:SourceTypeSelectorParam) : void
      {
         _SafeStr_8304 = param1;
      }
      
      public function addHeaderOption(param1:WiredUIPreset) : void
      {
         _SafeStr_8722.push(param1);
      }
      
      public function get miscHeaderOptions() : Array
      {
         return _SafeStr_8722;
      }
      
      public function get headerOptionLeft() : WiredUIPreset
      {
         return _headerOptionLeft;
      }
      
      public function get titleYOffset() : int
      {
         return _SafeStr_7772;
      }
      
      public function set headerOptionLeft(param1:WiredUIPreset) : void
      {
         _headerOptionLeft = param1;
      }
      
      public function set titleYOffset(param1:int) : void
      {
         _SafeStr_7772 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5794 = "_-FB"
 * @identifier _SafeStr_7772 = "_-lF"
 * @identifier _SafeStr_8304 = "_-o1c"
 * @identifier _SafeStr_8722 = "_-a1H"
 * @identifier _SafeStr_10309 = "_-Z2N"
 * @identifier _SafeStr_10386 = "_-2u"
 * @identifier _SafeStr_10391 = "_-416"
 */
