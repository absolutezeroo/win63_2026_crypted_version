package com.sulake.habbo.window.utils.tableview
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemListWindow;
   import com.sulake.core.window.components.ISelectorWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.utils._SafeCls_2116;
   
   public class TableRowView implements _SafeCls_47
   {
      
      private static var _SafeStr_10411:uint = 12116732;
      
      private static var _SafeStr_10304:uint = 13750737;
      
      private static var _SafeStr_10322:uint = 15395562;
      
      private static var _SafeStr_10325:uint = 16382457;
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5262:TableView;
      
      private var _container:IItemListWindow;
      
      private var _SafeStr_5695:Vector.<TableCellView>;
      
      private var _SafeStr_4570:TableRowModel;
      
      public function TableRowView(param1:TableView, param2:TableRowModel)
      {
         var _loc5_:TableCell = null;
         var _loc3_:TableCellView = null;
         super();
         _SafeStr_5262 = param1;
         _SafeStr_4570 = param2;
         _container = param1.rowTemplate.clone() as IItemListWindow;
         _SafeStr_5695 = new Vector.<TableCellView>();
         updateWidth();
         for each(var _loc4_ in param1.columns)
         {
            _loc5_ = object.getTableCell(_loc4_.id);
            _loc3_ = new TableCellView(param1,this,_loc4_.id,_loc5_);
            _SafeStr_5695.push(_loc3_);
            _container.addListItem(_loc3_.container);
         }
         updateColor();
         _container.addEventListener("WME_DOWN",onDown);
         _container.addEventListener("WME_OVER",onHoverOver);
         _container.addEventListener("WME_OUT",onHoverOut);
         _container.addEventListener("WME_CLICK_AWAY",onClickAway);
      }
      
      private static function windowIsChild(param1:_SafeCls_1728, param2:_SafeCls_1728) : Boolean
      {
         var _loc3_:_SafeCls_1828 = null;
         var _loc4_:int = 0;
         if(param1 == param2)
         {
            return true;
         }
         if(param1 is _SafeCls_1828 || param1 is IItemListWindow || param1 is ISelectorWindow)
         {
            if(param1 is _SafeCls_2116)
            {
               for each(var _loc5_ in (param1 as _SafeCls_2116).children)
               {
                  if(windowIsChild(_loc5_,param2))
                  {
                     return true;
                  }
               }
            }
            else if(param1 is _SafeCls_1828)
            {
               _loc3_ = param1 as _SafeCls_1828;
               _loc4_ = 0;
               while(_loc4_ < _loc3_.numChildren)
               {
                  if(windowIsChild(_loc3_.getChildAt(_loc4_),param2))
                  {
                     return true;
                  }
                  _loc4_++;
               }
            }
         }
         return false;
      }
      
      public function indexUpdated() : void
      {
         updateColor();
      }
      
      public function objectUpdated(param1:ITableObject, param2:ITableObject) : void
      {
         var _loc6_:TableCell = null;
         var _loc3_:TableCellView = null;
         var _loc5_:int = 0;
         for each(var _loc4_ in _SafeStr_5262.columns)
         {
            if(param2.isPropertyUpdated(_loc4_.id,param1))
            {
               _loc6_ = param2.getTableCell(_loc4_.id);
               _loc3_ = _SafeStr_5695[_loc5_];
               _loc3_.update(_loc6_);
            }
            _loc5_ += 1;
         }
      }
      
      public function reuse(param1:TableRowModel) : void
      {
         var _loc5_:TableCell = null;
         var _loc2_:TableCellView = null;
         _SafeStr_4570 = param1;
         var _loc4_:int = 0;
         for each(var _loc3_ in _SafeStr_5262.columns)
         {
            _loc5_ = object.getTableCell(_loc3_.id);
            _loc2_ = _SafeStr_5695[_loc4_];
            _loc2_.reuse(_loc5_);
            _loc4_ += 1;
         }
         updateColor();
      }
      
      public function updateWidth() : void
      {
         if(container.width == _SafeStr_5262.rowWidth)
         {
            return;
         }
         container.width = _SafeStr_5262.rowWidth;
         for each(var _loc1_ in _SafeStr_5695)
         {
            _loc1_.updateWidth();
         }
      }
      
      private function updateColor() : void
      {
         var _loc1_:* = 0;
         if(_SafeStr_4570 == null)
         {
            return;
         }
         if(_SafeStr_4570.selected)
         {
            if(_SafeStr_4570.hasFocus)
            {
               _loc1_ = _SafeStr_10411;
            }
            else
            {
               _loc1_ = _SafeStr_10304;
            }
         }
         else
         {
            _loc1_ = _SafeStr_4570.i % 2 == 0 ? _SafeStr_10322 : _SafeStr_10325;
         }
         _container.color = 0xFF000000 ^ _loc1_;
      }
      
      internal function onDown(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4570 == null)
         {
            return;
         }
         _SafeStr_4570.hasFocus = true;
         _SafeStr_5262.trySelect(object,true);
         updateColor();
      }
      
      internal function onHoverOver(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4570 == null)
         {
            return;
         }
         if(!_SafeStr_4570.hovered)
         {
            _SafeStr_5262.onHover(object);
         }
      }
      
      internal function onHoverOut(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4570 == null)
         {
            return;
         }
         if(_SafeStr_4570.hovered)
         {
            _SafeStr_5262.onHover(null);
         }
      }
      
      internal function onClickAway(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4570 == null)
         {
            return;
         }
         _SafeStr_4570.hasFocus = windowIsChild(_container,param1.related);
         updateColor();
      }
      
      public function selectedUpdated() : void
      {
         updateColor();
      }
      
      public function hovereddUpdated() : void
      {
      }
      
      public function get object() : ITableObject
      {
         return _SafeStr_4570?.object;
      }
      
      public function get container() : IItemListWindow
      {
         return _container;
      }
      
      public function recycle() : void
      {
         for each(var _loc1_ in _SafeStr_5695)
         {
            _loc1_.recycle();
         }
         _SafeStr_4570 = null;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         for each(var _loc1_ in _SafeStr_5695)
         {
            _loc1_.dispose();
         }
         _SafeStr_5695 = null;
         _container.dispose();
         _container = null;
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
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_2116 = "_-M1Z"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_5262 = "_-n1C"
 * @identifier _SafeStr_5695 = "_-H1J"
 * @identifier _SafeStr_10304 = "_-82L"
 * @identifier _SafeStr_10322 = "_-xJ"
 * @identifier _SafeStr_10325 = "_-8G"
 * @identifier _SafeStr_10411 = "_-hG"
 */
