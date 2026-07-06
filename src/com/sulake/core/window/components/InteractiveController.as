package com.sulake.core.window.components
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import com.sulake.core.window.theme.IThemeManager;
   import com.sulake.core.window.utils.PropertyStruct;
   import flash.geom.Rectangle;
   
   public class InteractiveController extends WindowController implements IInteractiveWindow
   {
      
      protected var _SafeStr_6490:uint;
      
      protected var _SafeStr_5472:String;
      
      protected var _SafeStr_7690:Boolean;
      
      protected var _SafeStr_7528:Boolean;
      
      private var _SafeStr_6280:_SafeCls_481;
      
      public function InteractiveController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         param4 |= 1;
         var _loc12_:IThemeManager = param5.getWindowFactory().getThemeManager();
         _SafeStr_6490 = int(_loc12_.getPropertyDefaults(param3)._SafeStr_4547("tool_tip_delay").value);
         _SafeStr_5472 = String(_loc12_.getPropertyDefaults(param3)._SafeStr_4547("tool_tip_caption").value);
         _SafeStr_7690 = _loc12_.getPropertyDefaults(param3)._SafeStr_4547("tool_tip_is_dynamic").value;
         _SafeStr_7528 = _loc12_.getPropertyDefaults(param3)._SafeStr_4547("interactive_cursor_disabled").value;
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      public static function processInteractiveWindowEvents(param1:IInteractiveWindow, param2:_SafeCls_1884) : void
      {
         if(param1.toolTipIsDynamic)
         {
            if(param2.type == "WME_OVER")
            {
               param1.context.getWindowServices().getToolTipAgentService().begin(param1);
            }
            else if(param2.type == "WME_MOVE")
            {
               param1.context.getWindowServices().getToolTipAgentService().updateCaption(param1);
            }
            else if(param2.type == "WME_OUT")
            {
               param1.context.getWindowServices().getToolTipAgentService().end(param1);
            }
         }
         else if(param1.toolTipCaption != null && param1.toolTipCaption.length > 0)
         {
            if(param2.type == "WME_OVER")
            {
               param1.context.getWindowServices().getToolTipAgentService().begin(param1);
            }
            else if(param2.type == "WME_OUT")
            {
               param1.context.getWindowServices().getToolTipAgentService().end(param1);
            }
         }
      }
      
      public static function readInteractiveWindowProperties(param1:IInteractiveWindow, param2:Array) : void
      {
         for each(var _loc3_ in param2)
         {
            switch(_loc3_.key)
            {
               case "tool_tip_caption":
                  if(_loc3_.value != param1.toolTipCaption)
                  {
                     param1.toolTipCaption = _loc3_.value as String;
                  }
                  break;
               case "tool_tip_delay":
                  if(_loc3_.value != param1.toolTipDelay)
                  {
                     param1.toolTipDelay = _loc3_.value as uint;
                  }
                  break;
               case "tool_tip_is_dynamic":
                  if(_loc3_.value != param1.toolTipIsDynamic)
                  {
                     param1.toolTipIsDynamic = _loc3_.value as Boolean;
                  }
                  break;
               case "interactive_cursor_disabled":
                  if(_loc3_.value != param1.interactiveCursorDisabled)
                  {
                     param1.interactiveCursorDisabled = _loc3_.value as Boolean;
                  }
            }
         }
      }
      
      public static function writeInteractiveWindowProperties(param1:IInteractiveWindow, param2:Array) : Array
      {
         param2.push(param1.createProperty("tool_tip_caption",param1.toolTipCaption));
         param2.push(param1.createProperty("tool_tip_delay",param1.toolTipDelay));
         param2.push(param1.createProperty("tool_tip_is_dynamic",param1.toolTipIsDynamic));
         param2.push(param1.createProperty("interactive_cursor_disabled",param1.interactiveCursorDisabled));
         return param2;
      }
      
      public function set toolTipCaption(param1:String) : void
      {
         _SafeStr_5472 = param1 == null ? String(getDefaultProperty("tool_tip_caption").value) : param1;
      }
      
      public function get toolTipCaption() : String
      {
         return _SafeStr_5472;
      }
      
      public function set toolTipDelay(param1:uint) : void
      {
         _SafeStr_6490 = param1;
      }
      
      public function get toolTipDelay() : uint
      {
         return _SafeStr_6490;
      }
      
      public function setMouseCursorForState(param1:uint, param2:uint) : uint
      {
         if(testStateFlag(32))
         {
            return 1;
         }
         if(!_SafeStr_6280)
         {
            _SafeStr_6280 = new _SafeCls_481();
         }
         var _loc3_:uint = uint(_SafeStr_6280[param1]);
         if(param2 == 0 || param2 == -1)
         {
            _SafeStr_6280.remove(param1);
         }
         else
         {
            _SafeStr_6280[param1] = param2;
         }
         return _loc3_;
      }
      
      public function getMouseCursorByState(param1:uint) : uint
      {
         if(!_SafeStr_6280)
         {
            return 0;
         }
         return _SafeStr_6280.getValue(param1);
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_1884) : Boolean
      {
         if(param1 == this)
         {
            processInteractiveWindowEvents(this,param2);
         }
         return super.update(param1,param2);
      }
      
      public function showToolTip(param1:IToolTipWindow) : void
      {
      }
      
      public function hideToolTip() : void
      {
      }
      
      override public function get properties() : Array
      {
         return writeInteractiveWindowProperties(this,super.properties);
      }
      
      override public function set properties(param1:Array) : void
      {
         readInteractiveWindowProperties(this,param1);
         super.properties = param1;
      }
      
      public function set toolTipIsDynamic(param1:Boolean) : void
      {
         _SafeStr_7690 = param1;
      }
      
      public function get toolTipIsDynamic() : Boolean
      {
         return _SafeStr_7690;
      }
      
      public function get interactiveCursorDisabled() : Boolean
      {
         return _SafeStr_7528;
      }
      
      public function set interactiveCursorDisabled(param1:Boolean) : void
      {
         _SafeStr_7528 = param1;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeCls_481 = "_-U5"
 * @identifier _SafeCls_1728 = "_-e1P"
 * @identifier _SafeCls_1884 = "_-VE"
 * @identifier _SafeStr_4547 = "get"
 * @identifier _SafeStr_5472 = "_-z1C"
 * @identifier _SafeStr_6280 = "_-v1o"
 * @identifier _SafeStr_6490 = "_-M2V"
 * @identifier _SafeStr_7528 = "_-N25"
 * @identifier _SafeStr_7690 = "_-A1K"
 */
