package com.sulake.habbo.window.utils.tableview
{
   import com.sulake.core.runtime._SafeCls_47;
   
   public class TableRowModel implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5216:ITableObject;
      
      private var _SafeStr_6665:int;
      
      private var _selected:Boolean = false;
      
      private var _SafeStr_5943:Boolean = false;
      
      private var _hasFocus:Boolean = false;
      
      private var _SafeStr_4550:TableRowView;
      
      public function TableRowModel(param1:ITableObject, param2:int)
      {
         super();
         _SafeStr_5216 = param1;
         _SafeStr_6665 = param2;
      }
      
      public function set index(param1:int) : void
      {
         _SafeStr_6665 = param1;
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.indexUpdated();
         }
      }
      
      public function update(param1:ITableObject) : void
      {
         if(!param1.isUpdated(_SafeStr_5216))
         {
            _SafeStr_5216 = param1;
            return;
         }
         var _loc2_:ITableObject = _SafeStr_5216;
         _SafeStr_5216 = param1;
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.objectUpdated(_loc2_,param1);
         }
      }
      
      public function set hasFocus(param1:Boolean) : void
      {
         _hasFocus = param1;
      }
      
      public function set selected(param1:Boolean) : void
      {
         _selected = param1;
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.selectedUpdated();
         }
      }
      
      public function set hovered(param1:Boolean) : void
      {
         _SafeStr_5943 = param1;
         if(_SafeStr_4550 != null)
         {
            _SafeStr_4550.hovereddUpdated();
         }
      }
      
      public function set view(param1:TableRowView) : void
      {
         _SafeStr_4550 = param1;
      }
      
      public function get object() : ITableObject
      {
         return _SafeStr_5216;
      }
      
      public function get i() : int
      {
         return _SafeStr_6665;
      }
      
      public function get selected() : Boolean
      {
         return _selected;
      }
      
      public function get hovered() : Boolean
      {
         return _SafeStr_5943;
      }
      
      public function get hasFocus() : Boolean
      {
         return _hasFocus;
      }
      
      public function get view() : TableRowView
      {
         return _SafeStr_4550;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _SafeStr_5216 = null;
         _SafeStr_6665 = 0;
         _selected = false;
         _SafeStr_5943 = false;
         _hasFocus = false;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
         _disposed = true;
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_5216 = "_-r1l"
 * @identifier _SafeStr_5943 = "_-wi"
 * @identifier _SafeStr_6665 = "_-M29"
 */
