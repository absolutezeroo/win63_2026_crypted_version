package com.sulake.habbo.avatar.common
{
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IItemGridWindow;
   import com.sulake.core.window.components.IScrollableGridWindow;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   
   public class AvatarEditorGridView implements _SafeCls_3071
   {
      
      public static const REMOVE_ITEM:String = "REMOVE_ITEM";
      
      public static const GET_MORE:String = "GET_MORE";
      
      private const MAX_COLOR_LAYERS:int = 2;
      
      private var _SafeStr_4550:_SafeCls_1828;
      
      private var _SafeStr_4570:_SafeCls_2660;
      
      private var _SafeStr_5336:IItemGridWindow;
      
      private var _SafeStr_5376:Array;
      
      private var _SafeStr_7619:String;
      
      private var _SafeStr_6873:_SafeCls_1728;
      
      private var _SafeStr_5263:_SafeCls_1728;
      
      public function AvatarEditorGridView(param1:_SafeCls_1828)
      {
         super();
         _SafeStr_4550 = param1;
         _SafeStr_5336 = _SafeStr_4550.findChildByName("thumbs") as IItemGridWindow;
         _SafeStr_5376 = [];
         _SafeStr_5376.push(_SafeStr_4550.findChildByName("palette0") as IItemGridWindow);
         _SafeStr_5376.push(_SafeStr_4550.findChildByName("palette1") as IItemGridWindow);
         _SafeStr_6873 = _SafeStr_4550.findChildByName("content_notification");
         _SafeStr_5263 = _SafeStr_4550.findChildByName("content_title");
         _SafeStr_6873.visible = false;
         _SafeStr_5263.visible = false;
      }
      
      public function dispose() : void
      {
         if(_SafeStr_5336)
         {
            _SafeStr_5336.dispose();
            _SafeStr_5336 = null;
         }
         if(_SafeStr_5376)
         {
            for each(var _loc1_ in _SafeStr_5376)
            {
               if(_loc1_ != null)
               {
                  _loc1_.dispose();
                  _loc1_ = null;
               }
            }
            _SafeStr_5376 = null;
         }
         _SafeStr_4570 = null;
         if(_SafeStr_4550)
         {
            _SafeStr_4550.dispose();
            _SafeStr_4550 = null;
         }
      }
      
      public function get window() : _SafeCls_1828
      {
         if(_SafeStr_4550 == null)
         {
            return null;
         }
         if(_SafeStr_4550.disposed)
         {
            return null;
         }
         return _SafeStr_4550;
      }
      
      public function initFromList(param1:_SafeCls_2660, param2:String) : void
      {
         var _loc3_:int = 0;
         var _loc6_:Array = null;
         var _loc4_:CategoryData = param1.getCategoryData(param2);
         if(!_loc4_)
         {
            return;
         }
         _SafeStr_4550.visible = true;
         _SafeStr_4570 = param1;
         _SafeStr_7619 = param2;
         _SafeStr_5336.removeGridItems();
         if(_loc4_.parts.length == 0)
         {
            _SafeStr_5263.visible = true;
            _SafeStr_6873.visible = true;
            showPalettes(0);
         }
         else
         {
            _SafeStr_5263.visible = false;
            _SafeStr_6873.visible = false;
            for each(var _loc8_ in _SafeStr_5376)
            {
               _loc8_.removeGridItems();
            }
            for each(var _loc5_ in _loc4_.parts)
            {
               if(_loc5_)
               {
                  _SafeStr_5336.addGridItem(_loc5_.view);
                  _loc5_.view.addEventListener("WME_CLICK",onGridItemClicked);
                  if(_loc5_.isSelected)
                  {
                     showPalettes(_loc5_.colorLayerCount);
                  }
               }
            }
            _loc3_ = 0;
            while(_loc3_ < 2)
            {
               _loc6_ = _loc4_.getPalette(_loc3_);
               _loc8_ = _SafeStr_5376[_loc3_] as IItemGridWindow;
               if(!(!_loc6_ || !_loc8_))
               {
                  for each(var _loc7_ in _loc6_)
                  {
                     _loc8_.addGridItem(_loc7_.view);
                     _loc7_.view.procedure = paletteEventProc;
                  }
               }
               _loc3_++;
            }
         }
      }
      
      public function showPalettes(param1:int) : void
      {
         var _loc4_:IScrollableGridWindow = _SafeStr_4550.findChildByName("palette0") as IScrollableGridWindow;
         var _loc3_:IScrollableGridWindow = _SafeStr_4550.findChildByName("palette1") as IScrollableGridWindow;
         if(_loc4_ == null || _loc3_ == null)
         {
            return;
         }
         var _loc5_:int = int(_SafeStr_5336.width);
         var _loc2_:int = (_SafeStr_5336.width - 10) / 2;
         if(param1 <= 0)
         {
            _loc4_.visible = false;
            _loc3_.visible = false;
         }
         else if(param1 == 1)
         {
            _loc4_.width = _loc5_;
            _loc4_.visible = true;
            _loc3_.visible = false;
         }
         else
         {
            _loc4_.width = _loc2_;
            _loc3_.width = _loc2_;
            _loc3_.x = _loc4_.right + 10;
            _loc4_.visible = true;
            _loc3_.visible = true;
         }
      }
      
      public function updatePart(param1:int, param2:_SafeCls_1828) : void
      {
         var _loc3_:_SafeCls_1728 = _SafeStr_5336.getGridItemAt(param1);
         if(!_loc3_)
         {
            return;
         }
         _loc3_ = param2;
      }
      
      private function onGridItemClicked(param1:WindowMouseEvent) : void
      {
         var _loc2_:int = 0;
         switch(param1.target.name)
         {
            case "REMOVE_ITEM":
               _loc2_ = _SafeStr_5336.getGridItemIndex(param1.window);
               _SafeStr_4570.selectPart(_SafeStr_7619,_loc2_);
               break;
            case "GET_MORE":
               _SafeStr_4570.controller.manager.catalog.openCatalogPage(_SafeStr_4570.controller.manager.getProperty("catalog.clothes.page"));
               break;
            default:
               _loc2_ = _SafeStr_5336.getGridItemIndex(param1.window);
               _SafeStr_4570.selectPart(_SafeStr_7619,_loc2_);
         }
      }
      
      private function paletteEventProc(param1:_SafeCls_1884, param2:_SafeCls_1728) : void
      {
         var _loc4_:IItemGridWindow = null;
         var _loc7_:int = 0;
         var _loc3_:_SafeCls_1728 = null;
         var _loc6_:int = 0;
         if(param1.type == "WME_CLICK")
         {
            _loc3_ = param1.window;
            _loc6_ = 0;
            while(_loc6_ < 2)
            {
               if(_SafeStr_5376.length > _loc6_)
               {
                  _loc4_ = _SafeStr_5376[_loc6_] as IItemGridWindow;
                  _loc7_ = _loc4_.getGridItemIndex(_loc3_);
                  if(_loc7_ > -1)
                  {
                     _SafeStr_4570.selectColor(_SafeStr_7619,_loc7_,_loc6_);
                     return;
                  }
               }
               _loc6_++;
            }
         }
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2660 = "_-Y1i"
 * @identifier _SafeCls_3071 = "_-Af"
 * @identifier _SafeStr_4550 = "_-X1r"
 * @identifier _SafeStr_4570 = "_-51V"
 * @identifier _SafeStr_5263 = "_-41i"
 * @identifier _SafeStr_5336 = "_-V1k"
 * @identifier _SafeStr_5376 = "_-Y1y"
 * @identifier _SafeStr_6873 = "_-Tx"
 * @identifier _SafeStr_7619 = "_-71S"
 */
