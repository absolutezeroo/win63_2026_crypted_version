package com.sulake.core.window.components
{
   import com.sulake.core.utils._SafeCls_481;
   import com.sulake.core.window.WindowContext;
   import com.sulake.core.window.WindowController;
   import com.sulake.core.window._SafeCls_1728;
   import com.sulake.core.window.events._SafeCls_1884;
   import flash.geom.Rectangle;
   
   public class RegionController extends ContainerController implements IRegionWindow
   {
      
      protected static const KEY_TOOLTIP_CAPTION:String = "tool_tip_caption";
      
      protected static const DEF_TOOLTIP_CAPTION:String = "";
      
      protected static const KEY_TOOLTIP_DELAY:String = "tool_tip_delay";
      
      protected static const DEF_TOOLTIP_DELAY:uint = 500;
      
      protected var _SafeStr_6490:uint = 500;
      
      protected var _SafeStr_5472:String = "";
      
      protected var _SafeStr_7690:Boolean = false;
      
      private var _SafeStr_7528:Boolean = false;
      
      protected var _SafeStr_6280:_SafeCls_481;
      
      public function RegionController(param1:String, param2:uint, param3:uint, param4:uint, param5:WindowContext, param6:Rectangle, param7:_SafeCls_1728, param8:Function = null, param9:Array = null, param10:Array = null, param11:uint = 0)
      {
         param4 |= 1;
         super(param1,param2,param3,param4,param5,param6,param7,param8,param9,param10,param11);
      }
      
      public function set toolTipCaption(param1:String) : void
      {
         _SafeStr_5472 = param1 == null ? "" : param1;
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
      
      public function showToolTip(param1:IToolTipWindow) : void
      {
      }
      
      public function hideToolTip() : void
      {
      }
      
      public function setMouseCursorForState(param1:uint, param2:uint) : uint
      {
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
         if(testStateFlag(32))
         {
            return 1;
         }
         if(!_SafeStr_6280)
         {
            return 0;
         }
         return _SafeStr_6280.getValue(param1);
      }
      
      override public function update(param1:WindowController, param2:_SafeCls_1884) : Boolean
      {
         var _loc3_:Boolean = super.update(param1,param2);
         if(param1 == this)
         {
            InteractiveController.processInteractiveWindowEvents(this,param2);
         }
         return _loc3_;
      }
      
      override public function get properties() : Array
      {
         return InteractiveController.writeInteractiveWindowProperties(this,super.properties);
      }
      
      override public function set properties(param1:Array) : void
      {
         InteractiveController.readInteractiveWindowProperties(this,param1);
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
 * @identifier _SafeStr_5472 = "_-z1C"
 * @identifier _SafeStr_6280 = "_-v1o"
 * @identifier _SafeStr_6490 = "_-M2V"
 * @identifier _SafeStr_7528 = "_-N25"
 * @identifier _SafeStr_7690 = "_-A1K"
 */
