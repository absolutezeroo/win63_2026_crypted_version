package com.sulake.habbo.window.utils.tableview
{
   import com.sulake.core.runtime._SafeCls_47;
   import com.sulake.core.window._SafeCls_1828;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.components.IRegionWindow;
   import com.sulake.core.window.components.IStaticBitmapWrapperWindow;
   import com.sulake.core.window.components.ITextFieldWindow;
   import com.sulake.core.window.components.ITextWindow;
   import com.sulake.core.window.components._SafeCls_2254;
   import com.sulake.core.window.events.WindowKeyboardEvent;
   import com.sulake.core.window.events.WindowMouseEvent;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class TableCellView implements _SafeCls_47
   {
      
      private var _disposed:Boolean = false;
      
      private var _SafeStr_5262:TableView;
      
      private var _SafeStr_5675:TableRowView;
      
      private var _SafeStr_6870:String;
      
      private var _SafeStr_4625:TableCell;
      
      private var _container:IRegionWindow;
      
      private var _transitionTimer:Timer;
      
      public function TableCellView(param1:TableView, param2:TableRowView, param3:String, param4:TableCell)
      {
         super();
         _SafeStr_5262 = param1;
         _SafeStr_5675 = param2;
         _SafeStr_6870 = param3;
         _SafeStr_4625 = param4;
         _container = template.clone() as IRegionWindow;
         updateWidth();
         initializeView();
         _container.addEventListener("WME_DOUBLE_CLICK",onDoubleClick);
         _container.addEventListener("WME_DOWN",param2.onDown);
         _container.addEventListener("WME_OVER",param2.onHoverOver);
         _container.addEventListener("WME_OUT",param2.onHoverOut);
         _container.addEventListener("WME_CLICK_AWAY",param2.onClickAway);
         _container.mouseThreshold = 0;
      }
      
      private static function easeInOutCubic(param1:Number, param2:Number, param3:Number, param4:Number) : Number
      {
         var _loc5_:Number = param1 / param4;
         var _loc6_:Number = -(_loc5_ * 1.75 - 0.7) * (_loc5_ * 1.75 - 0.7) + 1;
         return param2 + param3 * _loc6_;
      }
      
      public function reuse(param1:TableCell) : void
      {
         _SafeStr_4625 = param1;
         initializeView();
      }
      
      public function update(param1:TableCell) : void
      {
         _SafeStr_4625 = param1;
         var _loc2_:ITextFieldWindow = getInputElement(false);
         if(_loc2_ != null && Boolean(_loc2_.visible))
         {
            updateContents();
         }
         else
         {
            initializeView();
            if(param1.highlightOnChange)
            {
               highlight();
            }
         }
      }
      
      private function setAllInvisible() : void
      {
         var _loc3_:ITextWindow = getTextElement(false);
         var _loc4_:ITextFieldWindow = getInputElement(false);
         var _loc2_:IRegionWindow = getLinkRegion(false);
         var _loc1_:IRegionWindow = getExtraButtonRegion(false);
         turnInvisible(_loc3_);
         turnInvisible(_loc4_);
         turnInvisible(_loc2_);
         turnInvisible(_loc1_);
      }
      
      private function turnInvisible(param1:_SafeCls_1728) : void
      {
         if(param1 != null)
         {
            param1.visible = false;
         }
      }
      
      private function onLinkClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4625 != null && _SafeStr_4625.linkClickCallback != null)
         {
            _SafeStr_4625.linkClickCallback();
         }
      }
      
      private function onExtraButtonClick(param1:WindowMouseEvent) : void
      {
         if(_SafeStr_4625 != null && _SafeStr_4625.extraBtnCallback != null)
         {
            _SafeStr_4625.extraBtnCallback();
         }
      }
      
      private function initializeView() : void
      {
         setAllInvisible();
         if(_SafeStr_4625.type == TableCell._SafeStr_6167)
         {
            getLinkRegion(true).visible = true;
         }
         else if(_SafeStr_4625.type == TableCell._SafeStr_4589)
         {
            getTextElement(true).visible = true;
         }
         updateContents();
      }
      
      private function updateContents() : void
      {
         var _loc3_:ITextWindow = null;
         if(_SafeStr_4625.type == TableCell._SafeStr_6167)
         {
            getLinkElement(true).text = _SafeStr_4625.contents as String;
         }
         else if(_SafeStr_4625.type == TableCell._SafeStr_4589)
         {
            _loc3_ = getTextElement(true);
            _loc3_.textColor = _SafeStr_4625.textColor;
            _loc3_.autoSize = column.alignment;
            _loc3_.text = _SafeStr_4625.contents as String;
         }
         var _loc2_:String = "";
         if(_SafeStr_4625.tooltipText != null)
         {
            _loc2_ = _SafeStr_4625.tooltipText;
         }
         else if(_SafeStr_4625.type == TableCell._SafeStr_4589 && _loc3_ != null && _loc3_.isOverflown)
         {
            _loc2_ = _SafeStr_4625.contents as String;
         }
         _container.toolTipCaption = _loc2_;
         var _loc1_:IRegionWindow = getExtraButtonRegion(false);
         if(_SafeStr_4625.extraBtn != null)
         {
            _loc1_ = getExtraButtonRegion(true);
            _loc1_.visible = true;
            getExtraButton(true).assetUri = _SafeStr_4625.extraBtn;
            _loc1_.interactiveCursorDisabled = _SafeStr_4625.extraBtnCallback == null;
         }
         else if(_loc1_ != null)
         {
            _loc1_.visible = false;
         }
      }
      
      private function get column() : TableColumn
      {
         return _SafeStr_5262.getColumnById(_SafeStr_6870);
      }
      
      public function updateWidth() : void
      {
         _container.width = _SafeStr_5262.getCellWidth(_SafeStr_6870);
      }
      
      public function get container() : _SafeCls_1828
      {
         return _container;
      }
      
      private function onInputEdit(param1:_SafeCls_1884) : void
      {
         var _loc2_:WindowKeyboardEvent = param1 as WindowKeyboardEvent;
         if(_loc2_ == null)
         {
            return;
         }
         var _loc3_:ITextFieldWindow = getInputElement(false);
         if(_loc2_.keyCode == 13 && _SafeStr_4625.isEditable)
         {
            _SafeStr_5262.onEnterNewCellValue(_loc3_.text,_SafeStr_5675.object,_SafeStr_6870);
            initializeView();
         }
         else if(_loc2_.keyCode == 27)
         {
            initializeView();
         }
      }
      
      private function onInputFocusOut(param1:_SafeCls_1884) : void
      {
         initializeView();
      }
      
      private function onDoubleClick(param1:WindowMouseEvent) : void
      {
         var _loc2_:ITextFieldWindow = null;
         if(_SafeStr_4625.isInspectable || _SafeStr_4625.isEditable)
         {
            setAllInvisible();
            _loc2_ = getInputElement(true);
            _loc2_.visible = true;
            _loc2_.text = _SafeStr_4625.textFieldValue;
            _loc2_.editable = _SafeStr_4625.isEditable;
            _loc2_.focus();
         }
      }
      
      public function recycle() : void
      {
         _SafeStr_4625 = null;
      }
      
      public function dispose() : void
      {
         if(_disposed)
         {
            return;
         }
         _container.dispose();
         _SafeStr_6870 = null;
         _SafeStr_5262 = null;
         _container = null;
         _SafeStr_4625 = null;
         _disposed = true;
         if(_transitionTimer != null)
         {
            _transitionTimer.reset();
            _transitionTimer = null;
         }
      }
      
      public function get disposed() : Boolean
      {
         return _disposed;
      }
      
      private function getTextElement(param1:Boolean) : ITextWindow
      {
         var _loc2_:ITextWindow = _container.findChildByName("element_text") as ITextWindow;
         if(_loc2_ == null && param1)
         {
            return template.createElementText(_container) as ITextWindow;
         }
         return _loc2_;
      }
      
      private function getInputElement(param1:Boolean) : ITextFieldWindow
      {
         var _loc3_:ITextFieldWindow = null;
         var _loc2_:ITextFieldWindow = _container.findChildByName("element_input") as ITextFieldWindow;
         if(_loc2_ == null && param1)
         {
            _loc3_ = template.createElementInput(_container) as ITextFieldWindow;
            _loc3_.addEventListener("WKE_KEY_DOWN",onInputEdit);
            _loc3_.addEventListener("WKE_KEY_UP",onInputEdit);
            _loc3_.addEventListener("WE_UNFOCUS",onInputFocusOut);
            _loc3_.addEventListener("WME_CLICK_AWAY",_SafeStr_5675.onClickAway);
            return _loc3_;
         }
         return _loc2_;
      }
      
      private function getLinkRegion(param1:Boolean) : IRegionWindow
      {
         var _loc3_:IRegionWindow = null;
         var _loc2_:IRegionWindow = _container.findChildByName("link_container") as IRegionWindow;
         if(_loc2_ == null && param1)
         {
            _loc3_ = template.createLinkContainer(_container) as IRegionWindow;
            _loc3_.addEventListener("WME_DOWN",_SafeStr_5675.onDown);
            _loc3_.addEventListener("WME_OVER",_SafeStr_5675.onHoverOver);
            _loc3_.addEventListener("WME_OUT",_SafeStr_5675.onHoverOut);
            _loc3_.addEventListener("WME_CLICK_AWAY",_SafeStr_5675.onClickAway);
            _loc3_.addEventListener("WME_CLICK",onLinkClick);
            _loc3_.mouseThreshold = 0;
            return _loc3_;
         }
         return _loc2_;
      }
      
      private function getLinkElement(param1:Boolean) : ITextWindow
      {
         var _loc2_:IRegionWindow = getLinkRegion(param1);
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.findChildByName("element_link") as ITextWindow;
      }
      
      private function getHighlightBorder(param1:Boolean) : _SafeCls_2254
      {
         var _loc2_:_SafeCls_2254 = _container.findChildByName("highlight_border") as _SafeCls_2254;
         if(_loc2_ == null && param1)
         {
            return template.createHighlightBorder(_container) as _SafeCls_2254;
         }
         return _loc2_;
      }
      
      private function getExtraButtonRegion(param1:Boolean) : IRegionWindow
      {
         var _loc3_:IRegionWindow = null;
         var _loc2_:IRegionWindow = _container.findChildByName("extra_button") as IRegionWindow;
         if(_loc2_ == null && param1)
         {
            _loc3_ = template.createExtraButton(_container) as IRegionWindow;
            _loc3_.addEventListener("WME_CLICK",onExtraButtonClick);
            _loc3_.addEventListener("WME_OVER",_SafeStr_5675.onHoverOver);
            _loc3_.addEventListener("WME_OUT",_SafeStr_5675.onHoverOut);
            return _loc3_;
         }
         return _loc2_;
      }
      
      private function getExtraButton(param1:Boolean) : IStaticBitmapWrapperWindow
      {
         var _loc2_:IRegionWindow = getExtraButtonRegion(param1);
         if(_loc2_ == null)
         {
            return null;
         }
         return _loc2_.findChildByName("extra_button_bitmap") as IStaticBitmapWrapperWindow;
      }
      
      private function get template() : CellTemplate
      {
         return _SafeStr_5262.cellTemplate;
      }
      
      private function highlight() : void
      {
         var highlightBorder:_SafeCls_2254;
         var transitionDuration:Number;
         var delay:int;
         var steps:int;
         var minValue:Number;
         var maxValue:Number;
         var updateValue:* = function(param1:TimerEvent):void
         {
            var _loc2_:Number = easeInOutCubic(_transitionTimer.currentCount,minValue,maxValue - minValue,steps);
            highlightBorder.blend = _loc2_;
         };
         var onTimerComplete:* = function(param1:TimerEvent):void
         {
            highlightBorder.visible = false;
         };
         if(_transitionTimer != null && _transitionTimer.running)
         {
            return;
         }
         highlightBorder = getHighlightBorder(true);
         transitionDuration = 500;
         delay = 16;
         steps = transitionDuration / delay;
         minValue = 0;
         maxValue = 0.35;
         highlightBorder.visible = true;
         highlightBorder.blend = 0;
         if(_transitionTimer != null)
         {
            _transitionTimer.reset();
         }
         else
         {
            _transitionTimer = new Timer(delay,steps);
            _transitionTimer.addEventListener("timer",updateValue);
            _transitionTimer.addEventListener("timerComplete",onTimerComplete);
         }
         _transitionTimer.start();
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_47 = "_-Ak"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1828 = "_-K1D"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeCls_2254 = "_-cg"
 * @identifier _SafeStr_4589 = "_-n1Y"
 * @identifier _SafeStr_4625 = "_-91i"
 * @identifier _SafeStr_5262 = "_-n1C"
 * @identifier _SafeStr_5675 = "_-vX"
 * @identifier _SafeStr_6167 = "_-X2c"
 * @identifier _SafeStr_6870 = "_-91x"
 */
