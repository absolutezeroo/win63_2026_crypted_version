package com.sulake.habbo.roomevents.wired_setup.uibuilder.params
{
   public class ListScrollParams
   {
      
      private var _alwaysShowScrollbar:Boolean;
      
      private var _SafeStr_5101:int;
      
      private var _SafeStr_5054:int;
      
      private var _SafeStr_8794:Boolean;
      
      private var _SafeStr_9189:Boolean;
      
      public function ListScrollParams(param1:Boolean, param2:int, param3:int, param4:Boolean = false, param5:Boolean = false)
      {
         super();
         _alwaysShowScrollbar = param1;
         _SafeStr_5101 = param2;
         _SafeStr_5054 = param3;
         _SafeStr_8794 = param4;
         _SafeStr_9189 = param5;
      }
      
      public function get alwaysShowScrollbar() : Boolean
      {
         return _alwaysShowScrollbar;
      }
      
      public function get minHeight() : int
      {
         return _SafeStr_5101;
      }
      
      public function get maxHeight() : int
      {
         return _SafeStr_5054;
      }
      
      public function get stickyFooter() : Boolean
      {
         return _SafeStr_8794;
      }
      
      public function get stickyHeader() : Boolean
      {
         return _SafeStr_9189;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_5054 = "_-32H"
 * @identifier _SafeStr_5101 = "_-vx"
 * @identifier _SafeStr_8794 = "_-C1Z"
 * @identifier _SafeStr_9189 = "_-V1s"
 */
