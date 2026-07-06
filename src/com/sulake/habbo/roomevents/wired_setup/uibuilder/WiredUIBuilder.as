package com.sulake.habbo.roomevents.wired_setup.uibuilder
{
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.params.ListScrollParams;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.WiredUIPreset;
   import com.sulake.habbo.roomevents.wired_setup.uibuilder.presets.main_layout.FramePreset;
   import flash.system.Capabilities;
   
   public class WiredUIBuilder
   {
      
      private var _SafeStr_4640:PresetManager;
      
      private var _SafeStr_7139:Function;
      
      private var _holderKey:String;
      
      private var _code:int;
      
      private var _frame:FramePreset;
      
      protected var _SafeStr_6945:Array;
      
      private var _SafeStr_9371:Boolean;
      
      private var _initialWidth:int;
      
      public function WiredUIBuilder(param1:PresetManager, param2:Function, param3:String, param4:int, param5:Boolean = false)
      {
         super();
         _SafeStr_4640 = param1;
         _SafeStr_7139 = param2;
         _SafeStr_9371 = param5;
         _holderKey = param3;
         _code = param4;
         _SafeStr_6945 = [];
      }
      
      public function addElements(... rest) : void
      {
         for each(var _loc2_ in rest)
         {
            _SafeStr_6945.push(_loc2_);
         }
      }
      
      public function get frame() : FramePreset
      {
         return _frame;
      }
      
      public function build(param1:Number = 1, param2:Boolean = false) : void
      {
         var _loc3_:ListScrollParams = null;
         if(param2)
         {
            _loc3_ = new ListScrollParams(false,0,Capabilities.screenResolutionY / 1.8,true,true);
         }
         _frame = _SafeStr_4640.createFramePreset(_SafeStr_6945,_SafeStr_7139,_holderKey,_code,_SafeStr_9371,true,_loc3_);
         _SafeStr_6945 = null;
         _initialWidth = _frame.window.width;
         _frame.resizeToWidth(_initialWidth * param1);
      }
      
      public function get initialWidth() : int
      {
         return _initialWidth;
      }
   }
}


/** 
 * WARNING: The original code has obfuscated identifiers.
 * List of replacements follows:
 * @identifier _SafeStr_4640 = "_-R2i"
 * @identifier _SafeStr_6945 = "_-S1K"
 * @identifier _SafeStr_7139 = "_-5t"
 * @identifier _SafeStr_9371 = "_-72w"
 */
